import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/icons.dart';
import '../../../../core/utils/locale_format.dart';
import '../../../../core/theme/colors.dart' as HelodermaColors;
import '../../../../core/theme/styles.dart' as Styles;
import '../../../../l10n/app_localizations.dart';
import '../../../documents/presentation/screens/add_document.dart';
import '../../../documents/presentation/widgets/documents_list.dart';
import '../../../treatments/presentation/screens/add_treatment.dart';
import '../../../treatments/presentation/widgets/status_circle.dart';
import '../../../visits/presentation/screens/add_visit.dart';
import '../../data/models/conditions_models.dart';
import '../../logic/conditions_cubit.dart';

class FolderScreen extends StatelessWidget {
  const FolderScreen({
    super.key,
    required this.conditionId,
    required this.conditionName,
    this.conditionIcon,
  });

  final int conditionId;
  final String conditionName;
  final String? conditionIcon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: BlocBuilder<ConditionsCubit, ConditionsState>(
            builder: (context, state) => Column(
              children: [
                _header(context),
                const SizedBox(height: 16),
                _tabs(context, state.tab),
                const SizedBox(height: 8),
                Expanded(child: _content(context, state)),
                _addButton(context, state.tab),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: svgIcon(backChevron(context), size: 16),
          onPressed: () => Navigator.pop(context),
        ),
        const SizedBox(width: 16),
        CircleAvatar(
          radius: 24,
          backgroundColor: HelodermaColors.bgPink,
          child: svgIcon(conditionIcon ?? Folder.defaultIcon),
        ),
        const SizedBox(width: 16),
        Expanded(child: Text(upperCase(conditionName), style: Styles.H1)),
      ],
    );
  }

  Widget _tabs(BuildContext context, FolderTab selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 12,
        children: [
          for (final tab in FolderTab.values)
            Expanded(child: _tabButton(context, tab, tab == selected)),
        ],
      ),
    );
  }

  Widget _tabButton(BuildContext context, FolderTab tab, bool selected) {
    final l10n = AppLocalizations.of(context)!;
    final label = switch (tab) {
      FolderTab.visit => l10n.visitTab,
      FolderTab.document => l10n.documentTab,
      FolderTab.treatment => l10n.treatmentTab,
    };

    void onPressed() => context.read<ConditionsCubit>().selectTab(tab);

    if (selected) {
      return ElevatedButton(
        onPressed: onPressed,
        style: Styles.whiteButtonStyle,
        child: Text(
          label,
          style: const TextStyle(
            color: HelodermaColors.darkBlue,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return TextButton(
      onPressed: onPressed,
      style: Styles.transparentButtonStyle,
      child: Text(label, style: TextStyle(color: Colors.grey[800])),
    );
  }

  Widget _content(BuildContext context, ConditionsState state) {
    return switch (state.tab) {
      FolderTab.visit => _list(
        state.visits,
        AppLocalizations.of(context)!.noVisitsYet,
        (visit) => _visitTile(context, visit),
      ),
      FolderTab.document => DocumentsList(conditionId: conditionId),
      FolderTab.treatment =>
        _list(
          state.treatments,
          AppLocalizations.of(context)!.noTreatmentsYet,
          (treatment) => _treatmentTile(context, treatment),
        ),
    };
  }

  Widget _list<T>(
    Section<T> section,
    String emptyText,
    Widget Function(T item) tile,
  ) {
    if (section.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (section.error != null) return Center(child: Text(section.error!));
    if (section.items.isEmpty) return Center(child: Text(emptyText));

    return ListView.builder(
      itemCount: section.items.length,
      itemBuilder: (_, i) => tile(section.items[i]),
    );
  }

  Widget _row({
    required Widget icon,
    required List<Widget> children,
    double radius = 24,
    double padding = 8,
    CrossAxisAlignment alignment = CrossAxisAlignment.center,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: padding),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(width: 2, color: Colors.grey[200]!)),
      ),
      child: Row(
        crossAxisAlignment: alignment,
        children: [
          CircleAvatar(
            radius: radius,
            backgroundColor: HelodermaColors.bgBlue,
            child: icon,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _visitTile(BuildContext context, VisitItem visit) {
    return _row(
      icon: const Icon(
        Icons.medical_services_outlined,
        color: HelodermaColors.blue,
      ),
      children: [
        Text(
          formatDate(visit.date, AppLocalizations.of(context)!.localeName),
          style: Styles.H3,
        ),
        if (visit.subtitle.isNotEmpty)
          Text(
            visit.subtitle,
            style: const TextStyle(color: HelodermaColors.darkBlue),
          ),
        if (visit.summary.isNotEmpty) Text(visit.summary),
      ],
    );
  }

  Widget _treatmentTile(BuildContext context, TreatmentItem treatment) {
    final locale = AppLocalizations.of(context)!.localeName;
    return _row(
      icon: svgIcon('assets/treatments/pill-blue.svg'),
      radius: 28,
      padding: 16,
      alignment: CrossAxisAlignment.start,
      children: [
        Text(upperCase(treatment.medication), style: Styles.H2),
        Text(treatment.details, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final day in treatment.week)
              statusCircle(weekdayLetters(locale)[day.weekday - 1], day.status),
          ],
        ),
      ],
    );
  }

  Widget _addButton(BuildContext context, FolderTab tab) {
    final l10n = AppLocalizations.of(context)!;
    final label = switch (tab) {
      FolderTab.visit => l10n.addVisit,
      FolderTab.document => l10n.addDocument,
      FolderTab.treatment => l10n.addTreatment,
    };

    return ElevatedButton(
      style: Styles.blueButtonStyle,
      onPressed: () => _openForm(context, tab),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 4,
        children: [
          svgIcon('assets/ui/plus-white.svg', size: 11),
          Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  void _openForm(BuildContext context, FolderTab tab) {
    final String name;
    final Widget screen;

    switch (tab) {
      case FolderTab.visit:
        name = 'visit_form';
        screen = AddVisitScreen(conditionName: conditionName);
      case FolderTab.document:
        name = 'document_form';
        screen = AddDocumentScreen(conditionName: conditionName);
      case FolderTab.treatment:
        name = 'treatment_form';
        screen = AddTreatmentScreen(conditionName: conditionName);
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        settings: RouteSettings(name: name),
        builder: (_) => screen,
      ),
    );
  }
}