import 'package:flutter/material.dart';

import '../../../core/models/return_result.dart';
import 'attachment_form_cubit.dart';
import 'document_cubit.dart';

class DocumentFormCubit extends AttachmentFormCubit {
  final DocumentCubit _documents;

  final titleController = TextEditingController();
  final conditionController = TextEditingController();
  final notesController = TextEditingController();

  DocumentFormCubit(this._documents);

  Future<ReturnResult> submit() async {
    if (state.busy) return ReturnResult(state: false, message: '');

    final title = titleController.text.trim();
    final file = state.attachment;
    if (title.isEmpty) {
      return ReturnResult(state: false, message: 'Please enter a title.');
    }
    if (file == null) {
      return ReturnResult(state: false, message: 'Please attach a file.');
    }

    emit(state.copyWith(busy: true));
    final result = await _documents.addDocument(
      title: title,
      file: file,
      date: state.date,
      condition: conditionController.text,
      notes: notesController.text,
    );
    if (!isClosed) emit(state.copyWith(busy: false));
    return result;
  }

  @override
  Future<void> close() {
    titleController.dispose();
    conditionController.dispose();
    notesController.dispose();
    return super.close();
  }
}