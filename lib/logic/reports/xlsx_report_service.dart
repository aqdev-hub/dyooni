import 'dart:typed_data';

//import 'package:excel/excel.dart';

import 'package:excel_plus/excel_plus.dart';
//import 'package:excel_plus/excel_plus.dart';

import '../../data/models/account.dart';
import 'pdf_report_service.dart' show ReportRow, StatementRow;
import 'tabular_report.dart';

/// Real, styled `.xlsx` output — a colored/centered table with a report title above it. This
/// replaces `csv_report_service.dart` (deleted this batch — see the delivery notes for why),
/// since plain CSV has NO concept of cell color, centering, or a merged title row at all; there
/// was no way to satisfy that request without switching to a real Excel-writing package.
///
/// ONE IMPORTANT CAVEAT, stated plainly per this project's standing practice for
/// unverifiable dependencies (see pubspec.yaml's notes on `arabic_reshaper`/`file_picker` for the
/// same pattern): the `excel` package has no network-reachable pub.dev listing from this sandbox,
/// so its exact currently-resolving API could not be compiled/verified here before delivery.
/// This file is written against the typed `CellValue`/`ExcelColor` API used by the package's 4.x
/// line, including the `Border`/`BorderStyle` cell-border API added this batch — same risk class
/// as the fill/alignment calls already here, just extended a bit further. **Please run
/// `flutter pub get` immediately and tell me right away if it fails to resolve, or if
/// `flutter analyze` reports type errors in this file** — I'll pin a different version or adjust
/// the API calls the moment I know which one actually installed.
///
/// The sheet is right-to-left (first column on the right, like the PDF). Amounts are real numbers
/// with a thousands format; dates and "له/عليه" balances stay text.
class XlsxReportService {
  static const _titleFill = '#021534'; // brand navy — matches AppColors.backgroundTop
  static const _titleFont = '#F0C24B'; // vivid brand gold (AppColors.gold, brighter for contrast on navy)
  static const _headerFill = '#0B2A6B'; // royal navy, lighter than the title bar so the two read as layers
  static const _headerFont = '#FFFFFF';
  static const _creditFill = '#BDE8C9'; // stronger than AppColors.creditCell so rows read at a glance
  static const _debitFill = '#F7C1B8';
  static const _totalsFill = '#FFE08A'; // gold total rows (same as ReportPalette.totalFill in the PDF)
  static const _headingFill = '#F0C24B'; // gold band above each table
  static const _zebraFill = '#EAF0FF';
  static const _bodyFont = '#0B1B3F';
  static const _gridlineColor = '#8FA3D1'; // soft blue-grey grid

  /// One shared thin-gray border, reused on every side of every styled cell below — this is what
  /// makes the sheet read as an actual bordered TABLE rather than just colored blocks of text,
  /// which is what was missing before this batch.
  Border get _gridBorder => Border(borderStyle: BorderStyle.Thin, borderColorHex: ExcelColor.fromHexString(_gridlineColor));

  /// "إجمالي المبالغ" — one row per account, same column order as the old CSV export (name,
  /// category, balance, direction, entry count). Column widths are sized to each column's actual
  /// content (the account name needs the most room; category/direction are short fixed labels)
  /// instead of one flat width for every column.
  Uint8List build({
    required String reportTitle,
    required String accountNameHeader,
    required String categoryHeader,
    required String balanceHeader,
    required String directionHeader,
    required String entriesHeader,
    required String creditLabel,
    required String debitLabel,
    required String clientLabel,
    required String supplierLabel,
    required List<ReportRow> rows,
    // id → the person's own category name (from إدارة التصنيفات). Falls back to the two built-ins.
    Map<String, String> categoryNames = const {},
  }) {
    final workbook = Excel.createExcel();
    final sheet = _openSheet(workbook, 'Report');

    const columnCount = 5;
    _writeTitleRow(sheet, reportTitle, columnCount);
    _writeHeaderRow(sheet, 1, [accountNameHeader, categoryHeader, balanceHeader, directionHeader, entriesHeader]);

    var rowIndex = 2;
    for (final row in rows) {
      final isCredit = row.balance >= 0;
      _writeDataRow(
        sheet,
        rowIndex,
        [
          row.account.name,
          categoryNames[row.account.category.id] ?? (row.account.category.id == 'client' ? clientLabel : supplierLabel),
          row.balance.abs().toStringAsFixed(0),
          isCredit ? creditLabel : debitLabel,
          row.transactionCount.toString(),
        ],
        fillHex: isCredit ? _creditFill : _debitFill,
      );
      rowIndex++;
    }

    _writeColumnWidths(sheet, [28, 14, 16, 14, 12]);
    return _encode(workbook);
  }

  /// "تقرير كشف الحساب" — the full ledger for ONE account: date, details, debit, credit, running
  /// balance, then a totals row and a final-balance row — same column layout and semantics as the
  /// old CSV export. The details column gets the most width since it holds free-text notes.
  Uint8List buildAccountStatement({
    required String reportTitle,
    required String dateHeader,
    required String detailsHeader,
    required String debitHeader,
    required String creditHeader,
    required String balanceHeader,
    required String totalRowLabel,
    required List<StatementRow> rows,
    String attachmentsHeader = 'المرفقات',
    String photoLabel = 'صورة',
    String voiceLabel = 'تسجيل صوتي',
  }) {
    final workbook = Excel.createExcel();
    final sheet = _openSheet(workbook, 'Statement');

    // Excel can't hold the audio, and an embedded photo can't be read at cell size, so the
    // "المرفقات" column says WHAT is attached ("صورة" / "تسجيل صوتي"). It exists only when some
    // row has an attachment.
    final withAttachments = rows.any((r) => r.transaction.attachmentPath != null || r.transaction.voiceRecording != null);
    final columnCount = withAttachments ? 6 : 5;
    _writeTitleRow(sheet, reportTitle, columnCount);
    _writeHeaderRow(sheet, 1, [
      dateHeader,
      detailsHeader,
      if (withAttachments) attachmentsHeader,
      debitHeader,
      creditHeader,
      balanceHeader,
    ]);

    var totalCredit = 0.0;
    var totalDebit = 0.0;
    var rowIndex = 2;
    for (final row in rows) {
      final isCredit = row.transaction.direction == AccountDirection.credit;
      if (isCredit) {
        totalCredit += row.transaction.amount;
      } else {
        totalDebit += row.transaction.amount;
      }
      final date =
          '${row.transaction.date.year}-${row.transaction.date.month.toString().padLeft(2, '0')}-${row.transaction.date.day.toString().padLeft(2, '0')}';
      final attachments = [
        if (row.transaction.attachmentPath != null) photoLabel,
        if (row.transaction.voiceRecording != null) voiceLabel,
      ].join(' + ');
      _writeDataRow(
        sheet,
        rowIndex,
        [
          date,
          row.transaction.details ?? '—',
          if (withAttachments) attachments.isEmpty ? '—' : attachments,
          isCredit ? '0' : row.transaction.amount.toStringAsFixed(0),
          isCredit ? row.transaction.amount.toStringAsFixed(0) : '0',
          row.runningBalance.abs().toStringAsFixed(0),
        ],
        fillHex: isCredit ? _creditFill : _debitFill,
      );
      rowIndex++;
    }

    final finalBalance = rows.isEmpty ? 0.0 : rows.last.runningBalance;
    _writeTotalsRow(sheet, rowIndex, ['', '', if (withAttachments) '', totalDebit.toStringAsFixed(0), totalCredit.toStringAsFixed(0), '']);
    rowIndex++;
    _writeTotalsRow(sheet, rowIndex, ['', totalRowLabel, if (withAttachments) '', '', '', finalBalance.abs().toStringAsFixed(0)]);

    _writeColumnWidths(sheet, [14, 28, if (withAttachments) 18, 14, 14, 14]);
    return _encode(workbook);
  }

  /// Any [TabularReport]: one sheet, a merged title row, then for every table an optional merged
  /// heading row, the header row and the lines (total lines highlighted, carry-over lines grey).
  /// A blank row separates tables. [sheetName] must be a valid Excel sheet name (≤31 chars).
  Uint8List buildTabular({required TabularReport report, String sheetName = 'Report'}) {
    final workbook = Excel.createExcel();
    final sheet = _openSheet(workbook, sheetName);

    final columnCount = report.tables.fold<int>(1, (m, t) => t.headers.length > m ? t.headers.length : m);
    _writeTitleRow(sheet, report.title, columnCount);
    final widths = List<double>.filled(columnCount, 12);

    var rowIndex = 1;
    for (final table in report.tables) {
      if (table.heading != null) {
        sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex),
          CellIndex.indexByColumnRow(columnIndex: columnCount - 1, rowIndex: rowIndex),
        );
        final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex));
        cell.value = TextCellValue(table.heading!);
        cell.cellStyle = CellStyle(
          backgroundColorHex: ExcelColor.fromHexString(_headingFill),
          fontColorHex: ExcelColor.fromHexString(_titleFill),
          bold: true,
          fontSize: 12,
          horizontalAlign: HorizontalAlign.Center,
          verticalAlign: VerticalAlign.Center,
          topBorder: _gridBorder,
          bottomBorder: _gridBorder,
          leftBorder: _gridBorder,
          rightBorder: _gridBorder,
        );
        sheet.setRowHeight(rowIndex, 24);
        rowIndex++;
      }
      _writeHeaderRow(sheet, rowIndex, table.headers);
      rowIndex++;
      for (var c = 0; c < table.headers.length; c++) {
        final w = table.headers[c].length + 4.0;
        if (w > widths[c]) widths[c] = w;
      }
      var zebra = 0;
      for (final line in table.lines) {
        switch (line.style) {
          case ReportLineStyle.total:
            _writeTotalsRow(sheet, rowIndex, line.cells);
          case ReportLineStyle.subtle:
            _writeDataRow(sheet, rowIndex, line.cells, fillHex: '#D5DDF2');
          case ReportLineStyle.normal:
            _writeDataRow(sheet, rowIndex, line.cells, fillHex: zebra.isEven ? '#FFFFFF' : _zebraFill);
            zebra++;
        }
        for (var c = 0; c < line.cells.length && c < columnCount; c++) {
          final w = line.cells[c].length + 3.0;
          if (w > widths[c]) widths[c] = w > 48 ? 48 : w;
        }
        rowIndex++;
      }
      rowIndex++; // blank separator row
    }
    _writeColumnWidths(sheet, widths);
    return _encode(workbook);
  }

  /// The workbook's one sheet. The default "Sheet1" is RENAMED (deleting it left an empty extra
  /// sheet in the files), and the sheet is right-to-left like the Arabic content.
  Sheet _openSheet(Excel workbook, String name) {
    workbook.rename('Sheet1', name);
    final sheet = workbook[name];
    sheet.isRTL = true;
    return sheet;
  }

  /// "1,080" / "5000" / "12.5" → a real number (so Excel can sum and sort it); anything else
  /// (dates, "1,080 عليه", names, phone numbers with a leading zero) stays text.
  static num? _parseNumber(String text) {
    final t = text.trim();
    if (!RegExp(r'^\d{1,3}(,\d{3})+(\.\d+)?$|^\d+(\.\d+)?$').hasMatch(t)) return null;
    if (t.length > 1 && t.startsWith('0') && !t.startsWith('0.')) return null;
    final cleaned = t.replaceAll(',', '');
    return cleaned.contains('.') ? double.tryParse(cleaned) : int.tryParse(cleaned);
  }

  /// Writes [text] as a number cell when it is one; returns the matching number format.
  NumFormat _setCellValue(Data cell, String text) {
    final n = _parseNumber(text);
    if (n == null) {
      cell.value = TextCellValue(text);
      return NumFormat.standard_0;
    }
    if (n is int) {
      cell.value = IntCellValue(n);
      return NumFormat.standard_3; // #,##0
    }
    cell.value = DoubleCellValue(n.toDouble());
    return NumFormat.standard_4; // #,##0.00
  }

  Uint8List _encode(Excel workbook) {
    final encoded = workbook.encode();
    if (encoded == null) {
      throw StateError('Failed to encode the Excel workbook');
    }
    return Uint8List.fromList(encoded);
  }

  void _writeColumnWidths(Sheet sheet, List<double> widths) {
    for (var i = 0; i < widths.length; i++) {
      sheet.setColumnWidth(i, widths[i]);
    }
  }

  void _writeTitleRow(Sheet sheet, String title, int columnCount) {
    sheet.merge(
      CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
      CellIndex.indexByColumnRow(columnIndex: columnCount - 1, rowIndex: 0),
    );
    final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0));
    cell.value = TextCellValue(title);
    cell.cellStyle = CellStyle(
      backgroundColorHex: ExcelColor.fromHexString(_titleFill),
      fontColorHex: ExcelColor.fromHexString(_titleFont),
      bold: true,
      fontSize: 13,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
      topBorder: _gridBorder,
      bottomBorder: _gridBorder,
      leftBorder: _gridBorder,
      rightBorder: _gridBorder,
    );
    sheet.setRowHeight(0, 32);
  }

  void _writeHeaderRow(Sheet sheet, int rowIndex, List<String> headers) {
    sheet.setRowHeight(rowIndex, 24);
    for (var col = 0; col < headers.length; col++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex));
      cell.value = TextCellValue(headers[col]);
      cell.cellStyle = CellStyle(
        backgroundColorHex: ExcelColor.fromHexString(_headerFill),
        fontColorHex: ExcelColor.fromHexString(_headerFont),
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
        topBorder: _gridBorder,
        bottomBorder: _gridBorder,
        leftBorder: _gridBorder,
        rightBorder: _gridBorder,
      );
    }
  }

  void _writeDataRow(Sheet sheet, int rowIndex, List<String> values, {required String fillHex}) {
    sheet.setRowHeight(rowIndex, 21);
    for (var col = 0; col < values.length; col++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex));
      final format = _setCellValue(cell, values[col]);
      cell.cellStyle = CellStyle(
        backgroundColorHex: ExcelColor.fromHexString(fillHex),
        fontColorHex: ExcelColor.fromHexString(_bodyFont),
        numberFormat: format,
        textWrapping: TextWrapping.WrapText,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
        topBorder: _gridBorder,
        bottomBorder: _gridBorder,
        leftBorder: _gridBorder,
        rightBorder: _gridBorder,
      );
    }
  }

  void _writeTotalsRow(Sheet sheet, int rowIndex, List<String> values) {
    sheet.setRowHeight(rowIndex, 23);
    for (var col = 0; col < values.length; col++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex));
      final format = _setCellValue(cell, values[col]);
      cell.cellStyle = CellStyle(
        backgroundColorHex: ExcelColor.fromHexString(_totalsFill),
        fontColorHex: ExcelColor.fromHexString(_titleFill),
        numberFormat: format,
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
        topBorder: _gridBorder,
        bottomBorder: _gridBorder,
        leftBorder: _gridBorder,
        rightBorder: _gridBorder,
      );
    }
  }
}
