import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/return_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../conditions/data/conditions_db.dart';
import '../data/models/treatment.dart';
import '../data/treatment_db.dart';
import '../data/treatment_dose_db.dart';

class TreatmentCubit extends Cubit<Map<String, dynamic>> {
  final _treatmentDB = TreatmentDB.instance;
  final _doseDB = TreatmentDoseDB.instance;
  final _conditionDB = ConditionDB.instance;

  static const _daysBack = 6;
  static const _daysAhead = 30;

  TreatmentCubit() : super({'data': [], 'state': 'loading', 'message': ''}) {
    load();
  }

  DateTime _today() => DateUtils.dateOnly(DateTime.now());

  Future<void> load({bool showLoading = true}) async {
    if (showLoading) emit({'data': [], 'state': 'loading', 'message': ''});
    try {
      final today = _today();

      for (final row in await _treatmentDB.getWithCondition()) {
        final t = Treatment.fromMap(row);
        var from = DateUtils.addDaysToDate(today, -_daysBack);
        final created = DateUtils.dateOnly(t.createdAt);
        if (created.isAfter(from)) from = created;
        await _createDoses(t, from);
      }

      await _doseDB.markMissedBefore(today.toIso8601String());

      await _refresh();
    } catch (e) {
      emit({'data': [], 'state': 'error', 'message': e.toString()});
    }
  }

  Future<ReturnResult> addTreatment(Treatment t, {required AppLocalizations l10n}) async {
    try {
      t.sortTimes();
      t.conditionId = await _getConditionId(t.condition);
      t.id = await _treatmentDB.insertRecord(t.toMap());
      await _createDoses(t, _today());
      await _refresh();
      return ReturnResult(state: true, message: l10n.treatmentAdded);
    } catch (e) {
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<ReturnResult> updateTreatment(Treatment t, {required AppLocalizations l10n}) async {
    try {
      t.sortTimes();
      t.conditionId = await _getConditionId(t.condition);
      await _treatmentDB.updateRecord(t.id!, t.toMap());

      await _doseDB.deletePendingFrom(t.id!, _today().toIso8601String());
      await _createDoses(t, _today());
      await _refresh();
      return ReturnResult(state: true, message: l10n.treatmentUpdated);
    } catch (e) {
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<ReturnResult> deleteTreatment(int id, {required AppLocalizations l10n}) async {
    try {
      await _treatmentDB.deleteRecord(id);
      await _refresh();
      return ReturnResult(state: true, message: l10n.treatmentDeleted);
    } catch (e) {
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<ReturnResult> changeDoseStatus({
    required Map<String, dynamic> dose,
    String? next,
  }) async {
    try {
      if (next == null) {
        next = 'pending';
        if (dose['status'] == 'pending') {
          next = 'taken';
        } else if (dose['status'] == 'taken') {
          next = 'missed';
        }
      }
      await _doseDB.setStatus(dose['id'], next);
      await _refresh();
      return ReturnResult(state: true, message: '');
    } catch (e) {
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<int?> _getConditionId(String title) async {
    if (title.isEmpty) return null;
    final found = await _conditionDB.getRecords(
      where: 'LOWER(title) = ?',
      whereArgs: [title.toLowerCase()],
    );
    if (found.isNotEmpty) return found.first['id'] as int;
    return _conditionDB.insertRecord({
      'title': title,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<void> _createDoses(Treatment t, DateTime from) async {
    final last = DateUtils.addDaysToDate(_today(), _daysAhead);
    final doses = <Map<String, dynamic>>[];

    for (
      var day = from;
      !day.isAfter(last);
      day = DateUtils.addDaysToDate(day, 1)
    ) {
      if (!t.isDueOn(day)) continue;
      for (final time in t.times) {
        doses.add({
          'treatment_id': t.id,
          'scheduled_at': t.doseTime(day, time).toIso8601String(),
          'status': 'pending',
        });
      }
    }
    await _doseDB.insertMany(doses);
  }

  Future<void> _refresh() async {
    final today = _today();
    final from = DateUtils.addDaysToDate(today, -_daysBack);
    final tomorrow = DateUtils.addDaysToDate(today, 1);

    final rows = await _treatmentDB.getWithCondition();
    final doseRows = await _doseDB.getBetween(
      from.toIso8601String(),
      tomorrow.toIso8601String(),
    );

    final data = <Treatment>[];
    for (final row in rows) {
      final t = Treatment.fromMap(row);
      final doses = doseRows.where((d) => d['treatment_id'] == t.id).toList();

      for (final d in doses) {
        final at = DateTime.parse(d['scheduled_at']);
        if (DateUtils.isSameDay(at, today)) {
          t.today.add({
            'id': d['id'],
            'time': Treatment.timeLabel(at),
            'status': d['status'],
          });
        }
      }
      t.history = [
        for (var i = 0; i < _daysBack; i++)
          _dayStatus(
            doses
                .where(
                  (d) => DateUtils.isSameDay(
                    DateTime.parse(d['scheduled_at']),
                    DateUtils.addDaysToDate(from, i),
                  ),
                )
                .toList(),
          ),
      ];

      data.add(t);
    }
    emit({'data': data, 'state': 'done', 'message': ''});
  }

  String _dayStatus(List<Map<String, dynamic>> doses) {
    if (doses.isEmpty) return 'pending';
    if (doses.any((d) => d['status'] == 'missed')) return 'missed';
    if (doses.every((d) => d['status'] == 'taken')) return 'taken';
    return 'pending';
  }
}
