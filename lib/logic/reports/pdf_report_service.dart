import 'dart:io';
import 'dart:math' as math;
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
  // Every report type goes through [_addReportPages], so the look (matching the approved
  // reference image) is defined once: cream page, navy/gold corner swooshes, a centred gold-ringed
  // logo between the Arabic (right) and English (left) identity blocks, a title banner, an info
  // pill, summary cards, gold-framed tables with a navy header, an "important notes" box,
  // stamp + signature, and a navy footer with the page number, the issue date and the slogan.
  // The full header is printed on page 1; later pages only reserve room for the corner swooshes
  // (more room for the table, and the identity is already on page 1).

  static const double _pageWidth = 595.28; // A4 in points
  static const double _headerImageHeight = _pageWidth * 150 / 1000;
  static const double _footerImageHeight = _pageWidth * 150 / 1000;
  static const double _firstHeaderHeight = 146;
  static const double _nextHeaderHeight = 60;
  static const double _footerHeight = 70;

  Future<_Kit> _loadKit({
    required PersonalData personalData,
    required String appName,
    required PdfReportTexts texts,
  }) async {
    final (regular, bold) = await _loadFonts();
    final logo = await _loadLogo(personalData);
    final headerData = await rootBundle.load('assets/reports/header_decoration.jpg');
    final footerData = await rootBundle.load('assets/reports/footer_decoration.jpg');
    final icons = <String, pw.MemoryImage>{};
    for (final name in _iconNames) {
      final data = await rootBundle.load('assets/reports/icons/$name.png');
      icons[name] = pw.MemoryImage(data.buffer.asUint8List());
    }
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
      headerImage: pw.MemoryImage(headerData.buffer.asUint8List()),
      footerImage: pw.MemoryImage(footerData.buffer.asUint8List()),
      icons: icons,
      personal: personalData,
      appName: appName,
      texts: texts,
      signature: signature,
      stamp: stamp,
    );
  }

  static const _iconNames = [
    'phone', 'mail', 'person', 'calendar', 'doc', 'clip', 'chart', 'info', 'check',
    'up_red', 'down_green', 'arrow_up', 'arrow_down', 'coins',
  ];

  pw.Widget _goldLine({double height = 1.3}) => pw.Container(height: height, color: ReportPalette.gold);

  pw.Widget _verticalDivider(double height) => pw.Container(
        width: 1.2,
        height: height,
        margin: const pw.EdgeInsets.symmetric(horizontal: 10),
        color: ReportPalette.gold,
      );

  /// Page 1: identity (Arabic right, English left), the gold-ringed circular logo in the middle.
  pw.Widget _fullHeader(_Kit k) {
    final p = k.personal;
    pw.Widget contact(String value, String icon, {required bool arabicSide}) {
      final text = pw.Text(value, textDirection: pw.TextDirection.ltr, style: pw.TextStyle(font: k.regular, fontSize: 10, color: ReportPalette.navy));
      final ico = k.icon(icon, 12);
      return pw.Padding(
        padding: const pw.EdgeInsets.only(top: 4),
        child: pw.Row(
          mainAxisSize: pw.MainAxisSize.min,
          // RTL row: the first child is the rightmost. Arabic block: icon on the right edge.
          // English block: icon on the left edge.
          children: arabicSide ? [ico, pw.SizedBox(width: 5), text] : [text, pw.SizedBox(width: 5), ico],
        ),
      );
    }

    final arabic = pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start, // RTL → right edge
      mainAxisSize: pw.MainAxisSize.min,
      children: [
        pw.Text(shapeArabicForPdf(p.nameAr), style: pw.TextStyle(font: k.bold, fontSize: 21, color: ReportPalette.navy)),
        pw.SizedBox(height: 1),
        pw.Text(shapeArabicForPdf(p.addressAr), style: pw.TextStyle(font: k.regular, fontSize: 10.5, color: ReportPalette.navy)),
        if (p.phone.isNotEmpty) contact(p.phone, 'phone', arabicSide: true),
        if (p.email.isNotEmpty) contact(p.email, 'mail', arabicSide: true),
      ],
    );
    final english = pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.end, // RTL → left edge
      mainAxisSize: pw.MainAxisSize.min,
      children: [
        pw.Text(p.nameEn, textDirection: pw.TextDirection.ltr, style: pw.TextStyle(font: k.bold, fontSize: 21, color: ReportPalette.navy)),
        pw.SizedBox(height: 1),
        pw.Text(p.addressEn, textDirection: pw.TextDirection.ltr, style: pw.TextStyle(font: k.regular, fontSize: 9.5, color: ReportPalette.navy)),
        if (p.phone.isNotEmpty) contact(p.phone, 'phone', arabicSide: false),
        if (p.email.isNotEmpty) contact(p.email, 'mail', arabicSide: false),
      ],
    );
    final logo = pw.Container(
      width: 96,
      height: 96,
      decoration: pw.BoxDecoration(shape: pw.BoxShape.circle, border: pw.Border.all(color: ReportPalette.gold, width: 3)),
      child: pw.ClipOval(child: pw.Image(k.logo, fit: pw.BoxFit.cover)),
    );
    return pw.Container(
      height: _firstHeaderHeight,
      padding: const pw.EdgeInsets.only(top: 38),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Expanded(child: arabic),
          _verticalDivider(80),
          logo,
          _verticalDivider(80),
          pw.Expanded(child: english),
        ],
      ),
    );
  }

  /// Pages 2+: only the room the corner swooshes need, plus the app name in the free centre.
  pw.Widget _compactHeader(_Kit k) => pw.Container(
        height: _nextHeaderHeight,
        alignment: pw.Alignment.topCenter,
        padding: const pw.EdgeInsets.only(top: 26),
        child: pw.Text(shapeArabicForPdf(k.appName), style: pw.TextStyle(font: k.bold, fontSize: 11, color: ReportPalette.gold)),
      );

  pw.Widget _pageFooter(pw.Context context, _Kit k) {
    final white = pw.TextStyle(font: k.regular, fontSize: 10, color: PdfColors.white);
    final whiteBold = pw.TextStyle(font: k.bold, fontSize: 11.5, color: PdfColors.white);
    pw.Widget cell(List<pw.Widget> children) => pw.Expanded(child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, mainAxisSize: pw.MainAxisSize.min, children: children));
    pw.Widget footDivider() => pw.Container(width: 1, height: 16, color: ReportPalette.gold);

    return pw.Container(
      height: _footerHeight,
      alignment: pw.Alignment.bottomCenter,
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Column(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          pw.Row(
            children: [
              cell([pw.Text('${shapeArabicForPdf(k.appName)}  -  Dyooni', style: whiteBold)]),
              footDivider(),
              cell([
                k.icon('doc', 13),
                pw.SizedBox(width: 5),
                pw.Text(shapeArabicForPdf(k.texts.page), style: white),
                pw.SizedBox(width: 4),
                pw.Text('${context.pageNumber} / ${context.pagesCount}', textDirection: pw.TextDirection.ltr, style: white),
              ]),
              footDivider(),
              cell([
                k.icon('calendar', 13),
                pw.SizedBox(width: 5),
                pw.Text(shapeArabicForPdf(k.texts.issueDate), style: white),
                pw.SizedBox(width: 4),
                pw.Text(_formatDate(DateTime.now()), textDirection: pw.TextDirection.ltr, style: white),
              ]),
            ],
          ),
          pw.SizedBox(height: 3),
          pw.Padding(
            padding: const pw.EdgeInsets.symmetric(horizontal: 40),
            child: pw.Row(
              children: [
                pw.Expanded(child: _goldLine(height: 1)),
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 10),
                  child: pw.Text(shapeArabicForPdf(k.texts.slogan), style: pw.TextStyle(font: k.bold, fontSize: 11.5, color: ReportPalette.goldLight)),
                ),
                pw.Expanded(child: _goldLine(height: 1)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _titleBanner(String title, _Kit k) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 2),
        child: pw.Row(
          children: [
            pw.Expanded(child: _goldLine()),
            pw.SizedBox(width: 6),
            pw.Container(
              constraints: const pw.BoxConstraints(minWidth: 230, maxWidth: 380),
              padding: const pw.EdgeInsets.symmetric(horizontal: 26, vertical: 9),
              decoration: pw.BoxDecoration(
                color: ReportPalette.navy,
                borderRadius: pw.BorderRadius.circular(16),
                border: pw.Border.all(color: ReportPalette.gold, width: 2),
              ),
              child: pw.Center(
                child: pw.Text(shapeArabicForPdf(title), textAlign: pw.TextAlign.center, style: pw.TextStyle(font: k.bold, fontSize: 17, wordSpacing: 3, color: PdfColors.white)),
              ),
            ),
            pw.SizedBox(width: 6),
            pw.Expanded(child: _goldLine()),
          ],
        ),
      );

  /// The cream pill under the title: "العميل: …  -  النوع: …" (person icon on the right).
  pw.Widget _clientPill(_Kit k, {String? accountName, String? currencyName}) {
    final label = pw.TextStyle(font: k.bold, fontSize: 11.5, color: ReportPalette.navy);
    final value = pw.TextStyle(font: k.regular, fontSize: 11.5, color: ReportPalette.navy);
    final parts = <pw.Widget>[
      k.icon('person', 15),
      pw.SizedBox(width: 6),
      if (accountName != null && accountName.isNotEmpty) ...[
        pw.Text(shapeArabicForPdf(k.texts.client), style: label),
        pw.SizedBox(width: 4),
        pw.Text(shapeArabicForPdf(accountName), style: value),
      ],
      if (accountName != null && accountName.isNotEmpty && currencyName != null && currencyName.isNotEmpty)
        pw.Padding(padding: const pw.EdgeInsets.symmetric(horizontal: 10), child: pw.Text('-', style: value)),
      if (currencyName != null && currencyName.isNotEmpty) ...[
        pw.Text(shapeArabicForPdf(k.texts.type), style: label),
        pw.SizedBox(width: 4),
        pw.Text(shapeArabicForPdf(currencyName), style: value),
      ],
    ];
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 12),
      child: pw.Center(
        child: pw.Container(
          padding: const pw.EdgeInsets.symmetric(horizontal: 22, vertical: 7),
          decoration: pw.BoxDecoration(
            color: ReportPalette.stripFill,
            borderRadius: pw.BorderRadius.circular(18),
            border: pw.Border.all(color: ReportPalette.gold, width: 1),
          ),
          child: pw.Row(mainAxisSize: pw.MainAxisSize.min, children: parts),
        ),
      ),
    );
  }

  /// Three summary cards. RTL order (first = right): total debit (blue), total credit (green),
  /// final balance (gold).
  pw.Widget _summaryCards(_Kit k, {required String debit, required String credit, required String balance, required String unit}) {
    pw.Widget card({
      required String label,
      required String value,
      required String iconName,
      required List<PdfColor> gradient,
      required PdfColor border,
      required PdfColor accent,
    }) =>
        pw.Expanded(
          child: pw.Container(
            margin: const pw.EdgeInsets.symmetric(horizontal: 4),
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: pw.BoxDecoration(
              gradient: pw.LinearGradient(begin: pw.Alignment.topCenter, end: pw.Alignment.bottomCenter, colors: gradient),
              borderRadius: pw.BorderRadius.circular(12),
              border: pw.Border.all(color: border, width: 1.2),
            ),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  mainAxisSize: pw.MainAxisSize.min,
                  children: [
                    k.icon(iconName, 15),
                    pw.SizedBox(width: 5),
                    pw.Text(shapeArabicForPdf(label), style: pw.TextStyle(font: k.bold, fontSize: 11, color: accent)),
                  ],
                ),
                pw.SizedBox(height: 4),
                pw.Text(value, textDirection: pw.TextDirection.ltr, style: pw.TextStyle(font: k.bold, fontSize: 25, color: ReportPalette.navy)),
                pw.Text(shapeArabicForPdf(unit), style: pw.TextStyle(font: k.bold, fontSize: 10.5, color: accent)),
              ],
            ),
          ),
        );

    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 12),
      child: pw.Row(
        children: [
          card(
            label: k.texts.totalDebit,
            value: debit,
            iconName: 'arrow_up',
            gradient: const [PdfColor.fromInt(0xFFEEF4FD), PdfColor.fromInt(0xFFD7E5F8)],
            border: const PdfColor.fromInt(0xFF7EA2D8),
            accent: const PdfColor.fromInt(0xFF123A86),
          ),
          card(
            label: k.texts.totalCredit,
            value: credit,
            iconName: 'arrow_down',
            gradient: const [PdfColor.fromInt(0xFFEFF9F1), PdfColor.fromInt(0xFFD4EEDA)],
            border: const PdfColor.fromInt(0xFF7BBF8A),
            accent: const PdfColor.fromInt(0xFF1F7A43),
          ),
          card(
            label: k.texts.finalBalance,
            value: balance,
            iconName: 'coins',
            gradient: const [PdfColor.fromInt(0xFFFFF6DA), PdfColor.fromInt(0xFFF6DC98)],
            border: ReportPalette.gold,
            accent: const PdfColor.fromInt(0xFF8A5E10),
          ),
        ],
      ),
    );
  }

  // ───── table pieces ─────

  static const _tableBorder = pw.TableBorder(
    top: pw.BorderSide(color: ReportPalette.gold, width: 1.6),
    bottom: pw.BorderSide(color: ReportPalette.gold, width: 1.6),
    left: pw.BorderSide(color: ReportPalette.gold, width: 1.6),
    right: pw.BorderSide(color: ReportPalette.gold, width: 1.6),
    horizontalInside: pw.BorderSide(color: ReportPalette.border, width: 0.5),
    verticalInside: pw.BorderSide(color: ReportPalette.border, width: 0.5),
  );

  /// Navy header cell: optional gold/coloured icon + white text.
  pw.Widget _headerCell(_Kit k, String text, {String? icon}) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            if (icon != null) ...[k.icon(icon, 12), pw.SizedBox(width: 4)],
            pw.Flexible(child: pw.Text(shapeArabicForPdf(text), textAlign: pw.TextAlign.center, style: pw.TextStyle(font: k.bold, fontSize: 10.5, color: PdfColors.white))),
          ],
        ),
      );

  pw.Widget _bodyCell(_Kit k, String text, {bool bold = false, PdfColor? color}) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: pw.Text(
          text,
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(font: bold ? k.bold : k.regular, fontSize: 10, color: color ?? PdfColors.black),
        ),
      );

  pw.BoxDecoration? _zebra(int i) => i.isOdd ? const pw.BoxDecoration(color: ReportPalette.zebraFill) : null;

  /// The closing "الرصيد الإجمالي" bar (navy, with a gold final-balance cell) — a Row with the same
  /// flex weights as the table above it, so its cells line up with the columns.
  pw.Widget _totalBar(
    _Kit k, {
    required int labelFlex,
    required String label,
    required List<(int flex, String text, bool gold)> cells,
    int fillerFlex = 0,
  }) {
    pw.Widget cell(int flex, String text, {required bool gold, required bool last}) => pw.Expanded(
          flex: flex,
          child: pw.Container(
            height: 30,
            alignment: pw.Alignment.center,
            decoration: pw.BoxDecoration(
              gradient: last
                  ? const pw.LinearGradient(begin: pw.Alignment.topCenter, end: pw.Alignment.bottomCenter, colors: [PdfColor.fromInt(0xFFFFF0BE), PdfColor.fromInt(0xFFF1CE63)])
                  : null,
              color: last ? null : ReportPalette.navy,
              border: const pw.Border(left: pw.BorderSide(color: ReportPalette.gold, width: 0.6)),
            ),
            child: pw.Text(
              text,
              textDirection: pw.TextDirection.ltr,
              style: pw.TextStyle(font: k.bold, fontSize: 12, color: last ? ReportPalette.navy : (gold ? ReportPalette.goldLight : PdfColors.white)),
            ),
          ),
        );

    return pw.Container(
      decoration: const pw.BoxDecoration(border: pw.Border(left: pw.BorderSide(color: ReportPalette.gold, width: 1.6), right: pw.BorderSide(color: ReportPalette.gold, width: 1.6), bottom: pw.BorderSide(color: ReportPalette.gold, width: 1.6))),
      child: pw.Row(
        children: [
          pw.Expanded(
            flex: labelFlex,
            child: pw.Container(
              height: 30,
              color: ReportPalette.navy,
              alignment: pw.Alignment.center,
              child: pw.Row(
                mainAxisSize: pw.MainAxisSize.min,
                children: [k.icon('chart', 14), pw.SizedBox(width: 6), pw.Text(shapeArabicForPdf(label), style: pw.TextStyle(font: k.bold, fontSize: 12.5, color: PdfColors.white))],
              ),
            ),
          ),
          for (var i = 0; i < cells.length; i++) cell(cells[i].$1, cells[i].$2, gold: cells[i].$3, last: i == cells.length - 1 && fillerFlex == 0),
          if (fillerFlex > 0) pw.Expanded(flex: fillerFlex, child: pw.Container(height: 30, color: ReportPalette.navy)),
        ],
      ),
    );
  }

  // ───── notes, stamp, signature ─────

  pw.Widget _labelPill(_Kit k, String text) => pw.Row(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          pw.Container(width: 26, height: 1.2, color: ReportPalette.gold),
          pw.SizedBox(width: 4),
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 26, vertical: 5),
            decoration: pw.BoxDecoration(color: ReportPalette.navy, borderRadius: pw.BorderRadius.circular(14), border: pw.Border.all(color: ReportPalette.gold, width: 1.2)),
            child: pw.Text(shapeArabicForPdf(text), style: pw.TextStyle(font: k.bold, fontSize: 12.5, color: PdfColors.white)),
          ),
          pw.SizedBox(width: 4),
          pw.Container(width: 26, height: 1.2, color: ReportPalette.gold),
        ],
      );

  pw.Widget _signatureAndStamp(_Kit k, {required String signatureLabel, required String stampLabel}) {
    if (k.signature == null && k.stamp == null) return pw.SizedBox();
    pw.Widget column(String label, pw.MemoryImage? image, double height) => pw.Expanded(
          child: pw.Column(
            mainAxisSize: pw.MainAxisSize.min,
            children: [
              _labelPill(k, label),
              pw.SizedBox(height: 8),
              if (image != null) pw.SizedBox(height: height, child: pw.Image(image, fit: pw.BoxFit.contain)) else pw.SizedBox(height: height),
            ],
          ),
        );
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        column(stampLabel, k.stamp, 96), // right
        pw.Column(
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            pw.Container(width: 1.2, height: 36, color: ReportPalette.gold),
            pw.SizedBox(height: 3),
            pw.Transform.rotate(angle: math.pi / 4, child: pw.Container(width: 8, height: 8, color: ReportPalette.gold)),
            pw.SizedBox(height: 3),
            pw.Container(width: 1.2, height: 36, color: ReportPalette.gold),
          ],
        ),
        column(signatureLabel, k.signature, 80), // left
      ],
    );
  }

  pw.Widget _notesBox(_Kit k) => pw.Stack(
        alignment: pw.Alignment.topCenter,
        children: [
          pw.Container(
            width: double.infinity,
            margin: const pw.EdgeInsets.only(top: 14),
            padding: const pw.EdgeInsets.fromLTRB(16, 22, 16, 10),
            decoration: pw.BoxDecoration(
              color: ReportPalette.stripFill,
              borderRadius: pw.BorderRadius.circular(14),
              border: pw.Border.all(color: ReportPalette.gold, width: 1.4),
            ),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                for (final line in k.texts.notes)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 3),
                    child: pw.Row(
                      mainAxisSize: pw.MainAxisSize.min,
                      children: [
                        k.icon('check', 12),
                        pw.SizedBox(width: 6),
                        pw.Text(shapeArabicForPdf(line), style: pw.TextStyle(font: k.regular, fontSize: 10.5, color: ReportPalette.navy)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 26, vertical: 5),
            decoration: pw.BoxDecoration(color: ReportPalette.navy, borderRadius: pw.BorderRadius.circular(14), border: pw.Border.all(color: ReportPalette.gold, width: 1.2)),
            child: pw.Row(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(shapeArabicForPdf(k.texts.notesTitle), style: pw.TextStyle(font: k.bold, fontSize: 12.5, color: PdfColors.white)),
                pw.SizedBox(width: 6),
                k.icon('info', 14),
              ],
            ),
          ),
        ],
      );

  /// End of every report: stamp + signature on one line, the notes box on its own line below them,
  /// centred on the page. One non-spanning block, so it never splits across two pages.
  pw.Widget _closingBlock(_Kit k, {required String signatureLabel, required String stampLabel}) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 18),
        child: pw.Column(
          children: [
            _signatureAndStamp(k, signatureLabel: signatureLabel, stampLabel: stampLabel),
            pw.SizedBox(height: 14),
            pw.Center(child: pw.SizedBox(width: 430, child: _notesBox(k))),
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
          margin: const pw.EdgeInsets.symmetric(horizontal: 26),
          textDirection: pw.TextDirection.rtl,
          theme: pw.ThemeData.withFont(base: kit.regular, bold: kit.bold),
          buildBackground: (context) => pw.FullPage(
            ignoreMargins: true,
            child: pw.Stack(
              children: [
                pw.Positioned.fill(child: pw.Container(color: ReportPalette.pageBg)),
                pw.Positioned(top: 0, left: 0, right: 0, child: pw.Image(kit.headerImage, height: _headerImageHeight, width: _pageWidth, fit: pw.BoxFit.fill)),
                pw.Positioned(bottom: 0, left: 0, right: 0, child: pw.Image(kit.footerImage, height: _footerImageHeight, width: _pageWidth, fit: pw.BoxFit.fill)),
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
        _summaryCards(k, debit: _money(totalDebit), credit: _money(totalCredit), balance: _money(net), unit: ''),
        pw.SizedBox(height: 12),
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
                _headerCell(k, accountNameHeader, icon: 'person'),
                _headerCell(k, balanceHeader, icon: 'coins'),
                _headerCell(k, directionHeader, icon: 'doc'),
                _headerCell(k, dateHeader, icon: 'calendar'),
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
    final withAttachments = rows.any((r) => r.transaction.attachmentPath != null || r.transaction.voiceRecording != null);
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
    const dateW = 20, detailsW = 30, attachW = 40, debitW = 20, creditW = 20, balanceW = 24;
    final leadingFlex = dateW + detailsW + (withAttachments ? attachW : 0);

    _addReportPages(
      doc: doc,
      kit: k,
      reportTitle: reportTitle,
      signatureLabel: signatureLabel,
      stampLabel: stampLabel,
      body: [
        _clientPill(k, accountName: accountName, currencyName: currencyName),
        _summaryCards(k, debit: _money(totalDebit), credit: _money(totalCredit), balance: _money(finalBalance), unit: currencyName ?? ''),
        pw.SizedBox(height: 12),
        pw.Table(
          border: _tableBorder,
          columnWidths: {
            0: const pw.FlexColumnWidth(20),
            1: const pw.FlexColumnWidth(30),
            if (withAttachments) 2: const pw.FlexColumnWidth(40),
            (withAttachments ? 3 : 2): const pw.FlexColumnWidth(20),
            (withAttachments ? 4 : 3): const pw.FlexColumnWidth(20),
            (withAttachments ? 5 : 4): const pw.FlexColumnWidth(24),
          },
          children: [
            pw.TableRow(
              repeat: true,
              decoration: const pw.BoxDecoration(color: ReportPalette.navy),
              children: [
                _headerCell(k, dateHeader, icon: 'calendar'),
                _headerCell(k, detailsHeader, icon: 'doc'),
                if (withAttachments) _headerCell(k, attachmentsHeader, icon: 'clip'),
                _headerCell(k, debitHeader, icon: 'up_red'),
                _headerCell(k, creditHeader, icon: 'down_green'),
                _headerCell(k, balanceHeader, icon: 'coins'),
              ],
            ),
            for (var i = 0; i < rows.length; i++)
              pw.TableRow(
                decoration: _zebra(i),
                children: [
                  _bodyCell(k, _formatDate(rows[i].transaction.date)),
                  _bodyCell(k, shapeArabicForPdf(rows[i].transaction.details ?? '—')),
                  if (withAttachments)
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
                  k.icon('doc', 13),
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
                children: [for (final h in table.headers) _headerCell(k, h)],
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
    if (image == null && voiceText == null) return _bodyCell(k, '—');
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
          if (voiceText != null) pw.Text(voiceText, style: pw.TextStyle(font: k.regular, fontSize: 9), textAlign: pw.TextAlign.center),
        ],
      ),
    );
  }
}

/// Everything a report page needs, loaded once per report (fonts, logo, decorations, icons…).
class _Kit {
  const _Kit({
    required this.regular,
    required this.bold,
    required this.logo,
    required this.headerImage,
    required this.footerImage,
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
  final pw.MemoryImage headerImage;
  final pw.MemoryImage footerImage;
  final Map<String, pw.MemoryImage> icons;
  final PersonalData personal;
  final String appName;
  final PdfReportTexts texts;
  final pw.MemoryImage? signature;
  final pw.MemoryImage? stamp;

  pw.Widget icon(String name, double size) => pw.Image(icons[name]!, width: size, height: size);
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

  static const ar = PdfReportTexts(
    notesTitle: 'ملاحظات مهمة',
    notes: ['هذا التقرير يوضح جميع الحركات المالية حتى تاريخ إصدار التقرير.', 'في حال وجود أي استفسار يرجى التواصل معنا.'],
    issueDate: 'تاريخ الإصدار:',
    page: 'صفحة',
    client: 'العميل:',
    type: 'النوع:',
    totalDebit: 'إجمالي عليه',
    totalCredit: 'إجمالي له',
    finalBalance: 'الرصيد النهائي',
    slogan: 'مع ديوني ... إدارة أسهل لحساباتك',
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
