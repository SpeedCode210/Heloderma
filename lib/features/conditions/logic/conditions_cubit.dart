import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/disease_service.dart';
import '../../../core/services/file_storage_service.dart';
import '../../appointments/logic/appointment_cubit.dart';
import '../../documents/logic/document_cubit.dart';
import '../../treatments/data/models/treatment.dart';
import '../../treatments/logic/treatment_cubit.dart';
import '../../visits/logic/visit_cubit.dart';
import '../data/conditions_db.dart';
import '../data/models/conditions_models.dart';

class ConditionsCubit extends Cubit<ConditionsState> {
  ConditionsCubit({
    required this.appointmentCubit,
    required this.documentCubit,
    required this.treatmentCubit,
    required this.visitCubit,
  }) : super(const ConditionsState()) {
    _subscriptions.add(
      visitCubit.stream.listen((source) {
        if (_openedId != null) _onVisits(source);
      }),
    );
    _subscriptions.add(
      treatmentCubit.stream.listen((source) {
        if (_openedId != null) _onTreatments(source);
      }),
    );
  }

  static const icons = [
    'assets/conditions/bone.svg',
    'assets/conditions/brain.svg',
    'assets/conditions/eye.svg',
    'assets/conditions/tooth.svg',
    'assets/conditions/lungs-wind.svg',
    'assets/conditions/heart-pulse.svg',
  ];

  final AppointmentCubit appointmentCubit;
  final DocumentCubit documentCubit;
  final TreatmentCubit treatmentCubit;
  final VisitCubit visitCubit;

  final _db = ConditionDB.instance;
  final _storage = FileStorageService.instance;
  final _diseaseService = DiseaseService();

  String name = '';
  String year = '';
  int? _openedId;
  int _requestId = 0;

  final List<StreamSubscription> _subscriptions = [];

  Future<void> load({bool showLoading = true}) async {
    if (showLoading) _update(state.copyWith(status: FoldersStatus.loading));
    try {
      final rows = await _db.getWithCounts();
      _update(
        state.copyWith(
          status: FoldersStatus.loaded,
          folders: rows.map(Folder.fromMap).toList(),
        ),
      );
    } catch (error) {
      _update(state.copyWith(status: FoldersStatus.error, loadError: error));
    }
  }

  Future<void> refresh() async {
    await load(showLoading: false);

    if (_openedId != null) {
      _onVisits(visitCubit.state);
      _onTreatments(treatmentCubit.state);
    }
  }

  Future<void> deleteFolder(int id) async {
    try {
      final paths = await _db.deleteFolderAndRecords(id);
      final fileError = await _deleteFiles(paths);

      await Future.wait([
        appointmentCubit.load(showLoading: false),
        documentCubit.load(showLoading: false),
        treatmentCubit.load(showLoading: false),
        visitCubit.load(showLoading: false),
      ]);

      await load(showLoading: false);

      if (_openedId == id) _openedId = null;

      _update(
        state.copyWith(
          deleteResult: fileError == null
              ? DeleteResult.success
              : DeleteResult.filesFailed,
          errorDetails: fileError,
        ),
      );
    } catch (error) {
      _update(
        state.copyWith(deleteResult: DeleteResult.failure, errorDetails: error),
      );
    }
  }

  Future<Object?> _deleteFiles(List<String> paths) async {
    Object? firstError;
    for (final path in paths) {
      try {
        await _storage.delete(path);
      } catch (error) {
        firstError ??= error;
      }
    }
    return firstError;
  }

  void resetForm() {
    _requestId++;
    name = '';
    year = DateTime.now().year.toString();
    _update(
      state.copyWith(
        selectedIcon: 0,
        saving: false,
        searching: false,
        searchError: '',
      ),
    );
  }

  void selectIcon(int index) => _update(state.copyWith(selectedIcon: index));

  Future<void> save() async {
    if (state.saving) return;

    final title = name.trim();
    final followedYear = int.tryParse(year) ?? 0;

    if (title.isEmpty) return _fail(NewFolderError.emptyName);
    if (followedYear < 1900 || followedYear > DateTime.now().year) {
      return _fail(NewFolderError.invalidYear);
    }

    final icon = icons[state.selectedIcon];
    _update(state.copyWith(saving: true));

    try {
      if (await _db.findIdByTitle(title) != null) {
        return _fail(NewFolderError.duplicate);
      }

      await _db.createFolder(
        title: title,
        icon: icon,
        followedSince: DateTime(followedYear),
      );
      _update(state.copyWith(saved: true));
    } catch (error) {
      _fail(NewFolderError.saveFailed, error);
    }
  }

  void _fail(NewFolderError error, [Object? details]) {
    _update(
      state.copyWith(saving: false, formError: error, errorDetails: details),
    );
  }

  Future<List<String>> search(String query, String language) async {
    name = query;
    final requestId = ++_requestId;
    _update(state.copyWith(searching: false, searchError: ''));
    if (query.trim().isEmpty) return [];

    await Future.delayed(const Duration(milliseconds: 250));
    if (requestId != _requestId) return [];
    _update(state.copyWith(searching: true));

    try {
      final suggestions = await _diseaseService.search(
        query.trim(),
        language: language,
      );
      if (requestId != _requestId) return [];
      _update(state.copyWith(searching: false));
      return suggestions;
    } on Exception catch (error) {
      if (requestId != _requestId) return [];
      _update(state.copyWith(searching: false, searchError: '$error'));
      return [];
    }
  }

  void selectSuggestion(String suggestion) {
    name = suggestion;
    _requestId++;
    _update(state.copyWith(searching: false, searchError: ''));
  }

  void openFolder(int id) {
    _openedId = id;
    selectTab(FolderTab.visit);
    _onVisits(visitCubit.state);
    _onTreatments(treatmentCubit.state);
  }

  void selectTab(FolderTab tab) => _update(state.copyWith(tab: tab));

  void _onVisits(Map<String, dynamic> source) {
    final visits = _toSection(
      source,
      (data) => data
          .cast<Map<String, dynamic>>()
          .where((visit) => visit['condition_id'] == _openedId)
          .map(_toVisitItem)
          .toList(),
    );
    _update(state.copyWith(visits: visits));
  }

  void _onTreatments(Map<String, dynamic> source) {
    final treatments = _toSection(
      source,
      (data) => data
          .cast<Treatment>()
          .where((treatment) => treatment.conditionId == _openedId)
          .map(_toTreatmentItem)
          .toList(),
    );
    _update(state.copyWith(treatments: treatments));
  }

  Section<T> _toSection<T>(
    Map<String, dynamic> source,
    List<T> Function(List data) convert,
  ) {
    return switch (source['state']) {
      'loading' => Section<T>(loading: true),
      'error' => Section<T>(error: source['message'] as String),
      _ => Section<T>(items: convert(source['data'] as List)),
    };
  }

  VisitItem _toVisitItem(Map<String, dynamic> visit) {
    final doctor = visit['clinic_or_doctor'] as String? ?? '';
    final specialty = visit['specialty'] as String? ?? '';
    return VisitItem(
      date: DateTime.parse(visit['visited_at'] as String),
      subtitle: [doctor, specialty].where((e) => e.isNotEmpty).join(' - '),
      summary: visit['summary'] as String? ?? '',
    );
  }

  TreatmentItem _toTreatmentItem(Treatment treatment) {
    final now = DateTime.now();
    return TreatmentItem(
      medication: treatment.medication,
      details: treatment.details,
      week: List.generate(7, (i) {
        return DayStatus(
          weekday: DateTime(now.year, now.month, now.day + i - 6).weekday,
          status: i < 6 ? treatment.history[i] : _todayStatus(treatment),
        );
      }),
    );
  }

  String _todayStatus(Treatment treatment) {
    final statuses = treatment.today.map((dose) => dose['status']);
    if (statuses.contains('missed')) return 'missed';
    if (statuses.isNotEmpty && statuses.every((s) => s == 'taken')) {
      return 'taken';
    }
    return 'pending';
  }

  void _update(ConditionsState newState) {
    if (!isClosed) emit(newState);
  }

  @override
  Future<void> close() async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    _diseaseService.close();
    await super.close();
  }
}
