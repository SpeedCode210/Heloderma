import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/utils/locale_format.dart';
import 'package:heloderma/l10n/app_localizations.dart';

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


  Widget _infoRow(BuildContext context, String label, String value) {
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

  Widget _previousDays(BuildContext context, Treatment treatment) {
    final locale = AppLocalizations.of(context)!.localeName;
    final today = DateUtils.dateOnly(DateTime.now());
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (int i = 0; i < 7; i++)
          statusCircle(
            weekdayLetters(locale)[DateUtils.addDaysToDate(today, i - 6).weekday - 1],
            i < 6 ? treatment.history[i] : _todayStatus(treatment),
          ),
      ],
    );
  }


  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
                    icon: svgIcon(backChevron(context), size: 16),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      upperCase(treatment.medication),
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
                    _infoRow(context, l10n.condition, upperCase(treatment.condition)),
                    _infoRow(context, l10n.dose, '\u2066${treatment.dose} mg\u2069'),
                    _infoRow(
                      context,
                      l10n.frequency,
                      Treatment.periodLabelOf(l10n, treatment.periodDays),
                    ),
                    _infoRow(
                      context,
                      l10n.times,
                      treatment.times
                          .map((t) => Treatment.displayTime(t, l10n.localeName))
                          .join(', '),
                    ),
                    _infoRow(context, l10n.start, formatDate(treatment.startDate, l10n.localeName)),
                    _infoRow(
                      context,
                      l10n.end,
                      treatment.endDate == null
                          ? l10n.noEndDate
                          : formatDate(treatment.endDate!, l10n.localeName),
                    ),
                    _infoRow(context, l10n.reminders, treatment.remind ? l10n.onLabel : l10n.offLabel),
                    const SizedBox(height: 24),
                    Text(
                      l10n.previousDays,
                      style: Styles.H3.copyWith(
                        color: HelodermaColors.darkBlue,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _previousDays(context, treatment),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _edit(context, treatment),
                style: Styles.blueButtonStyle,
                child: Text(l10n.editTreatment,
                    style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
