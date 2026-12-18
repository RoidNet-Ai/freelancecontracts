import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

/// Latin digits everywhere, including inside an Arabic PDF.
String latinDigits(String text) {
  const arabicIndic = '\u0660\u0661\u0662\u0663\u0664\u0665\u0666\u0667\u0668\u0669';
  const eastern = '\u06f0\u06f1\u06f2\u06f3\u06f4\u06f5\u06f6\u06f7\u06f8\u06f9';
  final out = StringBuffer();
  for (final ch in text.split('')) {
    final a = arabicIndic.indexOf(ch);
    final e = eastern.indexOf(ch);
    if (a >= 0) {
      out.write('$a');
    } else if (e >= 0) {
      out.write('$e');
    } else {
      out.write(ch);
    }
  }
  return out.toString();
}

/// Splits a contract body into (heading, paragraphs) blocks. A short
/// numbered or all-caps line is a heading; everything else is a paragraph.
List<({bool heading, String text})> pdfBlocks(String body) {
  final blocks = <({bool heading, String text})>[];
  for (final raw in body.split(RegExp(r'\n\s*\n'))) {
    final text = raw.trim();
    if (text.isEmpty) continue;
    final lines = text.split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
    if (lines.length >= 2 && RegExp(r'^\d+\.\s+\S').hasMatch(lines.first) && lines.first.length < 70) {
      blocks.add((heading: true, text: lines.first));
      blocks.add((heading: false, text: lines.skip(1).join(' ')));
    } else if (lines.length == 1 &&
        text.length < 70 &&
        (text == text.toUpperCase() && RegExp(r'[A-Z]').hasMatch(text) ||
            RegExp(r'^\d+\.\s').hasMatch(text))) {
      blocks.add((heading: true, text: text));
    } else {
      blocks.add((heading: false, text: lines.join('\n')));
    }
  }
  return blocks;
}

/// Builds a clean, formatted PDF: title, sections, then two signature
/// lines. Arabic renders right-to-left with the bundled Almarai font.
Future<Uint8List> contractPdfBytes({
  required String title,
  required String body,
  required bool isAr,
  required String signFreelancer,
  required String signClient,
}) async {
  final regular = pw.Font.ttf(await rootBundle.load('assets/fonts/Almarai-Regular.ttf'));
  final bold = pw.Font.ttf(await rootBundle.load('assets/fonts/Almarai-Bold.ttf'));
  final doc = pw.Document(title: latinDigits(title));
  final dir = isAr ? pw.TextDirection.rtl : pw.TextDirection.ltr;
  final align = isAr ? pw.TextAlign.right : pw.TextAlign.left;
  pw.TextStyle style(double size, {bool isBold = false}) => pw.TextStyle(
        font: isBold ? bold : regular,
        fontBold: bold,
        fontSize: size,
        lineSpacing: 5,
      );
  final blocks = pdfBlocks(latinDigits(body));
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(48, 52, 48, 52),
      textDirection: dir,
      build: (context) => [
        pw.Text(latinDigits(title),
            textAlign: pw.TextAlign.center, style: style(19, isBold: true)),
        pw.SizedBox(height: 8),
        pw.Divider(thickness: 1.2, color: PdfColor.fromInt(0xFFC87941)),
        pw.SizedBox(height: 14),
        for (final block in blocks) ...[
          pw.Text(
            block.text,
            textAlign: align,
            style: style(block.heading ? 13 : 11.5, isBold: block.heading),
          ),
          pw.SizedBox(height: block.heading ? 6 : 11),
        ],
        pw.SizedBox(height: 26),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(height: 1, color: PdfColors.grey700),
                  pw.SizedBox(height: 6),
                  pw.Text(latinDigits(signFreelancer), style: style(10.5)),
                ],
              ),
            ),
            pw.SizedBox(width: 36),
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(height: 1, color: PdfColors.grey700),
                  pw.SizedBox(height: 6),
                  pw.Text(latinDigits(signClient), style: style(10.5)),
                ],
              ),
            ),
          ],
        ),
      ],
      footer: (context) => pw.Text(
        '${context.pageNumber} / ${context.pagesCount}',
        textAlign: pw.TextAlign.center,
        style: style(9),
      ),
    ),
  );
  return doc.save();
}

String pdfFileName(String title) {
  final safe = title.replaceAll(RegExp(r'[^\w\u0600-\u06FF -]'), '').trim();
  return '${safe.isEmpty ? 'contract' : safe}.pdf';
}

/// Shares the PDF through the system share sheet.
Future<void> shareContractPdf({
  required String title,
  required String body,
  required bool isAr,
  required String signFreelancer,
  required String signClient,
}) async {
  final bytes = await contractPdfBytes(
    title: title,
    body: body,
    isAr: isAr,
    signFreelancer: signFreelancer,
    signClient: signClient,
  );
  await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(bytes, name: pdfFileName(title), mimeType: 'application/pdf'),
      ],
      subject: title,
    ),
  );
}

/// Saves the PDF into the app documents folder and returns the file name.
Future<String> saveContractPdf({
  required String title,
  required String body,
  required bool isAr,
  required String signFreelancer,
  required String signClient,
}) async {
  final bytes = await contractPdfBytes(
    title: title,
    body: body,
    isAr: isAr,
    signFreelancer: signFreelancer,
    signClient: signClient,
  );
  final dir = await getApplicationDocumentsDirectory();
  final name = pdfFileName(title);
  final file = File('${dir.path}/$name');
  await file.writeAsBytes(bytes, flush: true);
  return name;
}
