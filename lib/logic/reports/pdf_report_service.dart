import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/services.dart' show rootBundle;
import 'package:image/image.dart' as img;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/utils/arabic_pdf_text.dart';
import '../../data/models/account.dart';
import '../../data/models/personal_data.dart';
import '../../data/models/transaction.dart';
import 'report_palette.dart';
import 'tabular_report.dart';

/// One row of the "إجمالي المبالغ" (summary totals) report — one line per account.
class ReportRow {
  const ReportRow({
    required this.account,
    required this.balance,
    required this.transactionCount,
    this.lastActivityDate,
  });
  final Account account;
  final double balance;
  final int transactionCount;
  final DateTime? lastActivityDate;
}

/// One row of the "تقرير كشف الحساب" (account statement) report — one line per transaction,
/// with the running balance already computed by the caller (see TransactionTable's identical
/// chronological + running-balance logic, which this mirrors on purpose so the PDF/screen never
/// disagree).
class StatementRow {
  const StatementRow({required this.transaction, required this.runningBalance});
  final Transaction transaction;
  final double runningBalance;
}

/// Builds PDF report documents as bytes, ready for `Printing.layoutPdf`/`sharePdf`.
///
/// Uses the low-level `pw.Table`/`pw.TableRow` widgets directly rather than the `fromTextArray`
/// convenience helper — that helper's exact class name has moved between `pdf` package major
/// versions, while the plain `Table`/`TableRow` widgets have been stable for a long time; this
/// avoids one more version-sensitive API (see arabic_pdf_text.dart for the other one).
///
/// KNOWN LIMITATION: [shapeArabicForPdf] reorders whole strings for correct right-to-left
/// display, which only gives correct results for fields that are purely Arabic letters. It is
/// deliberately applied only to Arabic-only fields here — never to amounts, dates, phone numbers,
/// or the English identity block, which must stay in normal left-to-right order.
class PdfReportService {
  Future<(pw.Font, pw.Font)> _loadFonts() async {
    final regularFontData = await rootBundle.load('assets/fonts/Cairo-Regular.ttf');
    final boldFontData = await rootBundle.load('assets/fonts/Cairo-Bold.ttf');
    return (pw.Font.ttf(regularFontData), pw.Font.ttf(boldFontData));
  }

  Future<pw.MemoryImage> _loadLogo(PersonalData personalData) async {
    try {
      if (personalData.logoPath != null) {
        return pw.MemoryImage(await _shrink(await File(personalData.logoPath!).readAsBytes(), 420));
      }
    } catch (_) {
      // Falls through to the bundled default below — a broken/missing custom logo file must
      // never stop the whole report from generating.
    }
    final data = await rootBundle.load('assets/icons/app_logo.png');
    // 900 px source → 420 px is plenty for a ~95 pt circle and keeps the PDF small.
    return pw.MemoryImage(await _shrink(data.buffer.asUint8List(), 420));
  }

  /// Downscales an image to at most [maxSide] px on its longest side (background isolate), so a
  /// 1.2 MB logo/stamp does not end up inside every report. Opaque pictures become JPEG, pictures
  /// with transparency stay PNG.
  Future<Uint8List> _shrink(Uint8List bytes, int maxSide) => compute(_shrinkImageBytes, (bytes, maxSide));

  /// Shared by the signature AND stamp: try the person's own custom file first, and only if
  /// that's absent (or unreadable) fall back to Dyooni's own bundled default image at
  /// [defaultAssetPath]. If EVEN the bundled default can't be loaded (asset not actually present
  /// yet on disk), returns `null` — the report simply omits that element rather than crashing
  /// generation, the same "never break the whole report over one bad file" principle already
  /// used by [_loadLogo]/[_loadAttachments].
  Future<pw.MemoryImage?> _loadCustomOrDefaultImage(String? customPath, String defaultAssetPath) async {
    try {
      if (customPath != null) {
        return pw.MemoryImage(await _shrink(await File(customPath).readAsBytes(), 480));
      }
    } catch (_) {
      // Falls through to the bundled default below.
    }
    try {
      final data = await rootBundle.load(defaultAssetPath);
      return pw.MemoryImage(await _shrink(data.buffer.asUint8List(), 480));
    } catch (_) {
      return null;
    }
  }

  /// Preloads each row's transaction attachment (if any) as a [pw.MemoryImage], keyed by
  /// transaction id. Done as a separate async pass BEFORE the (synchronous) table-building code
  /// below, since `pw.Document.addPage`'s `build:` callback itself can't be async. A missing or
  /// unreadable attachment file is skipped — same "never break the whole report over one bad
  /// file" principle as [_loadLogo].
  Future<Map<String, pw.MemoryImage>> _loadAttachments(List<StatementRow> rows) async {
    final images = <String, pw.MemoryImage>{};
    for (final row in rows) {
      final path = row.transaction.attachmentPath;
      if (path == null) continue;
      try {
        final bytes = await File(path).readAsBytes();
        // Large enough to READ in the report, small enough that ten photos don't make a 60 MB PDF:
        // longest side capped at 1400 px, re-encoded as JPEG, on a background isolate.
        final prepared = await compute(_prepareAttachmentBytes, bytes);
        images[row.transaction.id] = pw.MemoryImage(prepared);
      } catch (_) {
        // Attachment file missing/unreadable — the row still renders, just without the thumbnail.
      }
    }
    return images;
  }
  // ───────────────────────── Shared page design ─────────────────────────
  // The look is a copy of the approved reference image. The big artwork (corner swooshes with gold
  // ribbons, the navy footer wave, the title banner, the pills, the three summary cards, the
  // divider) is cut out of that reference and shipped as small JPEGs in assets/reports/ with the
  // TEXT painted out; the report then writes the live text (name, phone, e-mail, title, amounts,
  // page number, date…) on top of the artwork at the reference's positions. Everything is measured
  // in reference pixels (the reference is 1024 px wide) and converted with [_s].

  static const double _pageWidth = 595.28; // A4 in points
  static const double _s = _pageWidth / 1024; // reference px → pt
  static const double _k = 0.93; // body artwork scale (the reference page is ~7% taller than A4)
  static const double _m = 14.8; // side margin (tables start at x = 25 px in the reference)
  static const double _firstHeaderH = 236 * _s;
  static const double _nextHeaderH = 122 * _s;
  static const double _footerH = 140; // height of the footer artwork
  // Room the footer reserves in the page flow. Smaller than the artwork on purpose: the cream top of
  // the wave sits behind the end of the body (as in the reference), only the navy band is reserved.
  static const double _footerReserve = 64;

  static const _iconSizes = <String, (double, double)>{
    'cal': (36, 39), 'doc': (36, 39), 'clip': (42, 39), 'up': (38, 39), 'down': (39, 39),
    'coins': (42, 39), 'chart': (44, 38), 'check1': (29, 27), 'check2': (29, 27),
  };

  static const _textDark = PdfColor.fromInt(0xFF101A33);

  Future<_Kit> _loadKit({
    required PersonalData personalData,
    required String appName,
    required PdfReportTexts texts,
  }) async {
    final (regular, bold) = await _loadFonts();
    final logo = await _loadLogo(personalData);
    Future<pw.MemoryImage> asset(String path) async => pw.MemoryImage((await rootBundle.load(path)).buffer.asUint8List());
    final art = <String, pw.MemoryImage>{
      for (final n in _artNames) n: await asset('assets/reports/$n.${_transparentArt.contains(n) ? 'png' : 'jpg'}'),
    };
    final icons = <String, pw.MemoryImage>{
      for (final n in _iconSizes.keys) n: await asset('assets/reports/icons/$n.png'),
    };
    final signature = personalData.signatureEnabled
        ? await _loadCustomOrDefaultImage(personalData.signaturePath, 'assets/icons/default_signature.png')
        : null;
    final stamp = personalData.stampEnabled
        ? await _loadCustomOrDefaultImage(personalData.stampPath, 'assets/icons/default_stamp.png')
        : null;
    return _Kit(
      regular: regular,
      bold: bold,
      logo: logo,
      art: art,
      icons: icons,
      personal: personalData,
      appName: appName,
      texts: texts,
      signature: signature,
      stamp: stamp,
    );
  }

  /// Pieces that overlap other things (so they carry transparency) are PNGs, the rest JPEGs.
  static const _transparentArt = {'pill_notes', 'pill_sig', 'pill_stamp', 'divider'};

  static const _artNames = [
    'header_first', 'header_next', 'footer', 'banner', 'client_pill', 'card_blue', 'card_green',
    'card_gold', 'pill_notes', 'pill_sig', 'pill_stamp', 'divider',
  ];

  /// Image of a reference crop. The reference page is a little taller than A4, so everything is
  /// drawn at [_k] of the reference scale (the child is laid out at full scale and scaled with it).
  pw.Widget _art(_Kit k, String name, double pxWidth, double pxHeight, {pw.Widget? child}) => pw.SizedBox(
        width: pxWidth * _s * _k,
        height: pxHeight * _s * _k,
        child: pw.FittedBox(
          fit: pw.BoxFit.fill,
          child: pw.SizedBox(
            width: pxWidth * _s,
            height: pxHeight * _s,
            child: pw.Stack(
              children: [
                pw.Positioned.fill(child: pw.Image(k.art[name]!, fit: pw.BoxFit.fill)),
                if (child != null) pw.Positioned.fill(child: child),
              ],
            ),
          ),
        ),
      );

  /// Text centred in a box of the given size (shrinks if it does not fit).
  pw.Widget _fit(pw.Widget text) => pw.FittedBox(fit: pw.BoxFit.scaleDown, child: text);

  /// A piece of text placed by reference pixels. [x] is the left or right edge (see [rightEdge]) in
  /// page px, [yc] the vertical centre. Positions are relative to the page's side margin.
  pw.Widget _placed(pw.Widget child, {required double x, required double yc, bool rightEdge = false, double h = 26}) => pw.Positioned(
        left: rightEdge ? null : x * _s - _m,
        right: rightEdge ? (1024 - x) * _s - _m : null,
        top: yc * _s - h / 2,
        child: pw.SizedBox(height: h, child: pw.Column(mainAxisAlignment: pw.MainAxisAlignment.center, children: [child])),
      );

  pw.TextStyle _t(pw.Font f, double size, PdfColor color) => pw.TextStyle(font: f, fontSize: size, color: color);

  pw.Widget _icon(_Kit k, String name, {double scale = 1}) {
    final (w, h) = _iconSizes[name]!;
    return pw.Image(k.icons[name]!, width: w * _s * scale, height: h * _s * scale);
  }

  /// Page 1: the reference's top part (corner swooshes, gold dividers, phone/mail icons) with the
  /// live identity text written beside the icons and the round logo in the middle.
  pw.Widget _fullHeader(_Kit k) {
    final p = k.personal;
    final navy = _t(k.bold, 23, ReportPalette.navy);
    final navyReg = _t(k.regular, 10.5, _textDark);
    return pw.SizedBox(
      height: _firstHeaderH,
      child: pw.Stack(
        overflow: pw.Overflow.visible,
        children: [
          // Arabic block (right side).
          _placed(pw.Text(shapeArabicForPdf(p.nameAr), style: navy), x: 940, yc: 98, rightEdge: true, h: 36),
          _placed(pw.Text(shapeArabicForPdf(p.addressAr), style: _t(k.regular, 9.6, _textDark)), x: 940, yc: 138, rightEdge: true),
          if (p.phone.isNotEmpty) _placed(pw.Text(p.phone, textDirection: pw.TextDirection.ltr, style: navyReg), x: 905, yc: 178, rightEdge: true),
          if (p.email.isNotEmpty) _placed(pw.Text(p.email, textDirection: pw.TextDirection.ltr, style: navyReg), x: 905, yc: 209, rightEdge: true),
          // English block (left side).
          _placed(pw.Text(p.nameEn, textDirection: pw.TextDirection.ltr, style: navy), x: 85, yc: 98, h: 36),
          _placed(pw.Text(p.addressEn, textDirection: pw.TextDirection.ltr, style: _t(k.regular, 8.8, _textDark)), x: 85, yc: 138),
          if (p.phone.isNotEmpty) _placed(pw.Text(p.phone, textDirection: pw.TextDirection.ltr, style: navyReg), x: 123, yc: 178),
          if (p.email.isNotEmpty) _placed(pw.Text(p.email, textDirection: pw.TextDirection.ltr, style: navyReg), x: 123, yc: 209),
          // Round logo with a gold ring, centred between the two gold dividers.
          pw.Positioned(
            left: 512 * _s - 51.75 - _m,
            top: 120 * _s - 51.75,
            child: pw.Container(
              width: 103.5,
              height: 103.5,
              decoration: pw.BoxDecoration(shape: pw.BoxShape.circle, border: pw.Border.all(color: ReportPalette.gold, width: 2.6)),
              child: pw.ClipOval(child: pw.Image(k.logo, fit: pw.BoxFit.cover)),
            ),
          ),
        ],
      ),
    );
  }

  /// Pages 2+: only the room the corner swooshes need.
  pw.Widget _compactHeader(_Kit k) => pw.SizedBox(height: _nextHeaderH);

  pw.Widget _pageFooter(pw.Context context, _Kit k) {
    const sy = _footerH / 261; // the footer artwork is squeezed a little vertically
    pw.Widget at(pw.Widget child, {double? left, double? right, required double yc, double h = 26}) => pw.Positioned(
          left: left,
          right: right,
          top: yc * sy - (_footerH - _footerReserve) - h / 2,
          child: pw.SizedBox(height: h, child: pw.Column(mainAxisAlignment: pw.MainAxisAlignment.center, children: [child])),
        );
    const white = PdfColor.fromInt(0xFFF7F3E8);
    final date = _formatDate(DateTime.now());
    return pw.SizedBox(
      height: _footerReserve,
      child: pw.Stack(
        overflow: pw.Overflow.visible,
        children: [
          // Left: "Dyooni - ديوني".
          at(
            pw.Row(mainAxisSize: pw.MainAxisSize.min, children: [
              pw.Text(shapeArabicForPdf(k.appName), style: _t(k.bold, 16, PdfColors.white)),
              pw.Text('  -  ', style: _t(k.bold, 16, PdfColors.white)),
              pw.Text('Dyooni', textDirection: pw.TextDirection.ltr, style: _t(k.bold, 16, PdfColors.white)),
            ]),
            left: 58 * _s - _m,
            yc: 155,
          ),
          // Centre: page x / y (the page icon is part of the artwork).
          at(
            pw.Row(mainAxisSize: pw.MainAxisSize.min, children: [
              pw.Text(shapeArabicForPdf(k.texts.page), style: _t(k.regular, 12, white)),
              pw.SizedBox(width: 6),
              pw.Text('${context.pageNumber} / ${context.pagesCount}', textDirection: pw.TextDirection.ltr, style: _t(k.regular, 12, white)),
            ]),
            left: 484 * _s - _m,
            yc: 155,
          ),
          // Right: issue date (the calendar icon is part of the artwork).
          at(
            pw.Row(mainAxisSize: pw.MainAxisSize.min, children: [
              pw.Text(shapeArabicForPdf(k.texts.issueDate), style: _t(k.regular, 11, white)),
              pw.SizedBox(width: 4),
              pw.Text(date, textDirection: pw.TextDirection.ltr, style: _t(k.regular, 11, white)),
            ]),
            right: (1024 - 975) * _s - _m,
            yc: 155,
          ),
          // Slogan between the two gold lines.
          pw.Positioned(
            left: 308 * _s - _m,
            top: 208 * sy - (_footerH - _footerReserve) - 14,
            child: pw.SizedBox(
              width: 408 * _s,
              height: 28,
              child: pw.Center(child: _fit(pw.Text(shapeArabicForPdf(k.texts.slogan), style: _t(k.bold, 14, const PdfColor.fromInt(0xFFF2C14E))))),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _titleBanner(String title, _Kit k) => pw.Center(
        child: _art(
          k,
          'banner',
          865,
          90,
          child: pw.Padding(
            padding: const pw.EdgeInsets.symmetric(horizontal: 238 * _s),
            child: pw.Center(child: _fit(pw.Text(shapeArabicForPdf(title), style: _t(k.bold, 24, PdfColors.white)))),
          ),
        ),
      );

  /// The cream pill under the title: "العميل: …  -  النوع: …" (the person icon is part of the art).
  pw.Widget _clientPill(_Kit k, {required String accountName, String? currencyName}) {
    final label = _t(k.bold, 12.5, _textDark);
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 1),
      child: pw.Center(
        child: _art(
          k,
          'client_pill',
          635,
          60,
          child: pw.Padding(
            padding: const pw.EdgeInsets.only(left: 85 * _s, right: 130 * _s),
            child: pw.Center(
              child: _fit(
                pw.Row(mainAxisSize: pw.MainAxisSize.min, children: [
                  pw.Text(shapeArabicForPdf('${k.texts.client} $accountName'), style: label),
                  if (currencyName != null && currencyName.isNotEmpty) ...[
                    pw.Text('   -   ', style: label),
                    pw.Text(shapeArabicForPdf('${k.texts.type} $currencyName'), style: label),
                  ],
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Three summary cards, in the reference's order (RTL, first = right): total debit (blue),
  /// total credit (green), final balance (gold).
  pw.Widget _summaryCards(_Kit k, {required String debit, required String credit, required String balance, required String unit}) {
    pw.Widget card(String art, double w, double cx, PdfColor accent, String label, String value) => _art(
          k,
          art,
          w,
          152,
          child: pw.Stack(
            overflow: pw.Overflow.visible,
            children: [
              for (final (yc, content, size, color, font) in [
                (35.0, label, 13.5, accent, k.bold),
                (86.0, value, 30.0, const PdfColor.fromInt(0xFF0B1B3B), k.bold),
                (128.0, unit, 12.0, const PdfColor.fromInt(0xFF0B1B3B), k.bold),
              ])
                pw.Positioned(
                  left: (cx - 85) * _s,
                  top: (yc - 20) * _s,
                  child: pw.SizedBox(
                    width: 170 * _s,
                    height: 40 * _s,
                    child: pw.Center(
                      child: _fit(pw.Text(
                        content == value ? value : shapeArabicForPdf(content),
                        textDirection: content == value ? pw.TextDirection.ltr : null,
                        style: _t(font, size, color),
                      )),
                    ),
                  ),
                ),
            ],
          ),
        );

    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 6),
      child: pw.Center(
        child: pw.Row(
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            card('card_blue', 331, 153, const PdfColor.fromInt(0xFF0A2A66), k.texts.totalDebit, debit),
            pw.SizedBox(width: 9 * _s),
            card('card_green', 291, 143, const PdfColor.fromInt(0xFF1B6B33), k.texts.totalCredit, credit),
            pw.SizedBox(width: 9 * _s),
            card('card_gold', 331, 203, const PdfColor.fromInt(0xFF6B4A0E), k.texts.finalBalance, balance),
          ],
        ),
      ),
    );
  }

  // ───── table pieces ─────

  static const _tableBorder = pw.TableBorder(
    top: pw.BorderSide(color: ReportPalette.gold, width: 2.2),
    bottom: pw.BorderSide(color: ReportPalette.gold, width: 2.2),
    left: pw.BorderSide(color: ReportPalette.gold, width: 2.2),
    right: pw.BorderSide(color: ReportPalette.gold, width: 2.2),
    horizontalInside: pw.BorderSide(color: PdfColor.fromInt(0xFFD9DCE3), width: 0.7),
    verticalInside: pw.BorderSide(color: PdfColor.fromInt(0xFFD9DCE3), width: 0.7),
  );

  /// Navy header cell: the reference's coloured icon (on the right of the label) + white text.
  pw.Widget _headerCell(_Kit k, String text, {String? icon, double size = 12}) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 3, vertical: 10),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            if (icon != null) ...[_icon(k, icon), pw.SizedBox(width: 5)],
            pw.Flexible(child: pw.Text(shapeArabicForPdf(text), textAlign: pw.TextAlign.center, style: _t(k.bold, size, PdfColors.white))),
          ],
        ),
      );

  pw.Widget _bodyCell(_Kit k, String text, {bool bold = false, PdfColor? color, double size = 12, double vPad = 4.5}) => pw.Padding(
        padding: pw.EdgeInsets.symmetric(horizontal: 4, vertical: vPad),
        child: pw.Text(text, textAlign: pw.TextAlign.center, style: _t(bold ? k.bold : k.regular, size, color ?? _textDark)),
      );

  pw.BoxDecoration? _zebra(int i) => i.isOdd ? const pw.BoxDecoration(color: ReportPalette.zebraFill) : null;

  /// The closing "الرصيد الإجمالي" bar: navy, gold/white totals and a gold final-balance cell. A Row
  /// with the same flex weights as the table above it, so the cells line up with the columns.
  pw.Widget _totalBar(
    _Kit k, {
    required int labelFlex,
    required String label,
    required List<(int flex, String text, bool gold)> cells,
    int fillerFlex = 0,
  }) {
    const height = 38.0;
    pw.Widget cell(int flex, String text, {required bool gold, required bool last}) => pw.Expanded(
          flex: flex,
          child: pw.Container(
            height: height,
            alignment: pw.Alignment.center,
            decoration: pw.BoxDecoration(
              gradient: last
                  ? const pw.LinearGradient(begin: pw.Alignment.topCenter, end: pw.Alignment.bottomCenter, colors: [PdfColor.fromInt(0xFFFFE9A8), PdfColor.fromInt(0xFFEDB93C)])
                  : null,
              color: last ? null : ReportPalette.navy,
              border: const pw.Border(left: pw.BorderSide(color: PdfColor.fromInt(0xFF2A4A86), width: 0.6)),
            ),
            child: pw.Text(
              text,
              textDirection: pw.TextDirection.ltr,
              style: _t(k.bold, last ? 17 : 15, last ? ReportPalette.navy : (gold ? ReportPalette.goldLight : PdfColors.white)),
            ),
          ),
        );

    return pw.Container(
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          left: pw.BorderSide(color: ReportPalette.gold, width: 2.2),
          right: pw.BorderSide(color: ReportPalette.gold, width: 2.2),
          bottom: pw.BorderSide(color: ReportPalette.gold, width: 2.2),
        ),
      ),
      child: pw.Row(
        children: [
          pw.Expanded(
            flex: labelFlex,
            child: pw.Container(
              height: height,
              color: ReportPalette.navy,
              alignment: pw.Alignment.centerRight,
              padding: const pw.EdgeInsets.only(right: 20),
              child: pw.Row(
                mainAxisSize: pw.MainAxisSize.min,
                children: [_icon(k, 'chart'), pw.SizedBox(width: 8), pw.Text(shapeArabicForPdf(label), style: _t(k.bold, 15, PdfColors.white))],
              ),
            ),
          ),
          for (var i = 0; i < cells.length; i++) cell(cells[i].$1, cells[i].$2, gold: cells[i].$3, last: i == cells.length - 1 && fillerFlex == 0),
          if (fillerFlex > 0) pw.Expanded(flex: fillerFlex, child: pw.Container(height: height, color: ReportPalette.navy)),
        ],
      ),
    );
  }

  // ───── notes, stamp, signature ─────

  /// A pill from the reference (with its tapered gold lines) carrying a live label.
  pw.Widget _pill(_Kit k, String art, double pxW, double pxH, String label) => _art(
        k,
        art,
        pxW,
        pxH,
        child: pw.Center(child: _fit(pw.Text(shapeArabicForPdf(label), style: _t(k.bold, 14, PdfColors.white)))),
      );

  pw.Widget _notesBox(_Kit k) => pw.Stack(
        alignment: pw.Alignment.topCenter,
        children: [
          pw.Container(
            width: double.infinity,
            margin: const pw.EdgeInsets.only(top: 25 * _s * _k),
            padding: const pw.EdgeInsets.fromLTRB(0, 56 * _s * _k, 85, 8),
            decoration: pw.BoxDecoration(
              gradient: const pw.LinearGradient(begin: pw.Alignment.topCenter, end: pw.Alignment.bottomCenter, colors: [PdfColor.fromInt(0xFFFFF8E6), PdfColor.fromInt(0xFFFDEBC6)]),
              borderRadius: pw.BorderRadius.circular(16),
              border: pw.Border.all(color: ReportPalette.gold, width: 1.8),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                for (var i = 0; i < k.texts.notes.length; i++)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 3),
                    child: pw.Row(
                      mainAxisSize: pw.MainAxisSize.min,
                      children: [
                        _icon(k, i.isEven ? 'check1' : 'check2'),
                        pw.SizedBox(width: 8),
                        pw.Text(shapeArabicForPdf(k.texts.notes[i]), style: _t(k.bold, 11.5, _textDark)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.only(right: 0),
            child: _art(
              k,
              'pill_notes',
              338,
              62,
              child: pw.Padding(
                padding: const pw.EdgeInsets.only(left: 66 * _s, right: 112 * _s),
                child: pw.Center(child: _fit(pw.Text(shapeArabicForPdf(k.texts.notesTitle), style: _t(k.bold, 14, PdfColors.white)))),
              ),
            ),
          ),
        ],
      );

  pw.Widget _signatureAndStamp(_Kit k, {required String signatureLabel, required String stampLabel}) {
    if (k.signature == null && k.stamp == null) return pw.SizedBox();
    pw.Widget column(pw.Widget pill, pw.MemoryImage? image) => pw.Expanded(
          child: pw.Column(
            children: [
              pill,
              pw.SizedBox(height: 8),
              pw.SizedBox(height: 80, child: image == null ? null : pw.Image(image, fit: pw.BoxFit.contain)),
            ],
          ),
        );
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        column(_pill(k, 'pill_stamp', 338, 54, stampLabel), k.stamp), // right
        pw.SizedBox(width: 48 * _s * _k, height: 112, child: pw.Image(k.art['divider']!, fit: pw.BoxFit.fill)),
        column(_pill(k, 'pill_sig', 347, 54, signatureLabel), k.signature), // left
      ],
    );
  }

  /// End of every report, in the reference's order: the notes box, then stamp (right) and
  /// signature (left) under their pills. One non-spanning block, so it never splits over two pages.
  pw.Widget _closingBlock(_Kit k, {required String signatureLabel, required String stampLabel}) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 12),
        child: pw.Column(
          children: [
            _notesBox(k),
            pw.SizedBox(height: 10),
            _signatureAndStamp(k, signatureLabel: signatureLabel, stampLabel: stampLabel),
          ],
        ),
      );

  void _addReportPages({
    required pw.Document doc,
    required _Kit kit,
    required String reportTitle,
    required String signatureLabel,
    required String stampLabel,
    required List<pw.Widget> body,
  }) {
    doc.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.symmetric(horizontal: _m),
          textDirection: pw.TextDirection.rtl,
          theme: pw.ThemeData.withFont(base: kit.regular, bold: kit.bold),
          buildBackground: (context) => pw.FullPage(
            ignoreMargins: true,
            child: pw.Stack(
              children: [
                pw.Positioned.fill(child: pw.Container(color: ReportPalette.pageBg)),
                pw.Positioned(
                  top: 0,
                  left: 0,
                  child: pw.Image(
                    kit.art[context.pageNumber == 1 ? 'header_first' : 'header_next']!,
                    width: _pageWidth,
                    height: context.pageNumber == 1 ? _firstHeaderH : _nextHeaderH,
                    fit: pw.BoxFit.fill,
                  ),
                ),
                pw.Positioned(bottom: 0, left: 0, child: pw.Image(kit.art['footer']!, width: _pageWidth, height: _footerH, fit: pw.BoxFit.fill)),
              ],
            ),
          ),
        ),
        header: (context) => context.pageNumber == 1 ? _fullHeader(kit) : _compactHeader(kit),
        footer: (context) => _pageFooter(context, kit),
        build: (context) => [
          _titleBanner(reportTitle, kit),
          ...body,
          _closingBlock(kit, signatureLabel: signatureLabel, stampLabel: stampLabel),
        ],
      ),
    );
  }

  // ───────────────────────── Report types ─────────────────────────

  /// "إجمالي المبالغ" — one row per account (name, balance, direction, last activity), summary
  /// cards on top and a closing total bar.
  Future<Uint8List> buildSummaryTotals({
    required PersonalData personalData,
    required String appName,
    required String reportTitle,
    required String dateHeader,
    required String directionHeader,
    required String balanceHeader,
    required String accountNameHeader,
    required String creditLabel,
    required String debitLabel,
    required String totalRowLabel,
    required String signatureLabel,
    required String stampLabel,
    required List<ReportRow> rows,
    String languageCode = 'ar',
  }) async {
    final k = await _loadKit(personalData: personalData, appName: appName, texts: PdfReportTexts.forLanguage(languageCode));
    final doc = pw.Document();

    var totalCredit = 0.0;
    var totalDebit = 0.0;
    for (final row in rows) {
      if (row.balance >= 0) {
        totalCredit += row.balance;
      } else {
        totalDebit += -row.balance;
      }
    }
    final net = totalCredit - totalDebit;

    _addReportPages(
      doc: doc,
      kit: k,
      reportTitle: reportTitle,
      signatureLabel: signatureLabel,
      stampLabel: stampLabel,
      body: [
        _summaryCards(k, debit: _money(totalDebit), credit: _money(totalCredit), balance: _money(net), unit: k.texts.unitFor(null)),
        pw.SizedBox(height: 10),
        pw.Table(
          border: _tableBorder,
          columnWidths: const {
            0: pw.FlexColumnWidth(30),
            1: pw.FlexColumnWidth(20),
            2: pw.FlexColumnWidth(20),
            3: pw.FlexColumnWidth(20),
          },
          children: [
            pw.TableRow(
              repeat: true,
              decoration: const pw.BoxDecoration(color: ReportPalette.navy),
              children: [
                _headerCell(k, accountNameHeader, icon: 'doc'),
                _headerCell(k, balanceHeader, icon: 'coins'),
                _headerCell(k, directionHeader, icon: 'up'),
                _headerCell(k, dateHeader, icon: 'cal'),
              ],
            ),
            for (var i = 0; i < rows.length; i++)
              pw.TableRow(
                decoration: _zebra(i),
                children: [
                  _bodyCell(k, shapeArabicForPdf(rows[i].account.name)),
                  _bodyCell(k, _money(rows[i].balance)),
                  _bodyCell(k, shapeArabicForPdf(rows[i].balance >= 0 ? creditLabel : debitLabel)),
                  _bodyCell(k, _formatDate(rows[i].lastActivityDate)),
                ],
              ),
          ],
        ),
        _totalBar(k, labelFlex: 30, label: totalRowLabel, cells: [(20, _money(net), false)], fillerFlex: 40),
      ],
    );
    return doc.save();
  }

  /// "تقرير كشف الحساب" — the full ledger for ONE account: date, details, attachments, debit,
  /// credit and running balance, with summary cards on top and a closing total bar.
  Future<Uint8List> buildAccountStatement({
    required PersonalData personalData,
    required String appName,
    required String reportTitle,
    required String dateHeader,
    required String detailsHeader,
    required String debitHeader,
    required String creditHeader,
    required String balanceHeader,
    required String totalRowLabel,
    required String signatureLabel,
    required String stampLabel,
    required List<StatementRow> rows,
    String attachmentsHeader = 'المرفقات',
    String voiceLabel = 'تسجيل صوتي',
    String? accountName,
    String? currencyName,
    String languageCode = 'ar',
  }) async {
    final k = await _loadKit(personalData: personalData, appName: appName, texts: PdfReportTexts.forLanguage(languageCode));
    final attachmentImages = await _loadAttachments(rows);
    final doc = pw.Document();

    var totalCredit = 0.0;
    var totalDebit = 0.0;
    for (final row in rows) {
      if (row.transaction.direction == AccountDirection.credit) {
        totalCredit += row.transaction.amount;
      } else {
        totalDebit += row.transaction.amount;
      }
    }
    final finalBalance = rows.isEmpty ? 0.0 : rows.last.runningBalance;

    // Column weights (RTL: the first column is the right-most). The same numbers drive the table
    // and the closing total bar so their cells line up.
    const dateW = 149, detailsW = 170, attachW = 163, debitW = 155, creditW = 142, balanceW = 194;
    const leadingFlex = dateW + detailsW + attachW;

    _addReportPages(
      doc: doc,
      kit: k,
      reportTitle: reportTitle,
      signatureLabel: signatureLabel,
      stampLabel: stampLabel,
      body: [
        if (accountName != null && accountName.isNotEmpty) _clientPill(k, accountName: accountName, currencyName: currencyName),
        _summaryCards(k, debit: _money(totalDebit), credit: _money(totalCredit), balance: _money(finalBalance), unit: k.texts.unitFor(currencyName)),
        pw.SizedBox(height: 10),
        pw.Table(
          border: _tableBorder,
          columnWidths: {
            0: const pw.FlexColumnWidth(149),
            1: const pw.FlexColumnWidth(170),
            2: const pw.FlexColumnWidth(163),
            3: const pw.FlexColumnWidth(155),
            4: const pw.FlexColumnWidth(142),
            5: const pw.FlexColumnWidth(194),
          },
          children: [
            pw.TableRow(
              repeat: true,
              decoration: const pw.BoxDecoration(color: ReportPalette.navy),
              children: [
                _headerCell(k, dateHeader, icon: 'cal'),
                _headerCell(k, detailsHeader, icon: 'doc'),
                _headerCell(k, attachmentsHeader, icon: 'clip'),
                _headerCell(k, debitHeader, icon: 'up'),
                _headerCell(k, creditHeader, icon: 'down'),
                _headerCell(k, balanceHeader, icon: 'coins'),
              ],
            ),
            for (var i = 0; i < rows.length; i++)
              pw.TableRow(
                decoration: _zebra(i),
                children: [
                  _bodyCell(k, _formatDate(rows[i].transaction.date)),
                  _bodyCell(k, shapeArabicForPdf(rows[i].transaction.details ?? '—')),
                  _attachmentsCell(
                      k,
                      image: attachmentImages[rows[i].transaction.id],
                      voiceText: rows[i].transaction.voiceRecording != null ? shapeArabicForPdf(voiceLabel) : null,
                    ),
                  _bodyCell(k, rows[i].transaction.direction == AccountDirection.debit ? _money(rows[i].transaction.amount) : '0'),
                  _bodyCell(k, rows[i].transaction.direction == AccountDirection.credit ? _money(rows[i].transaction.amount) : '0'),
                  _bodyCell(k, _money(rows[i].runningBalance), bold: true),
                ],
              ),
          ],
        ),
        _totalBar(
          k,
          labelFlex: leadingFlex,
          label: totalRowLabel,
          cells: [(debitW, _money(totalDebit), true), (creditW, _money(totalCredit), false), (balanceW, _money(finalBalance), false)],
        ),
      ],
    );
    return doc.save();
  }

  /// Any [TabularReport]: same letterhead, title banner, gold-framed tables and closing block.
  Future<Uint8List> buildTabular({
    required PersonalData personalData,
    required String appName,
    required TabularReport report,
    required String signatureLabel,
    required String stampLabel,
    String languageCode = 'ar',
  }) async {
    final k = await _loadKit(personalData: personalData, appName: appName, texts: PdfReportTexts.forLanguage(languageCode));
    final doc = pw.Document();

    // A table's heading must never be left alone at the bottom of a page: when less than 110 pt
    // remain, a page break comes first (NewPage must be a direct child of the page's build list).
    List<pw.Widget> tableWidget(ReportTable table) {
      final columns = table.headers.length;
      final weights = List<double>.filled(columns, 1);
      for (var c = 0; c < columns; c++) {
        var longest = table.headers[c].length;
        for (final line in table.lines) {
          if (c < line.cells.length && line.cells[c].length > longest) longest = line.cells[c].length;
        }
        weights[c] = longest.clamp(6, 28).toDouble();
      }
      final column = pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (table.heading != null)
            pw.Container(
              width: double.infinity,
              margin: const pw.EdgeInsets.only(top: 14, bottom: 6),
              padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: pw.BoxDecoration(
                color: ReportPalette.navy,
                borderRadius: pw.BorderRadius.circular(10),
                border: pw.Border.all(color: ReportPalette.gold, width: 1.2),
              ),
              child: pw.Row(
                children: [
                  _icon(k, 'doc', scale: 0.6),
                  pw.SizedBox(width: 6),
                  pw.Expanded(child: pw.Text(shapeArabicForPdf(table.heading!), style: pw.TextStyle(font: k.bold, fontSize: 12.5, color: PdfColors.white))),
                ],
              ),
            ),
          pw.Table(
            border: _tableBorder,
            columnWidths: {for (var c = 0; c < columns; c++) c: pw.FlexColumnWidth(weights[c])},
            children: [
              pw.TableRow(
                repeat: true,
                decoration: const pw.BoxDecoration(color: ReportPalette.navy),
                children: [for (final h in table.headers) _headerCell(k, h, size: 10.5)],
              ),
              for (var i = 0; i < table.lines.length; i++)
                pw.TableRow(
                  decoration: switch (table.lines[i].style) {
                    ReportLineStyle.total => const pw.BoxDecoration(color: ReportPalette.totalFill),
                    ReportLineStyle.subtle => const pw.BoxDecoration(color: ReportPalette.subtleFill),
                    ReportLineStyle.normal => _zebra(i),
                  },
                  children: [
                    for (var c = 0; c < columns; c++)
                      _bodyCell(
                        k,
                        shapeArabicForPdf(c < table.lines[i].cells.length ? table.lines[i].cells[c] : ''),
                        bold: table.lines[i].style == ReportLineStyle.total,
                        size: 10.5,
                        vPad: 6,
                        color: table.lines[i].style == ReportLineStyle.total ? ReportPalette.navy : null,
                      ),
                  ],
                ),
            ],
          ),
        ],
      );
      return [if (table.heading != null) pw.NewPage(freeSpace: 110), column];
    }

    _addReportPages(
      doc: doc,
      kit: k,
      reportTitle: report.title,
      signatureLabel: signatureLabel,
      stampLabel: stampLabel,
      body: [
        pw.SizedBox(height: 4),
        for (final table in report.tables) ...tableWidget(table),
      ],
    );
    return doc.save();
  }

  /// 12345.6 → "12,346" (whole units, thousands grouped, sign dropped — direction is shown by
  /// the له/عليه columns and labels).
  String _money(double value) {
    final digits = value.abs().toStringAsFixed(0);
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '—';
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// The "المرفقات" cell: the photo (whole, never cropped) and a "voice recording" note when the
  /// entry has one (audio itself can't live in a PDF). Empty entries show a dash.
  pw.Widget _attachmentsCell(_Kit k, {required pw.MemoryImage? image, required String? voiceText}) {
    if (image == null && voiceText == null) return _bodyCell(k, '—', bold: true);
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Column(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          if (image != null)
            pw.Container(
              constraints: const pw.BoxConstraints(maxHeight: 170),
              decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey400, width: 0.5)),
              child: pw.Image(image, fit: pw.BoxFit.contain),
            ),
          if (image != null && voiceText != null) pw.SizedBox(height: 4),
          if (voiceText != null) pw.Text(voiceText, style: pw.TextStyle(font: k.regular, fontSize: 9.5), textAlign: pw.TextAlign.center),
        ],
      ),
    );
  }
}

/// Everything a report page needs, loaded once per report (fonts, logo, reference artwork, icons…).
class _Kit {
  const _Kit({
    required this.regular,
    required this.bold,
    required this.logo,
    required this.art,
    required this.icons,
    required this.personal,
    required this.appName,
    required this.texts,
    required this.signature,
    required this.stamp,
  });

  final pw.Font regular;
  final pw.Font bold;
  final pw.MemoryImage logo;
  final Map<String, pw.MemoryImage> art;
  final Map<String, pw.MemoryImage> icons;
  final PersonalData personal;
  final String appName;
  final PdfReportTexts texts;
  final pw.MemoryImage? signature;
  final pw.MemoryImage? stamp;
}

/// The fixed texts of the report design in the two app languages. Kept here so the PDF layer
/// needs no Flutter l10n dependency.
class PdfReportTexts {
  const PdfReportTexts({
    required this.notesTitle,
    required this.notes,
    required this.issueDate,
    required this.page,
    required this.client,
    required this.type,
    required this.totalDebit,
    required this.totalCredit,
    required this.finalBalance,
    required this.slogan,
    required this.unit,
    required this.localCurrencyName,
  });

  final String notesTitle;
  final List<String> notes;
  final String issueDate;
  final String page;
  final String client;
  final String type;
  final String totalDebit;
  final String totalCredit;
  final String finalBalance;
  final String slogan;
  final String unit; // shown under the card amounts (the reference shows «ريال»)
  final String localCurrencyName; // the app's name for the local currency («محلي»)

  /// The currency label under the card amounts: «ريال» for the local currency, otherwise the
  /// currency's own name.
  String unitFor(String? currencyName) =>
      currencyName == null || currencyName.isEmpty || currencyName == localCurrencyName ? unit : currencyName;

  static const ar = PdfReportTexts(
    notesTitle: 'ملاحظات مهمة',
    notes: ['هذا التقرير يوضح جميع الحركات المالية لحساب العميل حتى تاريخ إصدار التقرير.', 'في حال وجود أي استفسار يرجى التواصل معنا.'],
    issueDate: 'تاريخ الإصدار:',
    page: 'صفحة',
    client: 'العميل:',
    type: 'النوع:',
    totalDebit: 'إجمالي عليه',
    totalCredit: 'إجمالي له',
    finalBalance: 'الرصيد النهائي',
    slogan: 'مع ديوني ... إدارة أسهل لحساباتك',
    unit: 'ريال',
    localCurrencyName: 'محلي',
  );

  static const en = PdfReportTexts(
    notesTitle: 'Important notes',
    notes: ['This report shows all financial movements up to its issue date.', 'For any inquiry, please contact us.'],
    issueDate: 'Issue date:',
    page: 'Page',
    client: 'Client:',
    type: 'Type:',
    totalDebit: 'Total debit',
    totalCredit: 'Total credit',
    finalBalance: 'Final balance',
    slogan: 'With Dyooni ... managing your accounts is easier',
    unit: 'YER',
    localCurrencyName: 'Local',
  );

  static PdfReportTexts forLanguage(String code) => code.toLowerCase().startsWith('ar') ? ar : en;
}

/// Runs on a background isolate (via `compute`): shrinks a photo to at most 1400 px on its longest
/// side and re-encodes it as JPEG. Anything that can't be decoded is embedded as it is.
Uint8List _prepareAttachmentBytes(Uint8List bytes) {
  try {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    final longest = decoded.width > decoded.height ? decoded.width : decoded.height;
    final resized = longest > 1400
        ? img.copyResize(decoded, width: decoded.width >= decoded.height ? 1400 : null, height: decoded.height > decoded.width ? 1400 : null)
        : decoded;
    // A picture with transparency stays PNG (JPEG would turn the transparent parts black).
    return Uint8List.fromList(resized.hasAlpha ? img.encodePng(resized) : img.encodeJpg(resized, quality: 85));
  } catch (_) {
    return bytes;
  }
}


/// `compute` entry point of [PdfReportService._shrink]: (bytes, longest side in px).
Uint8List _shrinkImageBytes((Uint8List, int) job) {
  final (bytes, maxSide) = job;
  try {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    final longest = decoded.width > decoded.height ? decoded.width : decoded.height;
    if (longest <= maxSide) return bytes;
    final resized = img.copyResize(
      decoded,
      width: decoded.width >= decoded.height ? maxSide : null,
      height: decoded.height > decoded.width ? maxSide : null,
    );
    return Uint8List.fromList(resized.hasAlpha ? img.encodePng(resized) : img.encodeJpg(resized, quality: 88));
  } catch (_) {
    return bytes;
  }
}
