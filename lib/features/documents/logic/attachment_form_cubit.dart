import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/return_result.dart';
import '../../../core/services/file_storage_service.dart';


class AttachmentFormState {
  final DateTime date;
  final PickedAttachment? attachment;
  final bool busy;

  const AttachmentFormState({
    required this.date,
    this.attachment,
    this.busy = false,
  });

  AttachmentFormState copyWith({
    DateTime? date,
    PickedAttachment? attachment,
    bool clearAttachment = false,
    bool? busy,
  }) {
    return AttachmentFormState(
      date: date ?? this.date,
      attachment: clearAttachment ? null : (attachment ?? this.attachment),
      busy: busy ?? this.busy,
    );
  }
}


abstract class AttachmentFormCubit extends Cubit<AttachmentFormState> {
  final _storage = FileStorageService.instance;

  AttachmentFormCubit()
    : super(AttachmentFormState(date: DateUtils.dateOnly(DateTime.now())));

  void setDate(DateTime date) => emit(state.copyWith(date: date));
  void removeAttachment() => emit(state.copyWith(clearAttachment: true));

  Future<ReturnResult> pickFile() async {
    emit(state.copyWith(busy: true));
    try {
      final file = await _storage.pickFile();
      if (isClosed) return ReturnResult(state: true, message: '');
      emit(state.copyWith(busy: false, attachment: file));
      return ReturnResult(state: true, message: '');
    } catch (e) {
      if (!isClosed) emit(state.copyWith(busy: false));
      return ReturnResult(state: false, message: e.toString());
    }
  }
}

