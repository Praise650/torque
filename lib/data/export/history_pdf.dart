import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/history_export.dart';
import '../../domain/units.dart';
import '../../ui/format.dart';

/// The service history as a printable document. Uses the bundled Figtree,
/// which covers Latin scripts.
Future<Uint8List> historyPdf(
  List<VehicleHistory> histories,
  Units units, {
  required DateTime today,
  AssetBundle? assets,
}) async {
  final bundle = assets ?? rootBundle;
  final regular = pw.Font.ttf(await bundle.load('assets/fonts/Figtree-Regular.ttf'));
  final bold = pw.Font.ttf(await bundle.load('assets/fonts/Figtree-Bold.ttf'));
  final doc = pw.Document(title: 'Service history', theme: pw.ThemeData.withFont(base: regular, bold: bold));
  final strong = pw.TextStyle(font: bold);
  const small = pw.TextStyle(fontSize: 10, color: PdfColors.grey700);

  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    maxPages: 500,
    footer: (c) => pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Text('Page ${c.pageNumber} of ${c.pagesCount}', style: small),
    ),
    build: (_) => [
      pw.Text('Service history', style: pw.TextStyle(font: bold, fontSize: 22)),
      pw.Text('Exported ${formatDate(today)}. Recorded by the owner in Torque.', style: small),
      for (final h in histories) ...[
        pw.SizedBox(height: 18),
        pw.Text(h.vehicle.displayName, style: pw.TextStyle(font: bold, fontSize: 15)),
        pw.Text('VIN ${h.vehicle.vin}', style: small),
        pw.Divider(color: PdfColors.grey400),
        for (final v in h.visits) ...[
          pw.SizedBox(height: 6),
          pw.Text('${formatDate(v.entry.date)}  ·  ${units.formatDistance(v.entry.mileage)}', style: strong),
          // Paragraphs can continue onto the next page; other widgets can't.
          pw.Paragraph(text: v.services.join(', '), margin: pw.EdgeInsets.zero),
          pw.Text(
            [v.entry.shop ?? 'DIY', if (v.entry.costCents != null) formatMoney(v.entry.costCents!)].join('  ·  '),
            style: small,
          ),
          if (v.entry.notes != null) pw.Paragraph(text: v.entry.notes!, style: small, margin: pw.EdgeInsets.zero),
        ],
      ],
    ],
  ));
  return doc.save();
}
