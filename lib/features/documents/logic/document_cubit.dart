import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_filex/open_filex.dart';

import '../../../core/models/return_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/services/file_storage_service.dart';
import '../../conditions/data/conditions_db.dart';
import '../data/document_db.dart';
import '../data/models/document.dart';

class DocumentCubit extends Cubit<Map<String, dynamic>> {
  final _documentDB = DocumentDB.instance;
  final _conditionDB = ConditionDB.instance;
  final _storage = FileStorageService.instance;

  int? _conditionId;
  DocumentCubit()
    : super({'data': <Document>[], 'state': 'loading', 'message': ''}) {
    load();
  }

  Future<void> load({int? conditionId, bool showLoading = true}) async {
    _conditionId = conditionId;
    if (showLoading) {
      emit({'data': <Document>[], 'state': 'loading', 'message': ''});
    }
    await _refresh();
  }

  Future<ReturnResult> addDocument({
    required String title,
    required PickedAttachment file,
    DateTime? date,
    String condition = '',
    int? conditionId,
    String? notes,
    int? visitId,
    required AppLocalizations l10n,
  }) async {
    StoredFile? stored;
    try {
      stored = await _storage.save(file);

      final cleanNotes = notes?.trim();
      final doc = Document(
        title: title.trim(),
        conditionId:
            conditionId ?? await _conditionDB.findOrCreateId(condition),
        visitId: visitId,
        documentDate: date,
        notes: (cleanNotes == null || cleanNotes.isEmpty) ? null : cleanNotes,
        fileName: stored.fileName,
        filePath: stored.relativePath,
        mimeType: stored.mimeType,
        fileSize: stored.size,
        createdAt: DateTime.now(),
      );
      await _documentDB.insertRecord(doc.toMap());

      await _refresh();
      return ReturnResult(state: true, message: l10n.documentAdded);
    } catch (e) {
      if (stored != null) await _storage.delete(stored.relativePath);
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<ReturnResult> deleteDocument(Document doc, {required AppLocalizations l10n}) async {
    try {
      await _documentDB.deleteRecord(doc.id!);
      await _storage.delete(doc.filePath);
      await _refresh();
      return ReturnResult(state: true, message: l10n.documentDeleted);
    } catch (e) {
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<ReturnResult> openDocument(Document doc, {required AppLocalizations l10n}) async {
    try {
      final file = await _storage.resolve(doc.filePath);
      if (!await file.exists()) {
        return ReturnResult(state: false, message: l10n.fileNotFound);
      }
      if (Platform.isLinux) {
        final result = await Process.run('xdg-open', [file.path]);
        if (result.exitCode != 0) {
          final message = result.stderr.toString().trim();
          return ReturnResult(
            state: false,
            message: message.isEmpty ? l10n.couldNotOpenFile : message,
          );
        }
        return ReturnResult(state: true, message: '');
      }

      final result = await OpenFilex.open(file.path);
      if (result.type != ResultType.done) {
        return ReturnResult(state: false, message: result.message);
      }
      return ReturnResult(state: true, message: '');
    } catch (e) {
      return ReturnResult(state: false, message: e.toString());
    }
  }

  Future<void> _refresh() async {
    try {
      final conditionId = _conditionId;
      final rows = conditionId == null
          ? await _documentDB.getRecords(orderBy: 'document_date DESC, id DESC')
          : await _documentDB.getByCondition(conditionId);
      emit({
        'data': rows.map(Document.fromMap).toList(),
        'state': 'done',
        'message': '',
      });
    } catch (e) {
      emit({'data': <Document>[], 'state': 'error', 'message': e.toString()});
    }
  }
}
