import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/features/treatments/data/models/treatment.dart';
import 'package:heloderma/features/treatments/presentation/screens/add_treatment.dart';
import 'package:heloderma/features/treatments/presentation/widgets/status_circle.dart';


class TreatmentDetailScreen extends StatefulWidget {
  final Treatment treatment;
  const TreatmentDetailScreen({super.key, required this.treatment});

  @override
  State<TreatmentDetailScreen> createState() => _TreatmentDetailState();
}

class _TreatmentDetailState extends State<TreatmentDetailScreen> {
  final List<String> _letters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  Future<void> _edit() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddTreatmentScreen(treatment: widget.treatment),
      ),
    );
    if (mounted) setState(() {});
  }

  String _todayStatus(Treatment t) {
    if (t.doseStatus.isNotEmpty && t.doseStatus.every((s) => s == 'taken')) {
      return 'taken';
    }
    if (t.doseStatus.contains('missed')) return 'missed';
    return 'pending';
  }

  Widget _info(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
          const SizedBox(height: 2),
          Text(value, style: TextStyle(fontSize: 16, color: HelodermaColors.darkBlue)),
        ],
      ),
    );
  }

  Widget _previousDays(Treatment t) {
    final today = DateUtils.dateOnly(DateTime.now());
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (int i = 0; i < 7; i++)
          statusCircle(
            _letters[DateUtils.addDaysToDate(today, i - 6).weekday % 7],
            i < 6 ? t.history[i] : _todayStatus(t),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.treatment;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: svgIcon('assets/ui/chevron-left.svg', size: 16),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      t.medication,
                      style: Styles.H1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  children: [
                    _info('Condition', t.condition),
                    _info('Dose', '${t.dose} mg'),
                    _info('Frequency', t.periodLabel),
                    _info('Times', t.times.join(', ')),
                    _info('Start', Treatment.formatDate(t.startDate)),
                    _info(
                      'End',
                      t.endDate == null
                          ? 'Lifetime treatment (no end date)'
                          : Treatment.formatDate(t.endDate!),
                    ),
                    _info('Reminders', t.remind ? 'On' : 'Off'),
                    const SizedBox(height: 24),
                    Text(
                      'Previous days',
                      style: Styles.H3.copyWith(color: HelodermaColors.darkBlue),
                    ),
                    const SizedBox(height: 12),
                    _previousDays(t),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: _edit,
                style: Styles.blueButtonStyle,
                child: const Text(
                  'Edit treatment',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
