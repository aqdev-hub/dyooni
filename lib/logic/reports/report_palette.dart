import 'package:pdf/pdf.dart';

/// The colours of the PDF reports — the app's navy and gold, with enough contrast to print
/// well. (The Excel writer repeats the same hex values; keep the two in step.)
class ReportPalette {
  const ReportPalette._();

  static const navy = PdfColor.fromInt(0xFF03224A); // table header, total bar, pills (sampled from the reference)
  static const headingFill = PdfColor.fromInt(0xFFF0C24B); // gold band above each table
  static const totalFill = PdfColor.fromInt(0xFFFFE08A); // total rows
  static const subtleFill = PdfColor.fromInt(0xFFD5DDF2); // carry-over lines
  static const zebraFill = PdfColor.fromInt(0xFFF5F7FC); // every second line
  static const gold = PdfColor.fromInt(0xFFD2A233); // frames and rules
  static const goldLight = PdfColor.fromInt(0xFFF2CB5C); // gold text on navy
  static const stripFill = PdfColor.fromInt(0xFFFFF7DE); // info strip / notes box
  static const border = PdfColor.fromInt(0xFF8FA3D1);
  static const pageBg = PdfColor.fromInt(0xFFFDFCFB); // page background
}
