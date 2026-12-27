class Folder {
  static const defaultIcon = 'assets/conditions/heart.svg';

  Folder.fromMap(Map<String, dynamic> map)
    : id = map['id'] as int,
      title = map['title'] as String,
      icon = _iconOrDefault(map['icon'] as String?),
      followedSince = DateTime.parse(
        (map['followed_since'] ?? map['created_at']) as String,
      ),
      visitsCount = map['visits_count'] as int? ?? 0,
      documentsCount = map['documents_count'] as int? ?? 0,
      treatmentsCount = map['treatments_count'] as int? ?? 0;

  final int id;
  final String title;
  final String icon;
  final DateTime followedSince;
  final int visitsCount;
  final int documentsCount;
  final int treatmentsCount;

  static String _iconOrDefault(String? icon) =>
      icon == null || icon.isEmpty ? defaultIcon : icon;
}

class Section<T> {
  const Section({this.loading = false, this.error, this.items = const []});

  final bool loading;
  final String? error;
  final List<T> items;
}

class VisitItem {
  const VisitItem({
    required this.date,
    required this.subtitle,
    required this.summary,
  });

  final DateTime date;
  final String subtitle;
  final String summary;
}

class DayStatus {
  const DayStatus({required this.weekday, required this.status});

  final int weekday;
  final String status;
}

class TreatmentItem {
  const TreatmentItem({
    required this.medication,
    required this.details,
    required this.week,
  });

  final String medication;
  final String details;
  final List<DayStatus> week;
}

enum FoldersStatus { loading, loaded, error }

enum DeleteResult { success, filesFailed, failure }

enum FolderTab { visit, document, treatment }

enum NewFolderError { emptyName, invalidYear, duplicate, saveFailed }

class ConditionsState {
  const ConditionsState({
    this.status = FoldersStatus.loading,
    this.folders = const [],
    this.loadError,
    this.tab = FolderTab.visit,
    this.visits = const Section<VisitItem>(),
    this.treatments = const Section<TreatmentItem>(),
    this.selectedIcon = 0,
    this.saving = false,
    this.searching = false,
    this.searchError = '',
    this.saved = false,
    this.formError,
    this.deleteResult,
    this.errorDetails,
  });

  final FoldersStatus status;
  final List<Folder> folders;
  final Object? loadError;

  final FolderTab tab;
  final Section<VisitItem> visits;
  final Section<TreatmentItem> treatments;

  final int selectedIcon;
  final bool saving;
  final bool searching;
  final String searchError;

  final bool saved;
  final NewFolderError? formError;
  final DeleteResult? deleteResult;
  final Object? errorDetails;

  ConditionsState copyWith({
    FoldersStatus? status,
    List<Folder>? folders,
    Object? loadError,
    FolderTab? tab,
    Section<VisitItem>? visits,
    Section<TreatmentItem>? treatments,
    int? selectedIcon,
    bool? saving,
    bool? searching,
    String? searchError,
    bool saved = false,
    NewFolderError? formError,
    DeleteResult? deleteResult,
    Object? errorDetails,
  }) {
    return ConditionsState(
      status: status ?? this.status,
      folders: folders ?? this.folders,
      loadError: loadError ?? this.loadError,
      tab: tab ?? this.tab,
      visits: visits ?? this.visits,
      treatments: treatments ?? this.treatments,
      selectedIcon: selectedIcon ?? this.selectedIcon,
      saving: saving ?? this.saving,
      searching: searching ?? this.searching,
      searchError: searchError ?? this.searchError,
      saved: saved,
      formError: formError,
      deleteResult: deleteResult,
      errorDetails: errorDetails,
    );
  }
}
