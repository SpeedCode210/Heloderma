import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:printing/printing.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;

import 'dart:convert';

String parseBirthdate(String? birthDate) {
  if (birthDate == null || birthDate.isEmpty) {
    return 'N/A';
  }
  try {
    final date = DateTime.parse(birthDate);
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  } catch (e) {
    return 'Invalid date';
  }
}

String parseYear(String? dateTime) {
  if (dateTime == null || dateTime.isEmpty) {
    return 'N/A';
  }
  try {
    final date = DateTime.parse(dateTime);
    return '${date.year}';
  } catch (e) {
    return 'Invalid date';
  }
}

Widget _entry(String title, String value) {
  return Row(
    children: [
      Text(
        title,
        style: TextStyle(
          color: PdfColor.fromInt(HelodermaColors.darkPink.toARGB32()),
        ),
      ),
      Expanded(child: SizedBox(height: 24)),
      Text(
        value,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: PdfColor.fromInt(HelodermaColors.darkBlue.toARGB32()),
        ),
      ),
    ],
  );
}

Widget _buildProfileSection(Map<String, dynamic> profile) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(
        color: PdfColor.fromInt(HelodermaColors.bgBlue.toARGB32()),
        width: 1,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (profile['name'] != null) _entry('Name', '${profile['name']}'),
          if (profile['birth_date'] != null)
            _entry('Birth Date', parseBirthdate(profile['birth_date'])),
          if (profile['sex'] != null) _entry('Gender', '${profile['sex']}'),
          if (profile['weight_kg'] != null)
            _entry('Weight', '${profile['weight_kg']} kg'),
          if (profile['height_cm'] != null)
            _entry('Height', '${profile['height_cm']} cm'),
          if (profile['allergies'] != null)
            _entry('Allergies', '${profile['allergies']}'),
          if (profile['emergency_contact'] != null)
            _entry('Emergency Contact', '${profile['emergency_contact']}'),
        ],
      ),
    ),
  );
}

List<Widget> _buildCondition(Map<String, dynamic> condition, String? iconSvg) {
  return [
    SizedBox(height: 12),
    Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: PdfColor.fromInt(HelodermaColors.bgPink.toARGB32()),
          ),
          child: iconSvg == null
              ? SizedBox(width: 24, height: 24)
              : SvgImage(svg: iconSvg, width: 20, height: 20),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                condition['title']!,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Text(
                'Followed since ${parseYear(condition['followed_since'])}',
                style: TextStyle(
                  color: PdfColor.fromInt(HelodermaColors.darkPink.toARGB32()),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
    if (condition['description'] != null &&
        condition['description'].toString().isNotEmpty)
      Text('${condition['description']}'),

    SizedBox(height: 12),

    Text("Visits", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    if (condition['visits'] != null && condition['visits'].isNotEmpty) ...[
      for (final visit in condition['visits'])
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '- ${visit['title'] ?? 'Untitled'} ${visit["specialty"] != null ? (" - " + visit["specialty"] + " ") : ""} (${parseBirthdate(visit['visited_at'])})',
              textAlign: TextAlign.start,
            ),
            if (visit['summary'] != null && visit['summary'] != '')
              Text(
                visit['summary'],
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: PdfColor.fromInt(HelodermaColors.darkPink.toARGB32()),
                ),
              ),
          ],
        ),
    ] else
      Text('No visits.', style: TextStyle(fontStyle: FontStyle.italic)),

    SizedBox(height: 12),

    Text(
      "Documents",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
    ),
    if (condition['documents'] != null &&
        condition['documents'].isNotEmpty) ...[
      for (final document in condition['documents'])
        Text(
          '- ${document['title'] ?? 'Untitled'} (${parseBirthdate(document['document_date'])})',
        ),
    ] else
      Text('No documents.', style: TextStyle(fontStyle: FontStyle.italic)),

    SizedBox(height: 12),
    Divider(
      color: PdfColor.fromInt(HelodermaColors.bgBlue.toARGB32()),
      thickness: 1,
    ),
  ];
}

Widget _buildDoseTable(Map<String, dynamic> treatment) {
  DateTime day(DateTime date) => DateTime(date.year, date.month, date.day);
  int minutes(DateTime date) => date.hour * 60 + date.minute;
  int parseTime(String value) {
    final match = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)?$',
      caseSensitive: false,
    ).firstMatch(value.trim());
    if (match == null) throw FormatException('Invalid dose time', value);
    var hour = int.parse(match[1]!);
    final minute = int.parse(match[2]!);
    final period = match[3]?.toUpperCase();
    if (minute > 59 ||
        hour > (period == null ? 23 : 12) ||
        (period != null && hour == 0)) {
      throw FormatException('Invalid dose time', value);
    }
    if (period != null) hour = hour % 12 + (period == 'PM' ? 12 : 0);
    return hour * 60 + minute;
  }

  String formatTime(int value) =>
      '${(value ~/ 60).toString().padLeft(2, '0')}:${(value % 60).toString().padLeft(2, '0')}';
  final today = day(DateTime.now());
  final start = day(DateTime.parse(treatment['start_date']));
  final endDate = DateTime.tryParse(treatment['end_date'] ?? '');
  final end = endDate != null && day(endDate).isBefore(today)
      ? day(endDate)
      : today;
  final days = [
    for (var i = 6; i >= 0; i--)
      if (!DateTime(end.year, end.month, end.day - i).isBefore(start))
        DateTime(end.year, end.month, end.day - i),
  ];
  final statuses = <DateTime, Map<int, String>>{};
  final times = (jsonDecode(treatment['times_json']) as List)
      .cast<String>()
      .map(parseTime)
      .toSet();
  for (final dose in treatment['doses'] ?? []) {
    final scheduled = DateTime.parse(dose['scheduled_at']).toLocal();
    if (!days.contains(day(scheduled))) continue;
    final doseTime = minutes(scheduled);
    times.add(doseTime);
    (statuses[day(scheduled)] ??= {})[doseTime] = dose['status'];
  }
  if (days.isEmpty || times.isEmpty) return SizedBox();
  return TableHelper.fromTextArray(
    headers: ['Time', for (final date in days) '${date.day}/${date.month}'],
    data: [
      for (final doseTime in (times.toList()..sort()))
        [
          formatTime(doseTime),
          for (final date in days)
            statuses[date]?[doseTime] == null
                ? ''
                : statuses[date]![doseTime] == 'taken'
                ? 'X'
                : '',
        ],
    ],
    cellAlignment: Alignment.center,
    cellDecoration: (column, value, row) => BoxDecoration(
      color: column == 0
          ? null
          : value == 'X'
          ? PdfColor.fromHex('#E8F5E9')
          : PdfColor.fromHex('#FFEBEE'),
    ),
    headerStyle: TextStyle(fontWeight: FontWeight.bold),
    headerDecoration: BoxDecoration(
      color: PdfColor.fromInt(HelodermaColors.bgPink.toARGB32()),
    ),
    cellStyle: TextStyle(fontSize: 10),
  );
}

Widget _buildTreatment(Map<String, dynamic> treatment) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        '${treatment['medication'] ?? 'N/A'} - ${treatment['dose']} mg',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: PdfColor.fromInt(HelodermaColors.darkPink.toARGB32()),
        ),
      ),
      if (treatment['condition_title'] != null &&
          treatment['condition_title'] != '')
        Text(
          'Taken for ${treatment['condition_title']}',
          style: TextStyle(fontStyle: FontStyle.italic),
        ),
      Text(
        'Every${treatment['period_days'] == 1 ? "" : " ${treatment['period_days']}"} day${treatment['period_days'] > 1 ? "s" : ""} at ${(jsonDecode(treatment['times_json']) as List).join(', ')} since ${parseBirthdate(treatment['start_date'])} ${treatment['end_date'] != null ? "until ${parseBirthdate(treatment['end_date'])}" : ''}',
      ),
      SizedBox(height: 12),
      _buildDoseTable(treatment),
      SizedBox(height: 16),
    ],
  );
}

Future<Document> makePdf(
  Map<String, dynamic> profile,
  List<int> folders,
  bool includeTreatments,
  List<Map<String, dynamic>>? conditions,
  List<Map<String, dynamic>>? treatments,
) async {
  final logo = await imageFromAssetBundle('assets/heloderma.png');
  final conditionIcons = <String, String>{};
  for (final condition in conditions ?? <Map<String, dynamic>>[]) {
    final path = condition['icon'] as String?;
    if (folders.contains(condition['id']) &&
        path != null &&
        path.isNotEmpty &&
        !conditionIcons.containsKey(path)) {
      conditionIcons[path] = await rootBundle.loadString(path);
    }
  }
  final pdf = Document(
    theme: ThemeData.withFont(
      base: await PdfGoogleFonts.robotoRegular(),
      bold: await PdfGoogleFonts.robotoBold(),
      italic: await PdfGoogleFonts.robotoItalic(),
      boldItalic: await PdfGoogleFonts.robotoBoldItalic(),
    ),
  );
  pdf.addPage(
    MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: EdgeInsets.fromLTRB(40, 40, 40, 16),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      footer: (Context context) => Padding(
        padding: EdgeInsets.only(top: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Made with Heloderma',
              style: TextStyle(
                fontSize: 12,
                color: PdfColor.fromHex('#666666'),
              ),
            ),
            SizedBox(width: 8),
            Image(logo, width: 32, height: 32, fit: BoxFit.contain),
          ],
        ),
      ),
      build: (Context context) {
        return [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Medical Summary',
                style: TextStyle(
                  fontSize: 24,
                  color: PdfColor.fromInt(HelodermaColors.darkBlue.toARGB32()),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          SizedBox(height: 20),

          _buildProfileSection(profile),
          SizedBox(height: 20),

          if (conditions != null && folders.isNotEmpty)
            Text(
              'Conditions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          if (conditions != null && folders.isNotEmpty)
            for (final condition in conditions)
              if (condition['id'] != null && folders.contains(condition['id']))
                ..._buildCondition(
                  condition,
                  conditionIcons[condition['icon']],
                ),

          if (treatments != null && includeTreatments)
            Text(
              'Treatments',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          SizedBox(height: 16),

          for (final treatment in (includeTreatments ? treatments : []) ?? [])
            _buildTreatment(treatment),
        ];
      },
    ),
  );

  return pdf;
}
