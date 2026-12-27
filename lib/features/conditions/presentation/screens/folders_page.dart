import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/icons.dart';
import '../../../../core/theme/colors.dart' as HelodermaColors;
import '../../../../core/theme/styles.dart' as Styles;
import '../../../../l10n/app_localizations.dart';
import '../../../appointments/logic/appointment_cubit.dart';
import '../../../documents/logic/document_cubit.dart';
import '../../../treatments/logic/treatment_cubit.dart';
import '../../../visits/logic/visit_cubit.dart';
import '../../data/models/conditions_models.dart';
import '../../logic/conditions_cubit.dart';
import 'folder_screen.dart';
import 'new_folder.dart';

class FoldersPage extends StatelessWidget {
  const FoldersPage({super.key});

  static const _radius = Radius.circular(12);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ConditionsCubit(
        appointmentCubit: context.read<AppointmentCubit>(),
        documentCubit: context.read<DocumentCubit>(),
        treatmentCubit: context.read<TreatmentCubit>(),
        visitCubit: context.read<VisitCubit>(),
      )..load(),
      child: BlocConsumer<ConditionsCubit, ConditionsState>(
        listenWhen: (_, state) => state.deleteResult != null,
        listener: _showDeleteResult,
        builder: _buildBody,
      ),
    );
  }

  Widget _buildBody(BuildContext context, ConditionsState state) {
    final l10n = AppLocalizations.of(context)!;

    if (state.status == FoldersStatus.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == FoldersStatus.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.unableToLoadFolders('${state.loadError}')),
            const SizedBox(height: 12),
            TextButton(
              onPressed: context.read<ConditionsCubit>().load,
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.folders, style: Styles.H1),
          Text(l10n.oneFolderPerCondition),
          const SizedBox(height: 24),
          if (state.folders.isEmpty) ...[
            Text(
              l10n.noFoldersYet,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
          ],
          for (final folder in state.folders) _folderCard(context, folder),
          _newFolderButton(context),
        ],
      ),
    );
  }

  Widget _folderCard(BuildContext context, Folder folder) {
    final l10n = AppLocalizations.of(context)!;
    final side = BorderSide(color: Colors.grey[300]!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 128,
          height: 16,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: _radius),
            border: Border(top: side, right: side, left: side),
          ),
        ),
        GestureDetector(
          onTap: () => _openFolder(context, folder),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topRight: _radius,
                bottomLeft: _radius,
                bottomRight: _radius,
              ),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _folderHeader(context, folder),
                const SizedBox(height: 16),
                _dashed(
                  path: (size) => Path()..lineTo(size.width, 0),
                  dashes: const [6, 3],
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Row(
                      spacing: 16,
                      children: [
                        _count(folder.visitsCount, l10n.visits),
                        _count(folder.documentsCount, l10n.documents),
                        _count(folder.treatmentsCount, l10n.treatments),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _folderHeader(BuildContext context, Folder folder) {
    final l10n = AppLocalizations.of(context)!;
    final year = DateFormat('yyyy').format(folder.followedSince);

    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: HelodermaColors.bgPink,
          child: svgIcon(folder.icon),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(folder.title, style: Styles.H2),
              Text(
                l10n.followedSince(year),
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: l10n.deleteFolder,
          onPressed: () => _confirmDelete(context, folder),
          icon: Icon(
            Icons.delete_outline,
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      ],
    );
  }

  Widget _count(int value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$value', style: Styles.H2),
        Text(label),
      ],
    );
  }

  Widget _dashed({
    required Path Function(Size size) path,
    required Widget child,
    List<double> dashes = const [4, 4],
  }) {
    return DottedBorder(
      options: CustomPathDottedBorderOptions(
        customPath: path,
        color: Colors.grey[300]!,
        strokeWidth: 1,
        dashPattern: dashes,
      ),
      child: child,
    );
  }

  Widget _newFolderButton(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _dashed(
          path: _tabPath,
          child: const SizedBox(width: 128, height: 16),
        ),
        _dashed(
          path: _bodyPath,
          child: InkWell(
            onTap: () => _openNewFolder(context),
            borderRadius: const BorderRadius.only(
              topRight: _radius,
              bottomLeft: _radius,
              bottomRight: _radius,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  svgIcon('assets/ui/plus-gray.svg', size: 12),
                  const SizedBox(width: 8),
                  Text(
                    l10n.newFolder,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Path _tabPath(Size size) {
    return Path()
      ..moveTo(0, size.height)
      ..lineTo(0, 12)
      ..quadraticBezierTo(0, 0, 12, 0)
      ..lineTo(size.width - 12, 0)
      ..quadraticBezierTo(size.width, 0, size.width, 12)
      ..lineTo(size.width, size.height);
  }

  Path _bodyPath(Size size) {
    return Path()
      ..lineTo(size.width - 12, 0)
      ..quadraticBezierTo(size.width, 0, size.width, 12)
      ..lineTo(size.width, size.height - 12)
      ..quadraticBezierTo(size.width, size.height, size.width - 12, size.height)
      ..lineTo(12, size.height)
      ..quadraticBezierTo(0, size.height, 0, size.height - 12)
      ..close();
  }

  Future<void> _openNewFolder(BuildContext context) async {
    final cubit = context.read<ConditionsCubit>()..resetForm();
    await _push(context, cubit, 'new_folder', const NewFolderScreen());
  }

  Future<void> _openFolder(BuildContext context, Folder folder) async {
    final cubit = context.read<ConditionsCubit>()..openFolder(folder.id);
    final screen = FolderScreen(
      conditionId: folder.id,
      conditionName: folder.title,
      conditionIcon: folder.icon,
    );
    await _push(context, cubit, 'condition_folder', screen);
  }

  Future<void> _push(
    BuildContext context,
    ConditionsCubit cubit,
    String name,
    Widget screen,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        settings: RouteSettings(name: name),
        builder: (_) => BlocProvider.value(value: cubit, child: screen),
      ),
    );
    if (!cubit.isClosed) await cubit.load(showLoading: false);
  }

  Future<void> _confirmDelete(BuildContext context, Folder folder) async {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<ConditionsCubit>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteFolderQst),
        content: Text(l10n.deleteFolderConfirm(folder.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              l10n.delete,
              style: TextStyle(
                color: Theme.of(dialogContext).colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) await cubit.deleteFolder(folder.id);
  }

  void _showDeleteResult(BuildContext context, ConditionsState state) {
    final l10n = AppLocalizations.of(context)!;
    final message = switch (state.deleteResult!) {
      DeleteResult.success => l10n.folderAndRecsDel,
      DeleteResult.filesFailed => l10n.folderDelBut('${state.errorDetails}'),
      DeleteResult.failure => l10n.unableDel('${state.errorDetails}'),
    };
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}