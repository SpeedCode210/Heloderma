import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/utils/locale_format.dart';
import 'package:heloderma/l10n/app_localizations.dart';

import '../../data/models/document.dart';
import '../../logic/document_cubit.dart';

class DocumentsList extends StatelessWidget {
  final int conditionId;

  const DocumentsList({super.key, required this.conditionId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DocumentCubit, Map<String, dynamic>>(
      builder: (context, state) {
        final status = state['state'] as String;
        if (status == 'loading') {
          return const Center(child: CircularProgressIndicator());
        }
        if (status == 'error') {
          return Center(child: Text(state['message'] as String));
        }
        final documents = (state['data'] as List<Document>)
            .where((document) => document.conditionId == conditionId)
            .toList();
        if (documents.isEmpty) {
          return Center(child: Text(AppLocalizations.of(context)!.noDocumentsYet));
        }
        return ListView.builder(
          itemCount: documents.length,
          itemBuilder: (context, i) => _DocumentTile(document: documents[i]),
        );
      },
    );
  }
}

class _DocumentTile extends StatelessWidget {
  final Document document;
  const _DocumentTile({required this.document});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _open(BuildContext context) async {
    final result = await context.read<DocumentCubit>().openDocument(document, l10n: AppLocalizations.of(context)!);
    if (!result.state && context.mounted) {
      _showMessage(context, result.message);
    }
  }

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.deleteDocumentQst),
        content: Text(AppLocalizations.of(context)!.deleteDocumentConfirm(document.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: TextStyle(
                color: Theme.of(dialogContext).colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final result = await context.read<DocumentCubit>().deleteDocument(document, l10n: AppLocalizations.of(context)!);
    if (!result.state && context.mounted) {
      _showMessage(context, result.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final date = document.documentDate ?? document.createdAt;
    return InkWell(
      onTap: () => _open(context),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey[200]!, width: 2),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: HelodermaColors.bgPink,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(16),
              child: svgIcon('assets/sharing/document.svg'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    document.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.H3,
                  ),
                  Text(
                    formatDate(date, AppLocalizations.of(context)!.localeName) +
                    '${document.sizeLabel.isEmpty ? '' : ' · ${document.sizeLabel}'}',
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.grey.shade600),
              onPressed: () => _delete(context),
            ),
          ],
        ),
      ),
    );
  }
}
