import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;

import 'package:heloderma/features/treatments/data/models/treatment.dart';
import 'package:heloderma/features/treatments/presentation/screens/add_treatment.dart';
import 'package:heloderma/features/treatments/presentation/screens/treatment_detail.dart';
import 'package:heloderma/features/treatments/presentation/widgets/status_circle.dart';

import 'package:heloderma/core/constants/icons.dart';

class TreatmentsPage extends StatefulWidget {
  const TreatmentsPage({super.key});

  @override
  State<TreatmentsPage> createState() => _TreatmentsPageState();
}

class _TreatmentsPageState extends State<TreatmentsPage> {
  final List<Treatment> _treatments = [
    Treatment(
      medication: 'Amlodipine',
      dose: '5',
      periodDays: 1,
      times: ['1:00 PM'],
      condition: 'Hypertension',
      startDate: DateTime(2026, 10, 1),
      history: ['taken', 'taken', 'missed', 'taken', 'taken', 'taken'],
    ),
    Treatment(
      medication: 'Metformin',
      dose: '850',
      periodDays: 1,
      times: ['8:00 AM', '8:00 PM'],
      condition: 'Type 2 diabetes',
      startDate: DateTime(2026, 11, 5),
      history: ['taken', 'taken', 'taken', 'taken', 'taken', 'missed'],
    ),
    Treatment(
      medication: 'Atorvastatin',
      dose: '20',
      periodDays: 1,
      times: ['10:00 PM'],
      condition: 'Type 2 diabetes',
      startDate: DateTime(2026, 11, 5),
      history: ['taken', 'taken', 'missed', 'taken', 'taken', 'taken'],
    ),
  ];

  List<String> get _conditions =>
      _treatments.map((t) => t.condition).toSet().toList();

  String _nextStatus(String status) {
    if (status == 'taken') return 'missed';
    if (status == 'pending') return 'taken';
    return 'pending';
  }

  Future<void> _addTreatment() async {
    final created = await Navigator.of(context).push<Treatment>(
      MaterialPageRoute(builder: (_) => const AddTreatmentScreen()),
    );
    if (created != null) {
      setState(() => _treatments.add(created));
    }
  }

  Future<void> _openDetail(Treatment t) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TreatmentDetailScreen(treatment: t)),
    );
    if (mounted) setState(() {});
  }

  Widget _sectionTitle(String text, Color color) {
    return Text(
      text,
      style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _dosesRow(Treatment t) {
    final today = DateTime.now();
    if (!t.isDueOn(today)) {
      final next = t.nextDueAfter(today);
      return Text(
        next == null
            ? 'Treatment ended'
            : 'No dose today · next: ${Treatment.formatDate(next)}',
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      );
    }
    t.syncDoses();
    return Wrap(
      spacing: 14,
      runSpacing: 8,
      children: [
        for (int i = 0; i < t.times.length; i++)
          Column(
            children: [
              statusCircle(
                '${i + 1}',
                t.doseStatus[i],
                onTap: () {
                  setState(() {
                    t.doseStatus[i] = _nextStatus(t.doseStatus[i]);
                  });
                },
              ),
              const SizedBox(height: 4),
              Text(
                t.times[i],
                style: TextStyle(fontSize: 10, color: Colors.grey[600]),
              ),
            ],
          ),
      ],
    );
  }

  Widget _treatmentWidget(Treatment t, Color bg, Color iconColor) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: svgIcon(
                iconColor == HelodermaColors.blue
                    ? 'assets/treatments/pill-blue.svg'
                    : 'assets/treatments/pill-red.svg',
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _openDetail(t),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.medication, style: Styles.H2),
                            Text(
                              t.details,
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      svgIcon('assets/ui/chevron-right.svg', size: 12),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                _dosesRow(t),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final conditions = _conditions;
    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Treatments', style: Styles.H1),
          Text('Reminders by condition'),
          SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (int g = 0; g < conditions.length; g++) ...[
                    if (g > 0) SizedBox(height: 16),
                    _sectionTitle(
                      conditions[g],
                      g.isEven
                          ? HelodermaColors.darkPink
                          : HelodermaColors.blue,
                    ),
                    for (final entry
                        in _treatments
                            .where((t) => t.condition == conditions[g])
                            .toList()
                            .asMap()
                            .entries) ...[
                      if (g > 0 || entry.key > 0)
                        Divider(color: Colors.grey[300]),
                      _treatmentWidget(
                        entry.value,
                        g.isEven
                            ? HelodermaColors.bgPink
                            : HelodermaColors.bgBlue,
                        g.isEven
                            ? HelodermaColors.darkPink
                            : HelodermaColors.blue,
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),

          SizedBox(height: 16),
          FilledButton(
            child: Text('+ Add Treatment'),
            onPressed: _addTreatment,
            style: Styles.blueButtonStyle,
          ),
        ],
      ),
    );
  }
}
