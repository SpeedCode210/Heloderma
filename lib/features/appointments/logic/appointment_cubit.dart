import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/return_result.dart';
import '../../../l10n/app_localizations.dart';
import '../data/appointment_db.dart';
import '../data/models/appointment.dart';

class AppointmentCubit extends Cubit<Map<String, dynamic>> {
  final _appointmentDB = AppointmentDB.instance;

  AppointmentCubit()
    : super({
        'data': <Appointment>[],
        'state': 'loading',
        'message': '',
        'month': DateTime(DateTime.now().year, DateTime.now().month),
        'selected': DateUtils.dateOnly(DateTime.now()),
      }) {
    load();
  }

  Future<void> load({bool showLoading = true}) async {
    if (showLoading) {
      emit({...state, 'state': 'loading', 'message': ''});
    }
    try {
      final rows = await _appointmentDB.getWithCondition();
      emit({
        ...state,
        'data': rows.map(Appointment.fromMap).toList(),
        'state': 'done',
        'message': '',
      });
    } catch (error) {
      emit({...state, 'state': 'error', 'message': error.toString()});
    }
  }

  Future<ReturnResult> addAppointment(Appointment appointment, {required AppLocalizations l10n}) async {
    try {
      appointment.id = await _appointmentDB.insertRecord(appointment.toMap());
      await load(showLoading: false);
      return ReturnResult(state: true, message: l10n.appointmentAdded);
    } catch (error) {
      return ReturnResult(state: false, message: error.toString());
    }
  }

  Future<ReturnResult> updateAppointment(Appointment appointment, {required AppLocalizations l10n}) async {
    try {
      await _appointmentDB.updateRecord(appointment.id!, appointment.toMap());
      await load(showLoading: false);
      return ReturnResult(state: true, message: l10n.appointmentUpdated);
    } catch (error) {
      return ReturnResult(state: false, message: error.toString());
    }
  }

  Future<ReturnResult> deleteAppointment(int id, {required AppLocalizations l10n}) async {
    try {
      await _appointmentDB.deleteRecord(id);
      await load(showLoading: false);
      return ReturnResult(state: true, message: l10n.appointmentDeleted);
    } catch (error) {
      return ReturnResult(state: false, message: error.toString());
    }
  }

  void changeMonth(int delta) {
    final month = state['month'] as DateTime;
    emit({...state, 'month': DateTime(month.year, month.month + delta)});
  }

  void selectDay(DateTime date) {
    emit({...state, 'selected': DateUtils.dateOnly(date)});
  }
}
