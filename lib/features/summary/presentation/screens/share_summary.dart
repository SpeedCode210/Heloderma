import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/l10n/app_localizations.dart';

import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/features/summary/logic/summary_cubit.dart';

class ShareSummaryScreen extends StatelessWidget {
  const ShareSummaryScreen({super.key});

  static const String _fileName = 'heloderma-summary.pdf';

  Widget _fileCard(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: HelodermaColors.bgPink,
              shape: BoxShape.circle,
            ),
            child: svgIcon('assets/sharing/document.svg'),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _fileName,
                  style: Styles.H3.copyWith(color: HelodermaColors.darkBlue),
                ),
                BlocBuilder<SummaryCubit, Map<String, dynamic>>(
                  builder: (context, state) {
                    final bytes = state['pdfSize'] as int?;
                    return Text(
                      bytes == null
                          ? ''
                          : l10n.pagesSize(
                              2,
                              '\u2066${(bytes / 1024).round()} KB\u2069',
                            ),
                      style: TextStyle(color: Colors.grey[600]),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _option({
    required String icon,
    required String title,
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
            svgIcon(icon),
            const SizedBox(width: 16),
            Text(
              title,
              style: Styles.H3.copyWith(color: HelodermaColors.darkBlue),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<SummaryCubit, Map<String, dynamic>>(
        listenWhen: (previous, current) => current['state'] == 'error',
        listener: (context, state) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  state['message']?.toString() ?? l10n.somethingWentWrong,
                ),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        },
        child: SafeArea(
          child: Padding(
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
                    Text(l10n.shareSummary, style: Styles.H1),
                  ],
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: context.read<SummaryCubit>().openPdf,
                  child: _fileCard(context, l10n),
                ),
                const SizedBox(height: 8),
                _option(
                  icon: 'assets/sharing/mail.svg',
                  title: l10n.emailDoctor,
                  onTap: () => context.read<SummaryCubit>().emailToDoctor(AppLocalizations.of(context)!),
                ),
                _option(
                  icon: 'assets/sharing/whatsapp.svg',
                  title: l10n.sendWhatsapp,
                  onTap: context.read<SummaryCubit>().sendOnWhatsApp,
                ),
                _option(
                  icon: 'assets/sharing/phone.svg',
                  title: l10n.saveOnPhone,
                  onTap: () async {
                    final saved = await context
                        .read<SummaryCubit>()
                        .saveOnPhone();
                    if (!context.mounted || !saved) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.reportSaved)),
                    );
                  },
                ),
                _option(
                  icon: 'assets/sharing/share.svg',
                  title: l10n.other,
                  onTap: context.read<SummaryCubit>().shareOther,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
