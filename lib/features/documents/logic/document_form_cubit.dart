import 'package:flutter/material.dart';

import '../../../core/models/return_result.dart';
import '../../../l10n/app_localizations.dart';
import 'attachment_form_cubit.dart';
import 'document_cubit.dart';

class DocumentFormCubit extends AttachmentFormCubit {
  final DocumentCubit _documents;
  final String conditionName;

  final titleController = TextEditingController();
  final notesController = TextEditingController();

  DocumentFormCubit(this._documents, {required this.conditionName});

  Future<ReturnResult> submit(AppLocalizations l10n) async {
    if (state.busy) return ReturnResult(state: false, message: '');

    final title = titleController.text.trim();
    final file = state.attachment;
    if (title.isEmpty) {
      return ReturnResult(state: false, message: l10n.plzEnterTitle);
    }
    if (file == null) {
      return ReturnResult(state: false, message: l10n.plzAttachFile);
    }

    emit(state.copyWith(busy: true));
    final result = await _documents.addDocument(
      l10n: l10n,
      title: title,
      file: file,
      date: state.date,
      condition: conditionName,
      notes: notesController.text,
    );
    if (!isClosed) emit(state.copyWith(busy: false));
    return result;
  }

  @override
  Future<void> close() {
    titleController.dispose();
    notesController.dispose();
    return super.close();
  }
}
