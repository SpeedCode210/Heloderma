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
import 'treatment_detail.dart';

class TreatmentsPage extends StatelessWidget {
  const TreatmentsPage({super.key});

  Future<void> _openDetail(BuildContext context, Treatment treatment) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'treatment_detail'),
        builder: (_) => TreatmentDetailScreen(treatment: treatment),
      ),
    );
  }

  Future<void> _changeDoseStatus(
    BuildContext context,
    Map<String, dynamic> dose,
  ) async {
    final result = await context.read<TreatmentCubit>().changeDoseStatus(dose: dose);
    if (!result.state && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result.message)));
    }
  }

  Widget _sectionTitle(BuildContext context, String text, Color color) {
    return Text(
      text,
      style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _dosesRow(BuildContext context, Treatment treatment) {
    final l10n = AppLocalizations.of(context)!;
    final today = DateTime.now();
    if (!treatment.isDueOn(today)) {
      final next = treatment.nextDueAfter(today);
      return Text(
        next == null
            ? l10n.treatmentEnded
            : l10n.noDoseTodayNext(formatDate(next, l10n.localeName)),
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      );
    }
    return Wrap(
      spacing: 14,
      runSpacing: 8,
      children: [
        for (int i = 0; i < treatment.today.length; i++)
          Column(
            children: [
              statusCircle(
                '${i + 1}',
                treatment.today[i]['status'] as String? ?? 'pending',
                onTap: () => _changeDoseStatus(context, treatment.today[i]),
              ),
              const SizedBox(height: 4),
              Text(
                Treatment.displayTime(
                  treatment.today[i]['time'] as String? ?? '',
                  l10n.localeName,
                ),
                style: TextStyle(fontSize: 10, color: Colors.grey[600]),
              ),
            ],
          ),
      ],
    );
  }

  Widget _treatmentWidget(
    BuildContext context,
    Treatment treatment,
    Color bg,
    Color iconColor,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: svgIcon(
                iconColor == HelodermaColors.blue
                    ? 'assets/treatments/pill-blue.svg'
                    : 'assets/treatments/pill-red.svg',
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _openDetail(context, treatment),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(upperCase(treatment.medication), style: Styles.H2),
                            Text(
                              '\u2066${treatment.dose} mg\u2069 · ${Treatment.periodLabelOf(l10n, treatment.periodDays)} · ${treatment.times.map((t) => Treatment.displayTime(t, l10n.localeName)).join(', ')}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: Directionality.of(context) == TextDirection.rtl ? 12 : 0,
                        ),
                        child: svgIcon(forwardChevron(context), size: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _dosesRow(context, treatment),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _content(BuildContext context, List<Treatment> treatments) {
    final l10n = AppLocalizations.of(context)!;
    final groups = <String, List<Treatment>>{};
    for (final treatment in treatments) {
      groups.putIfAbsent(treatment.condition, () => []).add(treatment);
    }
    final conditions = groups.keys.toList()..sort();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.treatments, style: Styles.H1),
        Text(l10n.remindersByCondition),
        const SizedBox(height: 16),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int g = 0; g < conditions.length; g++) ...[
                  if (g > 0) const SizedBox(height: 16),
                  _sectionTitle(context, upperCase(conditions[g]), g.isEven ? HelodermaColors.darkPink : HelodermaColors.blue),
                  for (int i = 0; i < groups[conditions[g]]!.length; i++) ...[
                    if (g > 0 || i > 0) Divider(color: Colors.grey[300]),
                    _treatmentWidget(
                      context,
                      groups[conditions[g]]![i],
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
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: BlocBuilder<TreatmentCubit, Map<String, dynamic>>(
        builder: (context, state) {
          final status = state['state'];
          if (status == 'loading') {
            return const Center(child: CircularProgressIndicator());
          }
          if (status == 'error') {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    state['message'] as String? ?? AppLocalizations.of(context)!.unableLoadTreatments,
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.read<TreatmentCubit>().load(),
                    child: Text(AppLocalizations.of(context)!.retry),
                  ),
                ],
              ),
            );
          }

          final treatments =
              (state['data'] as List?)?.cast<Treatment>() ?? <Treatment>[];
          return _content(context, treatments);
        },
      ),
    );
  }
}
