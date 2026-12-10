import 'package:flutter/material.dart';

import '../../../core/models/return_result.dart';
import '../../documents/logic/attachment_form_cubit.dart';
import 'visit_cubit.dart';

class VisitFormCubit extends AttachmentFormCubit {
  final VisitCubit _visits;
  final String conditionName;

  final doctorController = TextEditingController();
  final specialtyController = TextEditingController();
  final notesController = TextEditingController();

  VisitFormCubit(this._visits, {required this.conditionName});

  Future<ReturnResult> submit() async {
    if (state.busy) return ReturnResult(state: false, message: '');

    final doctor = doctorController.text.trim();
    if (doctor.isEmpty) {
      return ReturnResult(state: false, message: 'Please enter the doctor.');
    }

    emit(state.copyWith(busy: true));
    final result = await _visits.addVisit(
      doctor: doctor,
      date: state.date,
      specialty: specialtyController.text,
      condition: conditionName,
      notes: notesController.text,
      file: state.attachment, // optionnel pour une visite
    );
    if (!isClosed) emit(state.copyWith(busy: false));
    return result;
  }

  @override
  Future<void> close() {
    doctorController.dispose();
    specialtyController.dispose();
    notesController.dispose();
    return super.close();
  }
}
