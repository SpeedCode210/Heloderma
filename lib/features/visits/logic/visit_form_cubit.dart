import 'package:flutter/material.dart';

import '../../../core/models/return_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../documents/logic/attachment_form_cubit.dart';
import 'visit_cubit.dart';

class VisitFormCubit extends AttachmentFormCubit {
  final VisitCubit _visits;
  final String conditionName;

  final doctorController = TextEditingController();
  final specialtyController = TextEditingController();
  final notesController = TextEditingController();

  VisitFormCubit(this._visits, {required this.conditionName});

  Future<ReturnResult> submit(AppLocalizations l10n) async {
    if (state.busy) return ReturnResult(state: false, message: '');

    final doctor = doctorController.text.trim();
    if (doctor.isEmpty) {
      return ReturnResult(state: false, message: l10n.plzEnterDoctor);
    }

    emit(state.copyWith(busy: true));
    final result = await _visits.addVisit(
      l10n: l10n,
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
