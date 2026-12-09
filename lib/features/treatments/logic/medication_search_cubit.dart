import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/medication_service.dart';

class MedicationSearchState {
  const MedicationSearchState({this.isLoading = false, this.error});

  final bool isLoading;
  final String? error;
}

class MedicationSearchCubit extends Cubit<MedicationSearchState> {
  MedicationSearchCubit(this._service) : super(const MedicationSearchState());

  final MedicationService _service;
  int _requestId = 0;

  Future<List<String>> search(String query) async {
    final requestId = ++_requestId;
    emit(const MedicationSearchState(isLoading: true));
    try {
      final suggestions = await _service.search(query);
      if (isClosed || requestId != _requestId) return const [];
      emit(const MedicationSearchState());
      return suggestions;
    } on Exception catch (error) {
      if (isClosed || requestId != _requestId) return const [];
      emit(MedicationSearchState(error: error.toString()));
      return const [];
    }
  }

  void clear() {
    _requestId++;
    emit(const MedicationSearchState());
  }

  @override
  Future<void> close() {
    _service.close();
    return super.close();
  }
}
