import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/utils/locale_format.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:heloderma/features/conditions/data/models/conditions_models.dart';
import 'package:heloderma/features/conditions/logic/conditions_cubit.dart';
import 'package:heloderma/features/summary/logic/summary_cubit.dart';
import 'package:heloderma/features/summary/presentation/screens/share_summary.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/constants/icons.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  final Map<int, bool> _folderChecked = {};
  bool _treatmentsChecked = true;
  bool get _hasSelection =>
      _folderChecked.containsValue(true) || _treatmentsChecked;

  Future<void> _generate(BuildContext context) async {
    await context.read<SummaryCubit>().generateSummary(
      _folderChecked.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key)
          .toList(),
      _treatmentsChecked,
      AppLocalizations.of(context)!,
    );
  }

  Widget _checkbox(bool checked) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: checked ? HelodermaColors.darkBlue : Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(width: 2, color: HelodermaColors.darkBlue),
      ),
      child: checked ? svgIcon('assets/ui/check-white.svg', size: 12) : null,
    );
  }

  Widget _checkRow({
    required String title,
    required String subtitle,
    required bool checked,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey[300]!, width: 1)),
        ),
        child: Row(
          children: [
            _checkbox(checked),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Styles.H3.copyWith(color: HelodermaColors.darkBlue),
                ),
                Text(subtitle, style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget summaryBuilder(ConditionsState state) {
    final l10n = AppLocalizations.of(context)!;
    int treatmentsCount = 0;
    for (final folder in state.folders) {
      treatmentsCount += folder.treatmentsCount;
    }
    return Padding(
      padding: const EdgeInsets.all(24),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.summaryTitle, style: Styles.H1),
                    Text(
                      l10n.summaryHeaderSub,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: SvgPicture.asset(
                      'assets/ui/summary-illustration.svg',
                      width: 150,
                      height: 200,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.include,
                    style: Styles.H3.copyWith(color: HelodermaColors.darkBlue),
                  ),
                  const SizedBox(height: 8),
                  for (int i = 0; i < state.folders.length; i++)
                    _checkRow(
                      title: upperCase(state.folders[i].title),
                      subtitle: l10n.visitsDocsCount(
                        state.folders[i].visitsCount,
                        state.folders[i].documentsCount,
                      ),
                      checked: _folderChecked[state.folders[i].id] ?? true,
                      onTap: () {
                        setState(() {
                          _folderChecked[state.folders[i].id] =
                              !(_folderChecked[state.folders[i].id] ?? true);
                        });
                      },
                    ),
                  _checkRow(
                    title: l10n.currentTreatments,
                    subtitle: l10n.medicationsCount(treatmentsCount),
                    checked: _treatmentsChecked,
                    onTap: () {
                      setState(() {
                        _treatmentsChecked = !_treatmentsChecked;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Opacity(
            opacity: _hasSelection ? 1 : 0.4,
            child: ElevatedButton(
              style: Styles.blueButtonStyle,
              onPressed: _hasSelection ? () => _generate(context) : null,
              child: Text(
                l10n.generatePdf,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.nothingSentNote,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<SummaryCubit, Map<String, dynamic>>(
        listener: (context, state) {
          if (state['state'] == 'error') {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state['message'] ?? l10n.genericError),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state['state'] == 'generated') {
            Navigator.of(context).push(
              MaterialPageRoute(
                settings: const RouteSettings(name: 'share_summary'),
                builder: (_) => const ShareSummaryScreen(),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state['state'] == 'generating') {
            return const Center(child: CircularProgressIndicator());
          } else {
            return BlocBuilder<ConditionsCubit, ConditionsState>(
              builder: (context, state) {
                if (state.status == FoldersStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state.status == FoldersStatus.error) {
                  return Center(
                    child: Text(
                      l10n.errorLoadingConditions('${state.loadError}'),
                      style: TextStyle(color: Colors.red[700]),
                    ),
                  );
                } else {
                  for (var folder in state.folders) {
                    if (_folderChecked[folder.id] == null) {
                      _folderChecked[folder.id] = true;
                    }
                  }
                  return summaryBuilder(state);
                }
              },
            );
          }
        },
      ),
    );
  }
}
