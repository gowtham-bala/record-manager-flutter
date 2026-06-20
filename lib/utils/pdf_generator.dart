import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/record_model.dart';

class PdfGenerator {
  static Future<void> generateAndShare(List<Record> records) async {
    // Create PDF document
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'Record Manager Report',
              style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              'Generated on: ${DateTime.now().toString().split('.')[0]}',
              style: const pw.TextStyle(fontSize: 12),
            ),
            pw.Text(
              'Total Records: ${records.length}',
              style: const pw.TextStyle(fontSize: 12),
            ),
            pw.Divider(),
            pw.SizedBox(height: 8),
          ],
        ),
        build: (context) => [
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400),
            columnWidths: {
              0: const pw.FlexColumnWidth(2),
              1: const pw.FlexColumnWidth(3),
              2: const pw.FlexColumnWidth(2),
              3: const pw.FlexColumnWidth(2),
              4: const pw.FlexColumnWidth(1),
            },
            children: [
              // Table Header
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.blue700),
                children: [
                  _headerCell('Name'),
                  _headerCell('Email'),
                  _headerCell('Phone'),
                  _headerCell('Department'),
                  _headerCell('Status'),
                ],
              ),
              // Table Rows
              ...records.asMap().entries.map((entry) {
                final index = entry.key;
                final record = entry.value;
                final isEven = index % 2 == 0;
                return pw.TableRow(
                  decoration: pw.BoxDecoration(
                    color: isEven ? PdfColors.grey100 : PdfColors.white,
                  ),
                  children: [
                    _dataCell(record.name),
                    _dataCell(record.email),
                    _dataCell(record.phone),
                    _dataCell(record.department),
                    _dataCell(record.isActive ? 'Active' : 'Inactive'),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    );

    // Share / Download / Print the PDF
    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'records_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
  }

  // Helper: Header cell style
  static pw.Widget _headerCell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          color: PdfColors.white,
          fontWeight: pw.FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // Helper: Data cell style
  static pw.Widget _dataCell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(text, style: const pw.TextStyle(fontSize: 11)),
    );
  }
}
