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
  String get noUpcomingAppointment => 'لا توجد مواعيد قادمة';

  @override
  String nextDose(Object time) {
    return 'الجرعة القادمة: $time';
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
  String get noFoldersYet => 'لا توجد ملفات بعد';

  @override
  String followedSince(String year) {
    return 'متابعة منذ $year';
  }

  @override
  String unableToLoadFolders(Object error) {
    return 'تعذر تحميل الملفات: $error';
  }

  @override
  String get visitsCount => 'زيارات';

  @override
  String get deleteFolderQst => 'حذف الملف؟';

  @override
  String get deleteFolder => 'حذف الملف';

  @override
  String get delete => 'حذف';

  @override
  String get cancel => 'إلغاء';

  @override
  String get visits => 'الزيارات';

  @override
  String get treatments => 'العلاجات';

  @override
  String get documents => 'الوثائق';

  @override
  String get egAsthma => 'مثال: الربو';

  @override
  String eg(Object example) {
    return 'مثال: $example';
  }

  @override
  String get plzEnterCond => 'يرجى إدخال اسم الحالة الصحية.';

  @override
  String get enterValidFollowedSinceYear => 'يرجى إدخال سنة متابعة صحيحة.';

  @override
  String get folderForConditionExists => 'يوجد ملف لهذه الحالة الصحية بالفعل.';

  @override
  String unableSaveFldr(Object error) {
    return 'تعذر حفظ الملف: $error';
  }

  @override
  String get savingThreePoints => 'جارٍ الحفظ...';

  @override
  String unavSugg(Object error) {
    return 'الاقتراحات غير متاحة: $error';
  }

  @override
  String deleteFolderConfirm(Object name) {
    return 'حذف $name وجميع زياراته ووثائقه وعلاجاته ومواعيده؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get folderAndRecsDel => 'تم حذف الملف والسجلات المرتبطة به.';

  @override
  String folderDelBut(Object failedFiles) {
    return 'تم حذف الملف، ولكن تعذر حذف أحد الملفات المرفقة: $failedFiles';
  }

  @override
  String unableDel(Object error) {
    return 'تعذر حذف الملف: $error';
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
  String get retry => 'إعادة المحاولة';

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
  String get appointmentNotSaved => 'لم يتم حفظ هذا الموعد.';

  @override
  String get deleteAppointmentConfirm => 'حذف الموعد؟';

  @override
  String get attachPDF => 'إرفاق ملف PDF';

  @override
  String get editAppointment => 'تعديل الموعد';

  @override
  String get conditionOptional => 'الحالة الصحية (اختياري)';

  @override
  String get editTreatment => 'تعديل العلاج';

  @override
  String get deleteTreatment => 'حذف العلاج';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get timeExample => 'مثال: 8:00 ص';

  @override
  String get noEndDate => 'علاج مدى الحياة (بدون تاريخ انتهاء)';

  @override
  String get reminders => 'التذكيرات';

  @override
  String get previousDays => 'الأيام السابقة';

  @override
  String get selectSex => 'اختر';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get createProfile => 'إنشاء ملف شخصي';

  @override
  String get profilePhoto => 'صورة الملف الشخصي';

  @override
  String get choosePhoto => 'اختيار صورة';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get birthDate => 'تاريخ الميلاد';

  @override
  String get selectBirthDate => 'اختر تاريخ ميلادك';

  @override
  String get sexLabel => 'الجنس';

  @override
  String get leaveNoEndDate => 'اترك تاريخ الانتهاء فارغاً لعلاج مدى الحياة.';

  @override
  String get treatmentEnded => 'انتهى العلاج';

  @override
  String get noDoseToday => 'لا توجد جرعة اليوم';

  @override
  String noDoseTodayNext(String date) {
    return 'لا توجد جرعة اليوم · التالية: $date';
  }

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get markAsMissed => 'تسجيل كفائتة';

  @override
  String get choosePdfFile => 'اختر ملف PDF';

  @override
  String get plzEnterMedication => 'يرجى إدخال اسم الدواء.';

  @override
  String get plzEnterDoseNumber => 'يرجى إدخال الجرعة كرقم (بالملغ).';

  @override
  String get plzSelectFrequency => 'يرجى اختيار تكرار العلاج.';

  @override
  String get plzSelectStartDate => 'يرجى اختيار تاريخ البداية.';

  @override
  String get addAtLeastOneTime => 'أضف وقتاً واحداً على الأقل.';

  @override
  String get endDateAfterStart =>
      'يجب أن يكون تاريخ الانتهاء بعد تاريخ البداية.';

  @override
  String get noFolderCondition => 'هذا الملف لا يحتوي على حالة صحية.';

  @override
  String get deleteTreatmentQst => 'حذف العلاج؟';

  @override
  String deleteTreatmentConfirm(String name) {
    return 'حذف $name؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get egEveryDay => 'مثال: كل يوم';

  @override
  String get selectStartDate => 'اختر تاريخ البداية';

  @override
  String get periodEveryDay => 'كل يوم';

  @override
  String get periodEvery2Days => 'كل يومين';

  @override
  String get periodEvery3Days => 'كل 3 أيام';

  @override
  String get periodOnceAWeek => 'مرة في الأسبوع';

  @override
  String get periodEvery2Weeks => 'كل أسبوعين';

  @override
  String get periodOnceAMonth => 'مرة في الشهر';

  @override
  String get plzEnterDoctor => 'يرجى إدخال اسم الطبيب.';

  @override
  String unableLoadConditions(Object error) {
    return 'تعذر تحميل الحالات الصحية: $error';
  }

  @override
  String get noConditionFolders => 'لا توجد ملفات للحالات الصحية';

  @override
  String get selectCondition => 'اختر حالة صحية';

  @override
  String unableChoosePhoto(Object error) {
    return 'تعذر اختيار الصورة: $error';
  }

  @override
  String get plzEnterName => 'يرجى إدخال اسمك.';

  @override
  String get plzEnterValidWeight => 'يرجى إدخال وزن صحيح.';

  @override
  String get plzEnterValidHeight => 'يرجى إدخال طول صحيح.';

  @override
  String unableSaveProfile(Object error) {
    return 'تعذر حفظ الملف الشخصي: $error';
  }

  @override
  String get nameLabel => 'الاسم';

  @override
  String get weightKg => 'الوزن (كغ)';

  @override
  String get heightCm => 'الطول (سم)';

  @override
  String get sexFemale => 'أنثى';

  @override
  String get sexMale => 'ذكر';

  @override
  String get updatePersonalInfo => 'تحديث معلوماتك الشخصية';

  @override
  String get allergiesHint => 'مثال: البنسلين، الفول السوداني';

  @override
  String visitsDocsCount(int visits, int documents) {
    return '$visits زيارة · $documents وثيقة';
  }

  @override
  String medicationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أدوية',
      one: 'دواء واحد',
    );
    return '$_temp0';
  }

  @override
  String get genericError => 'حدث خطأ.';

  @override
  String errorLoadingConditions(Object error) {
    return 'خطأ في تحميل الحالات الصحية: $error';
  }

  @override
  String pagesSize(int pages, String size) {
    return '$pages صفحة · $size';
  }

  @override
  String get somethingWentWrong => 'حدث خطأ ما.';

  @override
  String get reportSaved => 'تم حفظ التقرير بنجاح.';

  @override
  String get pdfMedicalSummary => 'ملخص طبي';

  @override
  String get pdfMadeWith => 'صُنع باستخدام هيلوديرما';

  @override
  String get pdfConditions => 'الحالات الصحية';

  @override
  String get pdfNA => 'غير متوفر';

  @override
  String get pdfInvalidDate => 'تاريخ غير صالح';

  @override
  String get pdfUntitled => 'بدون عنوان';

  @override
  String get pdfNoVisits => 'لا توجد زيارات.';

  @override
  String get pdfNoDocuments => 'لا توجد وثائق.';

  @override
  String pdfTakenFor(String condition) {
    return 'يُؤخذ لعلاج $condition';
  }

  @override
  String pdfSchedule(String frequency, String times, String start) {
    return '$frequency عند $times منذ $start';
  }

  @override
  String pdfScheduleUntil(
    String frequency,
    String times,
    String start,
    String end,
  ) {
    return '$frequency عند $times منذ $start حتى $end';
  }

  @override
  String get visitAdded => 'تمت إضافة الزيارة';

  @override
  String get treatmentAdded => 'تمت إضافة العلاج';

  @override
  String get treatmentUpdated => 'تم تعديل العلاج';

  @override
  String get treatmentDeleted => 'تم حذف العلاج';

  @override
  String get appointmentAdded => 'تمت إضافة الموعد';

  @override
  String get appointmentUpdated => 'تم تعديل الموعد';

  @override
  String get appointmentDeleted => 'تم حذف الموعد';

  @override
  String get plzEnterTitle => 'يرجى إدخال عنوان.';

  @override
  String get plzAttachFile => 'يرجى إرفاق ملف.';

  @override
  String get documentAdded => 'تمت إضافة الوثيقة';

  @override
  String get documentDeleted => 'تم حذف الوثيقة';

  @override
  String get fileNotFound => 'الملف غير موجود';

  @override
  String get couldNotOpenFile => 'تعذر فتح الملف';

  @override
  String get noDocumentsYet => 'لا توجد وثائق بعد';

  @override
  String get deleteDocumentQst => 'حذف الوثيقة؟';

  @override
  String get unableLoadTreatments => 'تعذر تحميل العلاجات';

  @override
  String get unableLoadProfile => 'تعذر تحميل ملفك الشخصي';

  @override
  String get tryAgain => 'يرجى المحاولة مرة أخرى.';

  @override
  String get createYourProfile => 'أنشئ ملفك الشخصي';

  @override
  String get personalizeProfileSub => 'أضف معلوماتك الشخصية لتخصيص هيلوديرما.';

  @override
  String get personalInfo => 'معلومات شخصية';

  @override
  String get noVisitsYet => 'لا توجد زيارات بعد';

  @override
  String get noTreatmentsYet => 'لا توجد علاجات بعد';

  @override
  String get onLabel => 'مفعّل';

  @override
  String get offLabel => 'غير مفعّل';

  @override
  String get edit => 'تعديل';

  @override
  String get folderNotFound => 'هذا الملف لم يعد موجودًا.';

  @override
  String get emailSubject => 'الملخص الطبي';

  @override
  String get emailBody =>
      'يرجى الاطلاع على ملخصي الطبي المرفق، تم إنشاؤه بتطبيق هيلوديرما!';

  @override
  String deleteDocumentConfirm(String name) {
    return 'حذف $name؟ لا يمكن التراجع عن هذا الإجراء.';
  }
}
