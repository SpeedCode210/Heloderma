import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/disease_service.dart';

class DiseaseSearchState {
  const DiseaseSearchState({this.isLoading = false, this.error});

  final bool isLoading;
  final String? error;
}

class DiseaseSearchCubit extends Cubit<DiseaseSearchState> {
  DiseaseSearchCubit(this._service) : super(const DiseaseSearchState());

  final DiseaseService _service;
  int _requestId = 0;

  Future<List<String>> search(String query, {String language = 'any'}) async {
    final requestId = ++_requestId;
    emit(const DiseaseSearchState(isLoading: true));
    try {
      final suggestions = await _service.search(query, language: language);
      if (isClosed || requestId != _requestId) return const [];
      emit(const DiseaseSearchState());
      return suggestions;
    } on Exception catch (error) {
      if (isClosed || requestId != _requestId) return const [];
      emit(DiseaseSearchState(error: error.toString()));
      return const [];
    }
  }

  void clear() {
    _requestId++;
    emit(const DiseaseSearchState());
  }

  @override
  Future<void> close() {
    _service.close();
    return super.close();
  }
}
