import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/return_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/services/file_storage_service.dart';
import '../../conditions/data/conditions_db.dart';
import '../../documents/logic/document_cubit.dart';
import '../data/visit_db.dart';

class VisitCubit extends Cubit<Map<String, dynamic>> {
  final DocumentCubit _documents;
  final _visitDB = VisitDB.instance;
  final _conditionDB = ConditionDB.instance;

  int? _conditionId;

  VisitCubit(this._documents)
    : super({
        'data': <Map<String, dynamic>>[],
        'state': 'loading',
        'message': '',
      }) {
    load();
  }

  Future<void> load({int? conditionId, bool showLoading = true}) async {
    _conditionId = conditionId;
    if (showLoading) {
      emit({
        'data': <Map<String, dynamic>>[],
        'state': 'loading',
        'message': '',
      });
    }
    await _refresh();
  }

  Future<ReturnResult> addVisit({
    required String doctor,
    required DateTime date,
    String specialty = '',
    String condition = '',
    String notes = '',
    PickedAttachment? file,
    required AppLocalizations l10n,
  }) async {
    int? visitId;
    try {
      final conditionId = await _conditionDB.findOrCreateId(condition);
      final title = doctor.trim().isEmpty
          ? 'Visit'
          : 'Visit · ${doctor.trim()}';

      visitId = await _visitDB.insertRecord({
        'condition_id': conditionId,
        'title': title,
        'clinic_or_doctor': doctor.trim(),
        'specialty': specialty.trim().isEmpty ? null : specialty.trim(),
        'visited_at': date.toIso8601String(),
        'summary': notes.trim().isEmpty ? null : notes.trim(),
      });

      if (file != null) {
        final result = await _documents.addDocument(
          l10n: l10n,
          title: title,
          file: file,
          date: date,
          conditionId: conditionId,
          visitId: visitId,
        );
        if (!result.state) {
          await _visitDB.deleteRecord(visitId);
          return result;
        }
      }

      await _refresh();
      return ReturnResult(state: true, message: l10n.visitAdded);
    } catch (e) {
      if (visitId != null) await _visitDB.deleteRecord(visitId);
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<void> _refresh() async {
    try {
      final conditionId = _conditionId;
      final rows = conditionId == null
          ? await _visitDB.getRecords(orderBy: 'visited_at DESC')
          : await _visitDB.getByCondition(conditionId);
      emit({'data': rows, 'state': 'done', 'message': ''});
    } catch (e) {
      emit({
        'data': <Map<String, dynamic>>[],
        'state': 'error',
        'message': e.toString(),
      });
    }
  }
}
