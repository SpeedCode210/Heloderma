import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:share_plus/share_plus.dart';
import 'package:social_sender_whatsapp/social_sender_whatsapp.dart';
import 'package:heloderma/features/conditions/data/conditions_db.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:heloderma/features/documents/data/document_db.dart';
import 'package:heloderma/features/visits/data/visit_db.dart';
import 'package:heloderma/features/profile/data/profile_db.dart';
import 'package:heloderma/features/summary/logic/pdf_generator.dart';
import 'package:heloderma/features/treatments/data/treatment_db.dart';
import 'package:heloderma/features/treatments/data/treatment_dose_db.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart';

class SummaryCubit extends Cubit<Map<String, dynamic>> {
  final ProfileDB _profileDB = ProfileDB.instance;
  final ConditionDB _conditionDB = ConditionDB.instance;
  final _treatmentDB = TreatmentDB.instance;
  final _doseDB = TreatmentDoseDB.instance;
  Document? _pdf;

  SummaryCubit() : super({'state': 'ready'});

  Future<void> generateSummary(
    List<int> folders,
    bool includeTreatments,
    AppLocalizations l10n,
  ) async {
    emit({'state': 'generating'});
    try {
      final profile = await _profileDB.getProfile();
      final where =
          'condition_id IN (${List.filled(folders.length, '?').join(',')})';
      final visits = folders.isEmpty
          ? <Map<String, dynamic>>[]
          : await VisitDB.instance.getRecords(
              where: where,
              whereArgs: folders,
              orderBy: 'visited_at DESC',
            );
      final documents = folders.isEmpty
          ? <Map<String, dynamic>>[]
          : await DocumentDB.instance.getRecords(
              where: where,
              whereArgs: folders,
              orderBy: 'document_date DESC, id DESC',
            );
      final conditions = [
        for (final condition in await _conditionDB.getWithCounts())
          if (folders.contains(condition['id']))
            {
              ...condition,
              'visits': visits
                  .where((v) => v['condition_id'] == condition['id'])
                  .toList(),
              'documents': documents
                  .where((d) => d['condition_id'] == condition['id'])
                  .toList(),
            },
      ];
      var treatments = includeTreatments
          ? await _treatmentDB.getWithCondition()
          : <Map<String, dynamic>>[];
      treatments = [...treatments];

      for (int i = 0; i < treatments.length; i++) {
        final treatmentId = treatments[i]['id'] as int?;
        if (treatmentId != null) {
          final doses = await _doseDB.getByTreatment(treatmentId);
          treatments[i] = {...treatments[i], 'doses': doses};
        }
      }

      _pdf = await makePdf(
        profile!,
        folders,
        includeTreatments,
        conditions,
        treatments,
        l10n,
      );

      final output = await getTemporaryDirectory();
      final file = File("${output.path}/report.pdf");
      await file.writeAsBytes(await _pdf!.save());

      emit({'state': 'generated', 'pdfSize': await file.length()});
    } catch (e) {
      emit({'state': 'error', 'message': e.toString()});
    }
  }

  Future<bool> emailToDoctor() async {
    try {
      final output = await getTemporaryDirectory();
      final result = await FlutterEmailSender.send(
        Email(
          subject: 'Medical summary',
          body: 'Please find my medical summary attached, made with Heloderma!',
          attachmentPaths: ['${output.path}/report.pdf'],
        ),
      );
      return result != EmailSendResult.cancelled;
    } catch (e) {
      emit({'state': 'error', 'message': e.toString()});
      return false;
    }
  }

  Future<bool> sendOnWhatsApp() async {
    if (!Platform.isAndroid) return _sharePdf();
    try {
      final output = await getTemporaryDirectory();
      return await SocialSenderWhatsapp.instance.send(
        files: ['${output.path}/report.pdf'],
      );
    } catch (e) {
      emit({'state': 'error', 'message': e.toString()});
      return false;
    }
  }

  Future<bool> shareOther() => _sharePdf();

  Future<bool> _sharePdf() async {
    try {
      final output = await getTemporaryDirectory();
      final result = await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile('${output.path}/report.pdf', mimeType: 'application/pdf'),
          ],
          fileNameOverrides: ['heloderma-summary.pdf'],
        ),
      );
      return result.status == ShareResultStatus.success;
    } catch (e) {
      emit({'state': 'error', 'message': e.toString()});
      return false;
    }
  }

  Future<bool> saveOnPhone() async {
    try {
      final output = await getTemporaryDirectory();
      final saved = await FilePicker.saveFile(
        fileName: 'heloderma-summary.pdf',
        bytes: await File('${output.path}/report.pdf').readAsBytes(),
        mimeType: 'application/pdf',
      );
      return saved != null;
    } catch (e) {
      emit({'state': 'error', 'message': e.toString()});
      return false;
    }
  }

  Future<void> openPdf() async {
    final output = await getTemporaryDirectory();
    await OpenFilex.open("${output.path}/report.pdf");
  }
}
