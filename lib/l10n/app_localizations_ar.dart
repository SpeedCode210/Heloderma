// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'هيلوديرما';

  @override
  String hello(String name) {
    return 'مرحباً $name';
  }

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navFolders => 'الملفات';

  @override
  String get navTreatments => 'العلاجات';

  @override
  String get navCalendar => 'المواعيد';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get noUpcomingAppointment => 'No upcoming appointments';

  @override
  String nextDose(Object time) {
    return 'الجرعة القادمة  : $time';
  }

  @override
  String get markAsTaken => 'تم أخذ الجرعة';

  @override
  String todayProgress(int done, int total) {
    return 'اليوم - $done من $total';
  }

  @override
  String get appointments => 'المواعيد الطبية';

  @override
  String get folders => 'الملفات الطبية';

  @override
  String get oneFolderPerCondition => 'ملف واحد لكل حالة صحية';

  @override
  String get noFoldersYet => 'No folders yet';

  @override
  String followedSince(String year) {
    return 'متابعة منذ $year';
  }

  @override
  String unableToLoadFolders(Object error) {
    return 'Unable to load folders: $error';
  }

  @override
  String get visitsCount => 'زيارات';

  @override
  String get deleteFolderQst => 'Delete folder?';

  @override
  String get deleteFolder => 'Delete folder';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get visits => 'Visits';

  @override
  String get treatments => 'Treatments';

  @override
  String get documents => 'Documents';

  @override
  String get egAsthma => 'e.g. Asthma';

  @override
  String eg(Object example) {
    return 'e.g. $example';
  }

  @override
  String get plzEnterCond => 'Please enter a condition name.';

  @override
  String get enterValidFollowedSinceYear =>
      'Enter a valid followed-since year.';

  @override
  String get folderForConditionExists =>
      'A folder for this condition already exists.';

  @override
  String unableSaveFldr(Object error) {
    return 'Unable to save folder: $error';
  }

  @override
  String get savingThreePoints => 'Saving...';

  @override
  String unavSugg(Object error) {
    return 'Suggestions unavailable : $error';
  }

  @override
  String deleteFolderConfirm(Object name) {
    return 'Delete $name and all its visits, documents, treatments, and appointments? This cannot be undone.';
  }

  @override
  String get folderAndRecsDel => 'Folder and associated records deleted.';

  @override
  String folderDelBut(Object failedFiles) {
    return 'Folder deleted, but a document file could not be removed: $failedFiles';
  }

  @override
  String unableDel(Object error) {
    return 'Unable to delete folder: $error';
  }

  @override
  String get documentsCount => 'وثائق';

  @override
  String get treatmentsCount => 'علاجات';

  @override
  String get newFolder => 'ملف جديد';

  @override
  String get conditionName => 'اسم الحالة الصحية';

  @override
  String get suggestions => 'اقتراحات';

  @override
  String get icon => 'الأيقونة';

  @override
  String get retry => 'Retry';

  @override
  String get saveFolder => 'حفظ الملف';

  @override
  String get visitTab => 'الزيارات';

  @override
  String get documentTab => 'الوثائق';

  @override
  String get treatmentTab => 'العلاجات';

  @override
  String get addVisit => 'إضافة زيارة';

  @override
  String get addDocument => 'إضافة وثيقة';

  @override
  String get addTreatment => 'إضافة علاج';

  @override
  String get doctor => 'الطبيب';

  @override
  String get specialty => 'التخصص';

  @override
  String get date => 'التاريخ';

  @override
  String get time => 'الوقت';

  @override
  String get place => 'المكان';

  @override
  String get condition => 'الحالة الصحية';

  @override
  String get notes => 'ملاحظات';

  @override
  String get notesHint => 'النتائج، النصائح، تعديلات العلاج...';

  @override
  String get attachDocument => 'إرفاق وثيقة';

  @override
  String get scanOrChooseFile => 'مسح ضوئي أو اختيار ملف';

  @override
  String get saveVisit => 'حفظ الزيارة';

  @override
  String get title => 'العنوان';

  @override
  String get saveDocument => 'حفظ الوثيقة';

  @override
  String get remindersByCondition => 'تذكيرات حسب الحالة';

  @override
  String get medication => 'الدواء';

  @override
  String get dose => 'الجرعة';

  @override
  String get frequency => 'التكرار';

  @override
  String get times => 'الأوقات';

  @override
  String get add => 'إضافة';

  @override
  String get start => 'البداية';

  @override
  String get end => 'النهاية';

  @override
  String get ongoing => 'مستمر';

  @override
  String get remindAtEachTime => 'تذكيري في كل موعد';

  @override
  String get saveTreatment => 'حفظ العلاج';

  @override
  String get calendar => 'التقويم';

  @override
  String get upcoming => 'المواعيد القادمة';

  @override
  String get addAppointment => 'إضافة موعد';

  @override
  String get remind24h => 'تذكيري قبل 24 ساعة';

  @override
  String get remind1h => 'تذكيري قبل ساعة واحدة';

  @override
  String get saveAppointment => 'حفظ الموعد';

  @override
  String yearsOld(int age) {
    return '$age سنة';
  }

  @override
  String get height => 'الطول';

  @override
  String get weight => 'الوزن';

  @override
  String get bloodType => 'فصيلة الدم';

  @override
  String get allergies => 'الحساسية';

  @override
  String get emergencyContact => 'جهة اتصال الطوارئ';

  @override
  String get options => 'الإعدادات';

  @override
  String get summary => 'الملخص الطبي';

  @override
  String get summarySubtitle => 'ملف PDF لمشاركته مع طبيبك';

  @override
  String get summaryTitle => 'ملخص لطبيبك';

  @override
  String get summaryHeaderSub => 'ملف PDF واحد مقروء في أي مكان';

  @override
  String get include => 'تضمين';

  @override
  String get currentTreatments => 'العلاجات الحالية';

  @override
  String get generatePdf => 'إنشاء ملف PDF';

  @override
  String get nothingSentNote => 'لن يتم إرسال أي شيء حتى تقوم بمشاركته.';

  @override
  String get shareSummary => 'مشاركة الملخص';

  @override
  String get emailDoctor => 'إرسال بالبريد الإلكتروني للطبيب';

  @override
  String get sendWhatsapp => 'إرسال عبر واتساب';

  @override
  String get saveOnPhone => 'حفظ على الهاتف';

  @override
  String get other => 'أخرى';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get language => 'اللغة';

  @override
  String get languageSubtitle => 'اختر لغة التطبيق';

  @override
  String get english => 'English';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get markAsMissed => 'Mark as missed';
}
