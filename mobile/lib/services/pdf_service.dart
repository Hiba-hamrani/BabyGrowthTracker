// import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../services/database_helper.dart';
import '../services/l10n.dart';
import 'package:flutter/widgets.dart' show BuildContext;

class AppPdfColors {
  static const pink500 = PdfColor.fromInt(0xFFE91E63);
  static const pink100 = PdfColor.fromInt(0xFFF8BBD0);
  static const pink400 = PdfColor.fromInt(0xFFEC407A);
  static const pink = PdfColor.fromInt(0xFFE91E63);
  
  static const blue400 = PdfColor.fromInt(0xFF42A5F5);
  static const orange400 = PdfColor.fromInt(0xFFFFA726);
  static const indigo400 = PdfColor.fromInt(0xFF5C6BC0);
  static const green400 = PdfColor.fromInt(0xFF66BB6A);
  
  static const grey700 = PdfColor.fromInt(0xFF616161);
  static const grey500 = PdfColor.fromInt(0xFF9E9E9E);
  static const grey300 = PdfColor.fromInt(0xFFE0E0E0);
  static const grey200 = PdfColor.fromInt(0xFFEEEEEE);
  static const grey100 = PdfColor.fromInt(0xFFF5F5F5);
  static const white = PdfColors.white;
  static const black = PdfColors.black;
}

class PdfService {
  Future<void> generateAndPreviewHealthRecord({
    required BuildContext context,
    required Baby baby,
    required List<GrowthRecord> growthRecords,
    required List<Vaccination> vaccinations,
    required List<Feeding> feedings,
    required List<SleepRecord> sleepRecords,
    required List<DiaperChange> diaperChanges,
  }) async {
    // Load a font that supports accents (Unicode)
    final font = await PdfGoogleFonts.openSansRegular();
    final fontBold = await PdfGoogleFonts.openSansBold();

    // Load Logo
    final logoBytes = await rootBundle.load('assets/icon/app_logo.png');
    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());

    final pdf = pw.Document(
      theme: pw.ThemeData.withFont(
        base: font,
        bold: fontBold,
      ),
    );
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    final simpleDateFormat = DateFormat('dd/MM/yyyy');

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (contextPw) => [
          _buildHeader(context, baby, simpleDateFormat, logoImage),
          pw.SizedBox(height: 20),
          
          _buildSectionTitle(L10n.t(context, 'growth_curve')),
          _buildGrowthTable(context, growthRecords, simpleDateFormat),
          pw.SizedBox(height: 20),
          
          _buildSectionTitle(L10n.t(context, 'vaccinations')),
          _buildVaccineTable(context, vaccinations, simpleDateFormat),
          pw.SizedBox(height: 20),
          
          _buildSectionTitle('Suivi Quotidien: Alimentation'),
          _buildFeedingTable(context, feedings, dateFormat),
          pw.SizedBox(height: 20),
          
          _buildSectionTitle('Suivi Quotidien: Sommeil'),
          _buildSleepTable(context, sleepRecords, dateFormat),
          pw.SizedBox(height: 20),
          
          _buildSectionTitle('Suivi Quotidien: Couches'),
          _buildDiaperTable(context, diaperChanges, dateFormat),
          
          pw.SizedBox(height: 30),
          _buildFooter(context),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'Carnet_Sante_${baby.name}.pdf',
    );
  }

  pw.Widget _buildHeader(BuildContext context, Baby baby, DateFormat dateFormat, pw.ImageProvider logo) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: AppPdfColors.pink500, width: 2)),
      ),
      padding: const pw.EdgeInsets.only(bottom: 10),
      margin: const pw.EdgeInsets.only(bottom: 20),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.end,
        children: [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Container(
                 width: 60,
                 height: 60,
                 child: pw.Image(logo),
              ),
              pw.SizedBox(width: 15),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'BabyGrowth Tracker',
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: AppPdfColors.pink500,
                    ),
                  ),
                  pw.Text(
                    L10n.t(context, 'health_record').toUpperCase(),
                    style: pw.TextStyle(
                      fontSize: 14,
                      color: AppPdfColors.grey700,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(
                baby.name,
                style: pw.TextStyle(
                  fontSize: 22,
                  fontWeight: pw.FontWeight.bold,
                  color: AppPdfColors.black,
                ),
              ),
              pw.Text(
                '${L10n.t(context, 'born_on')}: ${dateFormat.format(baby.birthDate)}',
                style: const pw.TextStyle(fontSize: 12, color: AppPdfColors.grey700),
              ),
              pw.Text(
                baby.gender == 'M' ? L10n.t(context, 'boy') : L10n.t(context, 'girl'),
                style: const pw.TextStyle(fontSize: 12, color: AppPdfColors.grey700),
              ),
            ],
          ),
        ],
      ),
    );
  }

  pw.Widget _buildSectionTitle(String title) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: const pw.BoxDecoration(
        color: AppPdfColors.pink100,
        // borderRadius: pw.BorderRadius.all(pw.Radius.circular(4)), // conflict with non-uniform border
        border: pw.Border(left: pw.BorderSide(color: AppPdfColors.pink500, width: 4)),
      ),
      child: pw.Text(
        title.toUpperCase(),
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: AppPdfColors.pink500,
        ),
      ),
    );
  }

  pw.Widget _buildGrowthTable(BuildContext context, List<GrowthRecord> records, DateFormat format) {
    if (records.isEmpty) return _buildNoData(context);
    final displayRecords = records.take(10).toList();

    return pw.TableHelper.fromTextArray(
      headers: [
        L10n.t(context, 'date'),
        L10n.t(context, 'weight_kg'),
        L10n.t(context, 'height_cm'),
        L10n.t(context, 'perimeter_cm')
      ],
      data: displayRecords.map((r) => [
        format.format(r.dateRecorded),
        r.weightKg?.toStringAsFixed(2) ?? '-',
        r.heightCm?.toStringAsFixed(1) ?? '-',
        r.headCircumferenceCm?.toStringAsFixed(1) ?? '-',
      ]).toList(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: AppPdfColors.white, fontSize: 10),
      headerDecoration: const pw.BoxDecoration(color: AppPdfColors.pink400),
      cellStyle: const pw.TextStyle(fontSize: 10),
      cellAlignment: pw.Alignment.center,
      rowDecoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: AppPdfColors.grey300))),
    );
  }

  pw.Widget _buildVaccineTable(BuildContext context, List<Vaccination> vaccines, DateFormat format) {
    if (vaccines.isEmpty) return _buildNoData(context);

    return pw.TableHelper.fromTextArray(
      headers: [L10n.t(context, 'vaccine_id'), L10n.t(context, 'admin_date'), L10n.t(context, 'notes')],
      data: vaccines.map((v) => [
        'Vaccin #${v.vaccineId}', 
        format.format(v.dateAdministered),
        v.notes ?? '-',
      ]).toList(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: AppPdfColors.white, fontSize: 10),
      headerDecoration: const pw.BoxDecoration(color: AppPdfColors.blue400),
      cellStyle: const pw.TextStyle(fontSize: 10),
      cellAlignment: pw.Alignment.centerLeft,
      rowDecoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: AppPdfColors.grey300))),
    );
  }

  pw.Widget _buildFeedingTable(BuildContext context, List<Feeding> items, DateFormat format) {
    if (items.isEmpty) return _buildNoData(context);
    final displayItems = items.take(10).toList();

    return pw.TableHelper.fromTextArray(
      headers: ['Heure', 'Type', 'Détail', 'Durée/Qté'],
      data: displayItems.map((f) => [
        format.format(f.startTime),
        f.type == 'breast' ? 'Allaitement' : (f.type == 'bottle' ? 'Biberon' : 'Solide'),
        f.type == 'breast' ? (f.side == 'left' ? 'Gauche' : 'Droit') : (f.notes ?? '-'),
        f.type == 'breast' 
           ? (f.endTime != null ? '${f.endTime!.difference(f.startTime).inMinutes} min' : '-')
           : (f.quantity != null ? '${f.quantity} ml' : '-'),
      ]).toList(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: AppPdfColors.white, fontSize: 10),
      headerDecoration: const pw.BoxDecoration(color: AppPdfColors.orange400),
      cellStyle: const pw.TextStyle(fontSize: 10),
    );
  }

  pw.Widget _buildSleepTable(BuildContext context, List<SleepRecord> items, DateFormat format) {
    if (items.isEmpty) return _buildNoData(context);
    final displayItems = items.take(10).toList();

    return pw.TableHelper.fromTextArray(
      headers: ['Début', 'Fin', 'Durée', 'Notes'],
      data: displayItems.map((s) {
        final duration = s.endTime != null 
            ? '${s.endTime!.difference(s.startTime).inMinutes} min' 
            : 'En cours';
        return [
          format.format(s.startTime),
          s.endTime != null ? format.format(s.endTime!) : '-',
          duration,
          s.notes ?? '-',
        ];
      }).toList(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: AppPdfColors.white, fontSize: 10),
      headerDecoration: const pw.BoxDecoration(color: AppPdfColors.indigo400),
      cellStyle: const pw.TextStyle(fontSize: 10),
    );
  }

  pw.Widget _buildDiaperTable(BuildContext context, List<DiaperChange> items, DateFormat format) {
    if (items.isEmpty) return _buildNoData(context);
    final displayItems = items.take(10).toList();

    return pw.TableHelper.fromTextArray(
      headers: ['Heure', 'Type', 'Texture/Couleur', 'Notes'],
      data: displayItems.map((d) => [
        format.format(d.time),
        d.type == 'urine' ? 'Pipi' : (d.type == 'stool' ? 'Selle' : 'Mixte'),
        [d.texture, d.color].where((e) => e != null).join(' / '),
        d.notes ?? '-',
      ]).toList(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: AppPdfColors.white, fontSize: 10),
      headerDecoration: const pw.BoxDecoration(color: AppPdfColors.green400),
      cellStyle: const pw.TextStyle(fontSize: 10),
    );
  }

  pw.Widget _buildNoData(BuildContext context) {
    return pw.Text(
      L10n.t(context, 'no_measure_yet'),
      style: const pw.TextStyle(color: AppPdfColors.grey500, fontSize: 10), // removed italic
    );
  }

  pw.Widget _buildFooter(BuildContext context) {
    return pw.Column(
      children: [
        pw.Divider(),
        pw.SizedBox(height: 10),
        pw.Text(
          'Document généré le ${DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now())} via BabyGrowth Tracker',
          style: const pw.TextStyle(color: AppPdfColors.grey500, fontSize: 8),
        ),
      ],
    );
  }
}
