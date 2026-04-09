import 'dart:io';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';

Future<File> generateInvoicePdf(Map<String, dynamic> data) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text("INVOICE", style: pw.TextStyle(fontSize: 24)),
          pw.SizedBox(height: 20),

          pw.Text("Ref: ${data['ref']}"),
          pw.Text("Date: ${data['date']}"),

          pw.Divider(),

          pw.Text("Total: ${data['amount']}"),

          pw.SizedBox(height: 20),
          pw.Text("Status: ${data['statusLabel']}"),
        ],
      ),
    ),
  );

  final dir = await getApplicationDocumentsDirectory();
  final file = File("${dir.path}/invoice.pdf");

  await file.writeAsBytes(await pdf.save());

  return file;
}