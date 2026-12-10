import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/icons.dart';
import '../../../../core/theme/colors.dart' as HelodermaColors;
import '../../../../core/theme/styles.dart' as Styles;
import '../../data/models/treatment.dart';
import '../../logic/treatment_cubit.dart';
import '../widgets/status_circle.dart';
import 'add_treatment.dart';

class TreatmentDetailScreen extends StatelessWidget {
  final Treatment treatment;
  const TreatmentDetailScreen({super.key, required this.treatment});

  static const _letters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  Future<void> _edit(BuildContext context, Treatment treatment) async {
    final deleted = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'treatment_form'),
        builder: (_) => AddTreatmentScreen(
          treatment: treatment,
          conditionName: treatment.condition,
        ),
      ),
    );
    if (deleted == true && context.mounted) {
      Navigator.of(context).pop();
    }
  }

  String _todayStatus(Treatment treatment) {
    final statuses = treatment.today
        .map((dose) => dose['status'] as String? ?? 'pending')
        .toList();
    if (statuses.isNotEmpty && statuses.every((status) => status == 'taken')) {
      return 'taken';
    }
    if (statuses.contains('missed')) return 'missed';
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
          Text(
            label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(fontSize: 16, color: HelodermaColors.darkBlue),
          ),
        ],
      ),
    );
  }

  Widget _previousDays(Treatment treatment) {
    final today = DateUtils.dateOnly(DateTime.now());
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (int i = 0; i < 7; i++)
          statusCircle(
            _letters[DateUtils.addDaysToDate(today, i - 6).weekday % 7],
            i < 6 ? treatment.history[i] : _todayStatus(treatment),
          ),
      ],
    );
  }

  Widget _buildDetails(BuildContext context, Treatment treatment) {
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
                      treatment.medication,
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
                    _info('Condition', treatment.condition),
                    _info('Dose', '${treatment.dose} mg'),
                    _info('Frequency', treatment.periodLabel),
                    _info('Times', treatment.times.join(', ')),
                    _info('Start', Treatment.formatDate(treatment.startDate)),
                    _info(
                      'End',
                      treatment.endDate == null
                          ? 'Lifetime treatment (no end date)'
                          : Treatment.formatDate(treatment.endDate!),
                    ),
                    _info('Reminders', treatment.remind ? 'On' : 'Off'),
                    const SizedBox(height: 24),
                    Text(
                      'Previous days',
                      style: Styles.H3.copyWith(
                        color: HelodermaColors.darkBlue,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _previousDays(treatment),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _edit(context, treatment),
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

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TreatmentCubit, Map<String, dynamic>>(
      builder: (context, state) {
        final treatments =
            (state['data'] as List?)?.cast<Treatment>() ?? <Treatment>[];
        final current = treatments.where((item) => item.id == treatment.id);
        return _buildDetails(
          context,
          current.isEmpty ? treatment : current.first,
        );
      },
    );
  }
}
