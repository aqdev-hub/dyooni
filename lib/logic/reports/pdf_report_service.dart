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
        return pw.MemoryImage(await File(personalData.logoPath!).readAsBytes());
      }
    } catch (_) {
      // Falls through to the bundled default below — a broken/missing custom logo file must
      // never stop the whole report from generating.
    }
    final data = await rootBundle.load('assets/icons/app_logo.png');
    return pw.MemoryImage(data.buffer.asUint8List());
  }

  /// Shared by the signature AND stamp: try the person's own custom file first, and only if
  /// that's absent (or unreadable) fall back to Dyooni's own bundled default image at
  /// [defaultAssetPath]. If EVEN the bundled default can't be loaded (asset not actually present
  /// yet on disk), returns `null` — the report simply omits that element rather than crashing
  /// generation, the same "never break the whole report over one bad file" principle already
  /// used by [_loadLogo]/[_loadAttachments].
  Future<pw.MemoryImage?> _loadCustomOrDefaultImage(String? customPath, String defaultAssetPath) async {
    try {
      if (customPath != null) {
        return pw.MemoryImage(await File(customPath).readAsBytes());
      }
    } catch (_) {
      // Falls through to the bundled default below.
    }
    try {
      final data = await rootBundle.load(defaultAssetPath);
      return pw.MemoryImage(data.buffer.asUint8List());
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
  // Every report type (statement, totals, the tabular reports) goes through [_addReportPages], so
  // the look is defined exactly once: navy/gold decorated header with the identity block, a
  // title banner, an info strip, optional summary cards, the table(s), an "important notes" box
  // with signature + stamp, and a navy footer with page x/y and the issue date.

  static const double _pageWidth = 595.28; // A4 in points
  static const double _headerImageHeight = _pageWidth * 220 / 794;
  static const double _footerImageHeight = _pageWidth * 180 / 794;
  static const double _headerReserve = 122; // body starts below the wave
  static const double _footerReserve = 98; // body ends above the footer text

  Future<(pw.MemoryImage, pw.MemoryImage)> _loadDecorations() async {
    final header = await rootBundle.load('assets/reports/header_decoration.jpg');
    final footer = await rootBundle.load('assets/reports/footer_decoration.jpg');
    return (pw.MemoryImage(header.buffer.asUint8List()), pw.MemoryImage(footer.buffer.asUint8List()));
  }

  pw.Widget _identityHeader({
    required PersonalData personalData,
    required pw.MemoryImage logo,
    required pw.Font regularFont,
    required pw.Font boldFont,
  }) {
    pw.Widget ltrLine(String value) => pw.Text(
          value,
          textDirection: pw.TextDirection.ltr,
          style: pw.TextStyle(font: regularFont, fontSize: 8.5, color: PdfColors.white),
        );

    return pw.Container(
      height: _headerReserve,
      padding: const pw.EdgeInsets.only(top: 12),
      // The page is RTL: the first child lands on the RIGHT (logo), then the Arabic block, and the
      // English block ends up on the LEFT.
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: 54,
            height: 54,
            decoration: pw.BoxDecoration(
              shape: pw.BoxShape.circle,
              color: PdfColors.white,
              border: pw.Border.all(color: ReportPalette.gold, width: 1.6),
            ),
            child: pw.ClipOval(child: pw.Image(logo, fit: pw.BoxFit.cover)),
          ),
          pw.SizedBox(width: 10),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(shapeArabicForPdf(personalData.nameAr), style: pw.TextStyle(font: boldFont, fontSize: 13, color: PdfColors.white)),
                pw.SizedBox(height: 2),
                pw.Text(shapeArabicForPdf(personalData.addressAr), style: pw.TextStyle(font: regularFont, fontSize: 8.5, color: ReportPalette.goldLight)),
                // One compact line: a third line used to run into the gold wave of the decoration.
                if (personalData.phone.isNotEmpty || personalData.email.isNotEmpty)
                  ltrLine([personalData.phone, personalData.email].where((v) => v.isNotEmpty).join('  •  ')),
              ],
            ),
          ),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                pw.Text(personalData.nameEn, textDirection: pw.TextDirection.ltr, style: pw.TextStyle(font: boldFont, fontSize: 13, color: PdfColors.white)),
                pw.SizedBox(height: 2),
                pw.Text(
                  personalData.addressEn,
                  textDirection: pw.TextDirection.ltr,
                  style: pw.TextStyle(font: regularFont, fontSize: 8.5, color: ReportPalette.goldLight),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _pageFooter(pw.Context context, PdfReportTexts texts, String appName, pw.Font regularFont, pw.Font boldFont) {
    final now = DateTime.now();
    final style = pw.TextStyle(font: regularFont, fontSize: 8.5, color: PdfColors.white);
    return pw.Container(
      height: _footerReserve,
      alignment: pw.Alignment.bottomCenter,
      padding: const pw.EdgeInsets.only(bottom: 24),
      child: pw.Column(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          pw.Text(shapeArabicForPdf(texts.slogan), style: pw.TextStyle(font: boldFont, fontSize: 9, color: ReportPalette.goldLight)),
          pw.SizedBox(height: 5),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(shapeArabicForPdf(appName), style: style),
              pw.Text('${context.pageNumber} / ${context.pagesCount}', textDirection: pw.TextDirection.ltr, style: style),
              pw.Row(
                mainAxisSize: pw.MainAxisSize.min,
                children: [
                  pw.Text(shapeArabicForPdf(texts.issueDate), style: style),
                  pw.SizedBox(width: 4),
                  pw.Text(_formatDate(now), textDirection: pw.TextDirection.ltr, style: style),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  pw.Widget _titleBanner(String title, pw.Font boldFont) => pw.Container(
        width: double.infinity,
        padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: pw.BoxDecoration(
          color: ReportPalette.navy,
          borderRadius: pw.BorderRadius.circular(8),
          border: pw.Border.all(color: ReportPalette.gold, width: 1.4),
        ),
        child: pw.Center(
          child: pw.Text(shapeArabicForPdf(title), textAlign: pw.TextAlign.center, style: pw.TextStyle(font: boldFont, fontSize: 14, wordSpacing: 3, color: PdfColors.white)),
        ),
      );

  /// Light gold strip of "label: value" pairs (account name, currency, issue date…).
  pw.Widget _infoStrip(List<(String, String)> items, pw.Font regularFont, pw.Font boldFont) => pw.Container(
        width: double.infinity,
        margin: const pw.EdgeInsets.only(top: 10),
        padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: pw.BoxDecoration(
          color: ReportPalette.stripFill,
          borderRadius: pw.BorderRadius.circular(6),
          border: pw.Border.all(color: ReportPalette.gold, width: 0.8),
        ),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            for (final item in items)
              pw.Row(
                mainAxisSize: pw.MainAxisSize.min,
                children: [
                  pw.Text(shapeArabicForPdf(item.$1), style: pw.TextStyle(font: boldFont, fontSize: 10, color: ReportPalette.navy)),
                  pw.SizedBox(width: 5),
                  pw.Text(shapeArabicForPdf(item.$2), style: pw.TextStyle(font: regularFont, fontSize: 10)),
                ],
              ),
          ],
        ),
      );

  pw.Widget _summaryCards({
    required (String, String) balance,
    required (String, String) credit,
    required (String, String) debit,
    required pw.Font boldFont,
  }) {
    pw.Widget card((String, String) item, {bool filled = false}) => pw.Expanded(
          child: pw.Container(
            margin: const pw.EdgeInsets.symmetric(horizontal: 4),
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: pw.BoxDecoration(
              color: filled ? ReportPalette.navy : PdfColors.white,
              borderRadius: pw.BorderRadius.circular(8),
              border: pw.Border.all(color: ReportPalette.gold, width: 1.2),
            ),
            child: pw.Column(
              children: [
                pw.Text(
                  shapeArabicForPdf(item.$1),
                  style: pw.TextStyle(font: boldFont, fontSize: 9.5, color: filled ? ReportPalette.goldLight : ReportPalette.navy),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  item.$2,
                  textDirection: pw.TextDirection.ltr,
                  style: pw.TextStyle(font: boldFont, fontSize: 15, color: filled ? PdfColors.white : ReportPalette.navy),
                ),
              ],
            ),
          ),
        );
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 12),
      child: pw.Row(children: [card(balance, filled: true), card(credit), card(debit)]),
    );
  }

  /// "ملاحظات مهمة" box (right) + stamp and signature (left), at the end of the report.
  pw.Widget _closingBlock({
    required PdfReportTexts texts,
    required pw.Font regularFont,
    required pw.Font boldFont,
    required pw.Widget? signatureStampSection,
  }) {
    final notes = pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        color: ReportPalette.stripFill,
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(color: ReportPalette.gold, width: 0.8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Text(shapeArabicForPdf(texts.notesTitle), style: pw.TextStyle(font: boldFont, fontSize: 11, color: ReportPalette.navy)),
          pw.SizedBox(height: 4),
          for (final line in texts.notes)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2),
              child: pw.Text('• ${shapeArabicForPdf(line)}', textAlign: pw.TextAlign.center, style: pw.TextStyle(font: regularFont, fontSize: 9)),
            ),
        ],
      ),
    );
    // Stamp + signature on their own line, the notes box on a separate line below them,
    // centred on the page. One non-spanning block: it never splits across two pages.
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 16),
      child: pw.Column(
        children: [
          if (signatureStampSection != null) pw.Padding(padding: const pw.EdgeInsets.symmetric(horizontal: 60), child: signatureStampSection),
          pw.SizedBox(height: 14),
          pw.Center(child: pw.SizedBox(width: 400, child: notes)),
        ],
      ),
    );
  }

  /// Adds the pages of one report: [body] is the report-specific part (table(s), cards, strip).
  void _addReportPages({
    required pw.Document doc,
    required PersonalData personalData,
    required PdfReportTexts texts,
    required String appName,
    required String reportTitle,
    required pw.MemoryImage logo,
    required pw.Font regularFont,
    required pw.Font boldFont,
    required pw.MemoryImage headerImage,
    required pw.MemoryImage footerImage,
    required List<pw.Widget> body,
    required pw.Widget? signatureStampSection,
  }) {
    doc.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.symmetric(horizontal: 28),
          textDirection: pw.TextDirection.rtl,
          theme: pw.ThemeData.withFont(base: regularFont, bold: boldFont),
          // Full-bleed decorations behind everything (they ignore the page margins).
          buildBackground: (context) => pw.FullPage(
            ignoreMargins: true,
            child: pw.Stack(
              children: [
                pw.Positioned(top: 0, left: 0, right: 0, child: pw.Image(headerImage, height: _headerImageHeight, width: _pageWidth, fit: pw.BoxFit.fill)),
                pw.Positioned(bottom: 0, left: 0, right: 0, child: pw.Image(footerImage, height: _footerImageHeight, width: _pageWidth, fit: pw.BoxFit.fill)),
              ],
            ),
          ),
        ),
        header: (context) => _identityHeader(personalData: personalData, logo: logo, regularFont: regularFont, boldFont: boldFont),
        footer: (context) => _pageFooter(context, texts, appName, regularFont, boldFont),
        build: (context) => [
          _titleBanner(reportTitle, boldFont),
          ...body,
          _closingBlock(texts: texts, regularFont: regularFont, boldFont: boldFont, signatureStampSection: signatureStampSection),
        ],
      ),
    );
  }

  /// Stamp and signature, printed directly on the paper (no frames) — side by side.
  pw.Widget? _buildSignatureStampSection({
    required pw.MemoryImage? signatureImage,
    required pw.MemoryImage? stampImage,
    required String signatureLabel,
    required String stampLabel,
    required pw.Font boldFont,
  }) {
    if (signatureImage == null && stampImage == null) return null;

    pw.Widget box(String label, pw.MemoryImage? image, double width, double height) {
      if (image == null) return pw.SizedBox(width: width);
      return pw.Column(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          pw.Text(shapeArabicForPdf(label), style: pw.TextStyle(font: boldFont, fontSize: 10, color: ReportPalette.navy)),
          pw.SizedBox(height: 6),
          pw.SizedBox(width: width, height: height, child: pw.Center(child: pw.Image(image, fit: pw.BoxFit.contain))),
        ],
      );
    }

    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        box(stampLabel, stampImage, 90, 90),
        box(signatureLabel, signatureImage, 120, 70),
      ],
    );
  }

  Future<(pw.MemoryImage?, pw.MemoryImage?)> _loadSignatureAndStamp(PersonalData personalData) async {
    final signature = personalData.signatureEnabled
        ? await _loadCustomOrDefaultImage(personalData.signaturePath, 'assets/icons/default_signature.png')
        : null;
    final stamp = personalData.stampEnabled
        ? await _loadCustomOrDefaultImage(personalData.stampPath, 'assets/icons/default_stamp.png')
        : null;
    return (signature, stamp);
  }

  // ───────────────────────── Report types ─────────────────────────

  /// "إجمالي المبالغ" — one row per account (name, direction, balance, last activity date), plus
  /// summary cards and a highlighted totals row.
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
    final texts = PdfReportTexts.forLanguage(languageCode);
    final (regularFont, boldFont) = await _loadFonts();
    final logo = await _loadLogo(personalData);
    final (headerImage, footerImage) = await _loadDecorations();
    final (signatureImage, stampImage) = await _loadSignatureAndStamp(personalData);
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
      personalData: personalData,
      texts: texts,
      appName: appName,
      reportTitle: reportTitle,
      logo: logo,
      regularFont: regularFont,
      boldFont: boldFont,
      headerImage: headerImage,
      footerImage: footerImage,
      signatureStampSection: _buildSignatureStampSection(
        signatureImage: signatureImage,
        stampImage: stampImage,
        signatureLabel: signatureLabel,
        stampLabel: stampLabel,
        boldFont: boldFont,
      ),
      body: [
        _infoStrip([(texts.issueDate, _formatDate(DateTime.now())), (texts.accountsCount, '${rows.length}')], regularFont, boldFont),
        _summaryCards(
          balance: (totalRowLabel, _money(net)),
          credit: (creditLabel, _money(totalCredit)),
          debit: (debitLabel, _money(totalDebit)),
          boldFont: boldFont,
        ),
        pw.SizedBox(height: 12),
        pw.Table(
          border: _tableBorder,
          columnWidths: const {
            0: pw.FlexColumnWidth(3),
            1: pw.FlexColumnWidth(2),
            2: pw.FlexColumnWidth(2),
            3: pw.FlexColumnWidth(2),
          },
          children: [
            pw.TableRow(
              repeat: true,
              decoration: const pw.BoxDecoration(color: ReportPalette.navy),
              children: [
                _headerCell(shapeArabicForPdf(accountNameHeader), boldFont),
                _headerCell(shapeArabicForPdf(balanceHeader), boldFont),
                _headerCell(shapeArabicForPdf(directionHeader), boldFont),
                _headerCell(shapeArabicForPdf(dateHeader), boldFont),
              ],
            ),
            for (var i = 0; i < rows.length; i++)
              pw.TableRow(
                decoration: i.isOdd ? const pw.BoxDecoration(color: ReportPalette.zebraFill) : null,
                children: [
                  _bodyCell(shapeArabicForPdf(rows[i].account.name), regularFont),
                  _bodyCell(_money(rows[i].balance), regularFont),
                  _bodyCell(shapeArabicForPdf(rows[i].balance >= 0 ? creditLabel : debitLabel), regularFont),
                  _bodyCell(_formatDate(rows[i].lastActivityDate), regularFont),
                ],
              ),
            pw.TableRow(
              decoration: const pw.BoxDecoration(color: ReportPalette.totalFill),
              children: [
                _headerCellPlain(shapeArabicForPdf(totalRowLabel), boldFont, ReportPalette.navy),
                _bodyCellBold(_money(net), boldFont),
                pw.SizedBox(),
                pw.SizedBox(),
              ],
            ),
          ],
        ),
      ],
    );
    return doc.save();
  }

  /// "تقرير كشف الحساب" — the full ledger for ONE account: date, details, debit, credit, running
  /// balance, with summary cards on top and a highlighted final-balance row. Rows with a photo
  /// show it in the attachments column (see [_loadAttachments]).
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
    final texts = PdfReportTexts.forLanguage(languageCode);
    final (regularFont, boldFont) = await _loadFonts();
    final logo = await _loadLogo(personalData);
    final (headerImage, footerImage) = await _loadDecorations();
    final withAttachments = rows.any((r) => r.transaction.attachmentPath != null || r.transaction.voiceRecording != null);
    final attachmentImages = await _loadAttachments(rows);
    final (signatureImage, stampImage) = await _loadSignatureAndStamp(personalData);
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

    _addReportPages(
      doc: doc,
      personalData: personalData,
      texts: texts,
      appName: appName,
      reportTitle: reportTitle,
      logo: logo,
      regularFont: regularFont,
      boldFont: boldFont,
      headerImage: headerImage,
      footerImage: footerImage,
      signatureStampSection: _buildSignatureStampSection(
        signatureImage: signatureImage,
        stampImage: stampImage,
        signatureLabel: signatureLabel,
        stampLabel: stampLabel,
        boldFont: boldFont,
      ),
      body: [
        _infoStrip([
          if (accountName != null && accountName.isNotEmpty) (texts.accountName, accountName),
          if (currencyName != null && currencyName.isNotEmpty) (texts.currency, currencyName),
          (texts.issueDate, _formatDate(DateTime.now())),
        ], regularFont, boldFont),
        _summaryCards(
          balance: (totalRowLabel, _money(finalBalance)),
          credit: (creditHeader, _money(totalCredit)),
          debit: (debitHeader, _money(totalDebit)),
          boldFont: boldFont,
        ),
        pw.SizedBox(height: 12),
        pw.Table(
          border: _tableBorder,
          columnWidths: {
            0: const pw.FlexColumnWidth(2),
            1: const pw.FlexColumnWidth(2),
            2: const pw.FlexColumnWidth(2),
            if (withAttachments) 3: const pw.FlexColumnWidth(5),
            (withAttachments ? 4 : 3): const pw.FlexColumnWidth(3),
            (withAttachments ? 5 : 4): const pw.FlexColumnWidth(2),
          },
          children: [
            pw.TableRow(
              repeat: true,
              decoration: const pw.BoxDecoration(color: ReportPalette.navy),
              children: [
                _headerCell(shapeArabicForPdf(balanceHeader), boldFont),
                _headerCell(shapeArabicForPdf(creditHeader), boldFont),
                _headerCell(shapeArabicForPdf(debitHeader), boldFont),
                if (withAttachments) _headerCell(shapeArabicForPdf(attachmentsHeader), boldFont),
                _headerCell(shapeArabicForPdf(detailsHeader), boldFont),
                _headerCell(shapeArabicForPdf(dateHeader), boldFont),
              ],
            ),
            for (var i = 0; i < rows.length; i++)
              pw.TableRow(
                decoration: i.isOdd ? const pw.BoxDecoration(color: ReportPalette.zebraFill) : null,
                children: [
                  _bodyCell(_money(rows[i].runningBalance), regularFont),
                  _bodyCell(rows[i].transaction.direction == AccountDirection.credit ? _money(rows[i].transaction.amount) : '0', regularFont),
                  _bodyCell(rows[i].transaction.direction == AccountDirection.debit ? _money(rows[i].transaction.amount) : '0', regularFont),
                  if (withAttachments)
                    _attachmentsCell(
                      image: attachmentImages[rows[i].transaction.id],
                      voiceText: rows[i].transaction.voiceRecording != null ? shapeArabicForPdf(voiceLabel) : null,
                      font: regularFont,
                    ),
                  _bodyCell(shapeArabicForPdf(rows[i].transaction.details ?? '—'), regularFont),
                  _bodyCell(_formatDate(rows[i].transaction.date), regularFont),
                ],
              ),
            pw.TableRow(
              decoration: const pw.BoxDecoration(color: ReportPalette.totalFill),
              children: [
                _bodyCellBold(_money(finalBalance), boldFont),
                _bodyCellBold(_money(totalCredit), boldFont),
                _bodyCellBold(_money(totalDebit), boldFont),
                if (withAttachments) pw.SizedBox(),
                _headerCellPlain(shapeArabicForPdf(totalRowLabel), boldFont, ReportPalette.navy),
                pw.SizedBox(),
              ],
            ),
          ],
        ),
      ],
    );
    return doc.save();
  }

  /// Any [TabularReport] (the newer reports and the data export): same letterhead and closing
  /// block, one styled table per section with its heading.
  Future<Uint8List> buildTabular({
    required PersonalData personalData,
    required String appName,
    required TabularReport report,
    required String signatureLabel,
    required String stampLabel,
    String languageCode = 'ar',
  }) async {
    final texts = PdfReportTexts.forLanguage(languageCode);
    final (regularFont, boldFont) = await _loadFonts();
    final logo = await _loadLogo(personalData);
    final (headerImage, footerImage) = await _loadDecorations();
    final (signatureImage, stampImage) = await _loadSignatureAndStamp(personalData);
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
              margin: const pw.EdgeInsets.only(top: 14, bottom: 5),
              padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: pw.BoxDecoration(color: ReportPalette.headingFill, borderRadius: pw.BorderRadius.circular(5)),
              child: pw.Text(shapeArabicForPdf(table.heading!), style: pw.TextStyle(font: boldFont, fontSize: 12, color: ReportPalette.navy)),
            ),
          pw.Table(
            border: _tableBorder,
            columnWidths: {for (var c = 0; c < columns; c++) c: pw.FlexColumnWidth(weights[c])},
            children: [
              pw.TableRow(
                repeat: true,
                decoration: const pw.BoxDecoration(color: ReportPalette.navy),
                children: [for (final h in table.headers) _headerCell(shapeArabicForPdf(h), boldFont)],
              ),
              for (var i = 0; i < table.lines.length; i++)
                pw.TableRow(
                  decoration: switch (table.lines[i].style) {
                    ReportLineStyle.total => const pw.BoxDecoration(color: ReportPalette.totalFill),
                    ReportLineStyle.subtle => const pw.BoxDecoration(color: ReportPalette.subtleFill),
                    ReportLineStyle.normal => i.isOdd ? const pw.BoxDecoration(color: ReportPalette.zebraFill) : null,
                  },
                  children: [
                    for (var c = 0; c < columns; c++)
                      table.lines[i].style == ReportLineStyle.total
                          ? _bodyCellBold(shapeArabicForPdf(c < table.lines[i].cells.length ? table.lines[i].cells[c] : ''), boldFont)
                          : _bodyCell(shapeArabicForPdf(c < table.lines[i].cells.length ? table.lines[i].cells[c] : ''), regularFont),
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
      personalData: personalData,
      texts: texts,
      appName: appName,
      reportTitle: report.title,
      logo: logo,
      regularFont: regularFont,
      boldFont: boldFont,
      headerImage: headerImage,
      footerImage: footerImage,
      signatureStampSection: _buildSignatureStampSection(
        signatureImage: signatureImage,
        stampImage: stampImage,
        signatureLabel: signatureLabel,
        stampLabel: stampLabel,
        boldFont: boldFont,
      ),
      body: [
        _infoStrip([(texts.issueDate, _formatDate(DateTime.now()))], regularFont, boldFont),
        for (final table in report.tables) ...tableWidget(table),
      ],
    );
    return doc.save();
  }

  static const _tableBorder = pw.TableBorder(
    top: pw.BorderSide(color: ReportPalette.gold, width: 1),
    bottom: pw.BorderSide(color: ReportPalette.gold, width: 1),
    horizontalInside: pw.BorderSide(color: ReportPalette.border, width: 0.4),
    verticalInside: pw.BorderSide(color: ReportPalette.border, width: 0.4),
    left: pw.BorderSide(color: ReportPalette.border, width: 0.4),
    right: pw.BorderSide(color: ReportPalette.border, width: 0.4),
  );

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

  pw.Widget _headerCell(String text, pw.Font font) => pw.Padding(
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.white)),
      );

  pw.Widget _headerCellPlain(String text, pw.Font font, PdfColor color) => pw.Padding(
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 10, color: color)),
      );

  pw.Widget _bodyCell(String text, pw.Font font) => pw.Padding(
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 9)),
      );

  /// The "المرفقات" cell: the photo (whole, never cropped) and a "voice recording" note when the
  /// entry has one (audio itself can't live in a PDF). Empty entries show a dash.
  pw.Widget _attachmentsCell({required pw.MemoryImage? image, required String? voiceText, required pw.Font font}) {
    if (image == null && voiceText == null) return _bodyCell('—', font);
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
          if (voiceText != null) pw.Text(voiceText, style: pw.TextStyle(font: font, fontSize: 9), textAlign: pw.TextAlign.center),
        ],
      ),
    );
  }

  pw.Widget _bodyCellBold(String text, pw.Font font) => pw.Padding(
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: 10, fontWeight: pw.FontWeight.bold)),
      );
}

/// The fixed texts of the report design (notes box, strip labels, slogan) in the two app
/// languages. Kept here so the PDF layer needs no Flutter l10n dependency.
class PdfReportTexts {
  const PdfReportTexts({
    required this.notesTitle,
    required this.notes,
    required this.issueDate,
    required this.accountName,
    required this.currency,
    required this.accountsCount,
    required this.slogan,
  });

  final String notesTitle;
  final List<String> notes;
  final String issueDate;
  final String accountName;
  final String currency;
  final String accountsCount;
  final String slogan;

  static const ar = PdfReportTexts(
    notesTitle: 'ملاحظات مهمة',
    notes: ['هذا التقرير مبني على القيود المسجلة حتى تاريخ إصداره.', 'يرجى مراجعة البيانات والتأكد من صحتها.'],
    issueDate: 'تاريخ الإصدار:',
    accountName: 'اسم الحساب:',
    currency: 'العملة:',
    accountsCount: 'عدد الحسابات:',
    slogan: 'ديوني — حساباتك وديونك بوضوح',
  );

  static const en = PdfReportTexts(
    notesTitle: 'Important notes',
    notes: ['This report is based on the entries recorded up to its issue date.', 'Please review the data and make sure it is correct.'],
    issueDate: 'Issue date:',
    accountName: 'Account:',
    currency: 'Currency:',
    accountsCount: 'Accounts:',
    slogan: 'Dyooni — your accounts and debts, made clear',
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
