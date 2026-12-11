import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/services/file_storage_service.dart';
import 'package:heloderma/features/conditions/presentation/screens/new_folder.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:dotted_border/dotted_border.dart';
import 'package:heloderma/features/conditions/presentation/screens/folder_screen.dart';
import 'package:heloderma/features/appointments/logic/appointment_cubit.dart';
import 'package:heloderma/features/documents/logic/document_cubit.dart';
import 'package:heloderma/features/treatments/logic/treatment_cubit.dart';
import 'package:heloderma/features/visits/logic/visit_cubit.dart';

import 'package:heloderma/core/constants/icons.dart';

import '../../data/conditions_db.dart';

class FoldersPage extends StatefulWidget {
  const FoldersPage({super.key});

  @override
  State<FoldersPage> createState() => _FoldersPageState();
}

class _FoldersPageState extends State<FoldersPage> {
  late Future<List<Map<String, dynamic>>> _foldersFuture;

  @override
  void initState() {
    super.initState();
    _foldersFuture = ConditionDB.instance.getWithCounts();
  }

  Future<void> _openNewFolder() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'new_folder'),
        builder: (_) => const NewFolderScreen(),
      ),
    );
    if (created == true && mounted) {
      setState(() {
        _foldersFuture = ConditionDB.instance.getWithCounts();
      });
    }
  }

  Future<void> _openFolder(Map<String, dynamic> folder) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'condition_folder'),
        builder: (_) => FolderScreen(
          conditionId: folder['id'] as int,
          conditionName: folder['title'] as String,
          conditionIcon: folder['icon'] as String?,
        ),
      ),
    );
    if (mounted) {
      setState(() {
        _foldersFuture = ConditionDB.instance.getWithCounts();
      });
    }
  }

  Future<void> _deleteFolder(Map<String, dynamic> folder, AppLocalizations l10n) async {
    final conditionId = folder['id'] as int;
    final name = folder['title'] as String;
    final appointmentCubit = context.read<AppointmentCubit>();
    final documentCubit = context.read<DocumentCubit>();
    final treatmentCubit = context.read<TreatmentCubit>();
    final visitCubit = context.read<VisitCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteFolderQst),
        content: Text(
          l10n.deleteFolderConfirm(name),
        ),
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
    if (confirmed != true || !mounted) return;

    try {
      final filePaths = await ConditionDB.instance.deleteFolderAndRecords(
        conditionId,
      );
      final failedFiles = <Object>[];
      for (final path in filePaths) {
        try {
          await FileStorageService.instance.delete(path);
        } catch (error) {
          failedFiles.add(error);
        }
      }

      await Future.wait([
        appointmentCubit.load(showLoading: false),
        documentCubit.load(showLoading: false),
        treatmentCubit.load(showLoading: false),
        visitCubit.load(showLoading: false),
      ]);
      if (!mounted) return;

      setState(() {
        _foldersFuture = ConditionDB.instance.getWithCounts();
      });
      final message = failedFiles.isEmpty
          ? l10n.folderAndRecsDel
          : l10n.folderDelBut(failedFiles.first);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.unableDel(error.toString()))),
      );
    }
  }

  Widget _folderWidget(Map<String, dynamic> info, BuildContext context, AppLocalizations l10n) {
    final name = info['title'] as String;
    final iconName = info['icon'] as String?;
    final followedSince =
        DateTime.tryParse(info['followed_since'] as String? ?? '') ??
        DateTime.parse(info['created_at'] as String);

    return Column(
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                border: Border(
                  top: BorderSide(width: 1, color: Colors.grey[300]!),
                  right: BorderSide(width: 1, color: Colors.grey[300]!),
                  left: BorderSide(width: 1, color: Colors.grey[300]!),
                ),
              ),
              child: SizedBox(height: 16, width: 128),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => _openFolder(info),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              border: Border.all(width: 1, color: Colors.grey[300]!),
            ),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      // APRÈS
                      Container(
                        decoration: BoxDecoration(
                          color: HelodermaColors.bgPink,
                          borderRadius: BorderRadius.circular(1000),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: svgIcon(
                            iconName == null || iconName.isEmpty
                                ? 'assets/conditions/heart.svg'
                                : iconName,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, style: Styles.H2),
                            Text(
                              l10n.followedSince(DateFormat("yyyy").format(followedSince)),
                              style: TextStyle(color: Colors.grey[600]!),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.deleteFolder,
                        onPressed: () => _deleteFolder(info, l10n),
                        icon: Icon(
                          Icons.delete_outline,
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  DottedBorder(
                    options: CustomPathDottedBorderOptions(
                      customPath: (size) {
                        return Path()
                          ..moveTo(0, 0)
                          ..lineTo(size.width, 0);
                      },
                      color: Colors.grey[300]!,
                      strokeWidth: 1,
                      dashPattern: const [6, 3],
                    ),
                    child: Container(
                      padding: const EdgeInsets.only(top: 16),
                      child: Row(
                        spacing: 16,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${info['visits_count'] ?? 0}',
                                style: Styles.H2,
                                textAlign: TextAlign.start,
                              ),
                              Text(l10n.visits),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${info['documents_count'] ?? 0}',
                                style: Styles.H2,
                                textAlign: TextAlign.start,
                              ),
                              Text(l10n.documents),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${info['treatments_count'] ?? 0}',
                                style: Styles.H2,
                                textAlign: TextAlign.start,
                              ),
                              Text(l10n.treatments),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        SizedBox(height: 12),
      ],
    );
  }

  Widget _newFolderButton({required VoidCallback onTap, required AppLocalizations l10n}) {
    const double radius = 12;
    const double tabWidth = 128;
    const double tabHeight = 16;

    const bodyBorderRadius = BorderRadius.only(
      topRight: Radius.circular(radius),
      bottomLeft: Radius.circular(radius),
      bottomRight: Radius.circular(radius),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DottedBorder(
          options: CustomPathDottedBorderOptions(
            customPath: (size) {
              return Path()
                ..moveTo(0, size.height)
                ..lineTo(0, radius)
                ..quadraticBezierTo(0, 0, radius, 0)
                ..lineTo(size.width - radius, 0)
                ..quadraticBezierTo(size.width, 0, size.width, radius)
                ..lineTo(size.width, size.height);
            },
            color: Colors.grey[300]!,
            strokeWidth: 1,
            dashPattern: const [4, 4],
          ),
          child: const SizedBox(height: tabHeight, width: tabWidth),
        ),

        DottedBorder(
          options: CustomPathDottedBorderOptions(
            customPath: (size) {
              return Path()
                ..moveTo(0, 0)
                ..lineTo(size.width - radius, 0)
                ..quadraticBezierTo(size.width, 0, size.width, radius)
                ..lineTo(size.width, size.height - radius)
                ..quadraticBezierTo(
                  size.width,
                  size.height,
                  size.width - radius,
                  size.height,
                )
                ..lineTo(radius, size.height)
                ..quadraticBezierTo(0, size.height, 0, size.height - radius)
                ..close();
            },
            color: Colors.grey[300]!,
            strokeWidth: 1,
            dashPattern: const [4, 4],
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: bodyBorderRadius,
            child: Container(
              width: double.infinity,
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

  @override
  Widget build(BuildContext context) {
        final l10n = AppLocalizations.of(context)!;

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _foldersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.unableToLoadFolders(snapshot.error.toString())),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _foldersFuture = ConditionDB.instance.getWithCounts();
                    });
                  },
                  child: Text(l10n.retry),
                ),
              ],
            ),
          );
        }

        final folders = snapshot.data ?? [];
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.folders, style: Styles.H1, textAlign: TextAlign.start),
                Text(l10n.oneFolderPerCondition),
                const SizedBox(height: 24),
                if (folders.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      l10n.noFoldersYet,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                for (final folder in folders) _folderWidget(folder, context, l10n),
                _newFolderButton(onTap: _openNewFolder, l10n: l10n),
              ],
            ),
          ),
        );
      },
    );
  }
}
