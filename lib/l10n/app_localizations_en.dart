// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Heloderma';

  @override
  String hello(String name) {
    return 'Hello $name';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navFolders => 'Folders';

  @override
  String get navTreatments => 'Treatments';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navProfile => 'Profile';

  @override
  String get noUpcomingAppointment => 'No upcoming appointments';

  @override
  String nextDose(Object time) {
    return 'Next Dose : $time';
  }

  @override
  String get markAsTaken => 'Mark as taken';

  @override
  String todayProgress(int done, int total) {
    return 'Today - $done of $total';
  }

  @override
  String get appointments => 'Appointments';

  @override
  String get folders => 'Folders';

  @override
  String get oneFolderPerCondition => 'One folder per condition';

  @override
  String get noFoldersYet => 'No folders yet';

  @override
  String followedSince(String year) {
    return 'Followed since $year';
  }

  @override
  String unableToLoadFolders(Object error) {
    return 'Unable to load folders: $error';
  }

  @override
  String get visitsCount => 'visits';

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
  String get documentsCount => 'documents';

  @override
  String get treatmentsCount => 'treatments';

  @override
  String get newFolder => 'New folder';

  @override
  String get conditionName => 'Condition name';

  @override
  String get suggestions => 'Suggestions';

  @override
  String get icon => 'Icon';

  @override
  String get retry => 'Retry';

  @override
  String get saveFolder => 'Save folder';

  @override
  String get visitTab => 'Visits';

  @override
  String get documentTab => 'Documents';

  @override
  String get treatmentTab => 'Treatments';

  @override
  String get addVisit => 'Add Visit';

  @override
  String get addDocument => 'Add Document';

  @override
  String get addTreatment => 'Add Treatment';

  @override
  String get doctor => 'Doctor';

  @override
  String get specialty => 'Specialty';

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get place => 'Place';

  @override
  String get condition => 'Condition';

  @override
  String get notes => 'Notes';

  @override
  String get notesHint => 'Results, advice, changes to treatment...';

  @override
  String get attachDocument => 'Attach a document';

  @override
  String get scanOrChooseFile => 'Scan or choose a file';

  @override
  String get saveVisit => 'Save visit';

  @override
  String get title => 'Title';

  @override
  String get saveDocument => 'Save document';

  @override
  String get remindersByCondition => 'Reminders by condition';

  @override
  String get medication => 'Medication';

  @override
  String get dose => 'Dose';

  @override
  String get frequency => 'Frequency';

  @override
  String get times => 'Times';

  @override
  String get add => 'Add';

  @override
  String get start => 'Start';

  @override
  String get end => 'End';

  @override
  String get ongoing => 'Ongoing';

  @override
  String get remindAtEachTime => 'Remind me at each time';

  @override
  String get saveTreatment => 'Save treatment';

  @override
  String get calendar => 'Calendar';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get addAppointment => 'Add appointment';

  @override
  String get remind24h => 'Remind me 24 hours before';

  @override
  String get remind1h => 'Remind me 1 hour before';

  @override
  String get saveAppointment => 'Save appointment';

  @override
  String yearsOld(int age) {
    return '$age years';
  }

  @override
  String get height => 'Height';

  @override
  String get weight => 'Weight';

  @override
  String get bloodType => 'Blood type';

  @override
  String get allergies => 'Allergies';

  @override
  String get emergencyContact => 'Emergency contact';

  @override
  String get options => 'Options';

  @override
  String get summary => 'Summary';

  @override
  String get summarySubtitle => 'PDF to share with your doctor';

  @override
  String get summaryTitle => 'Summary for your doctor';

  @override
  String get summaryHeaderSub => 'One PDF, readable anywhere';

  @override
  String get include => 'Include';

  @override
  String get currentTreatments => 'Current treatments';

  @override
  String get generatePdf => 'Generate PDF';

  @override
  String get nothingSentNote => 'Nothing is sent until you share it.';

  @override
  String get shareSummary => 'Share summary';

  @override
  String get emailDoctor => 'Email to my doctor';

  @override
  String get sendWhatsapp => 'Send on WhatsApp';

  @override
  String get saveOnPhone => 'Save on this phone';

  @override
  String get other => 'Other';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get language => 'Language';

  @override
  String get languageSubtitle => 'Choose app language';

  @override
  String get english => 'English';

  @override
  String get appointmentNotSaved => 'This appointment has not been saved.';

  @override
  String get deleteAppointmentConfirm => 'Delete appointment?';

  @override
  String get attachPDF => 'Attach a PDF';

  @override
  String get editAppointment => 'Edit appointment';

  @override
  String get conditionOptional => 'Condition (optional)';

  @override
  String get editTreatment => 'Edit treatment';

  @override
  String get deleteTreatment => 'Delete treatment';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get timeExample => 'e.g. 8:00 AM';

  @override
  String get noEndDate => 'Lifetime treatment (no end date)';

  @override
  String get reminders => 'Reminders';

  @override
  String get previousDays => 'Previous days';

  @override
  String get selectSex => 'Select';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get createProfile => 'Create profile';

  @override
  String get profilePhoto => 'Profile photo';

  @override
  String get choosePhoto => 'Choose photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get birthDate => 'Birth date';

  @override
  String get selectBirthDate => 'Select your birth date';

  @override
  String get sexLabel => 'Sex';

  @override
  String get leaveNoEndDate =>
      'Leave the end date empty for a lifetime treatment (no end date).';

  @override
  String get treatmentEnded => 'Treatment ended';

  @override
  String get noDoseToday => 'No dose today';

  @override
  String noDoseTodayNext(String date) {
    return 'No dose today · next: $date';
  }

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get markAsMissed => 'Mark as missed';

  @override
  String get choosePdfFile => 'Choose a PDF file';

  @override
  String get plzEnterMedication => 'Please enter the medication name.';

  @override
  String get plzEnterDoseNumber => 'Please enter the dose as a number (in mg).';

  @override
  String get plzSelectFrequency => 'Please select the treatment frequency.';

  @override
  String get plzSelectStartDate => 'Please select a start date.';

  @override
  String get addAtLeastOneTime => 'Add at least one time.';

  @override
  String get endDateAfterStart => 'The end date must be after the start date.';

  @override
  String get noFolderCondition => 'This folder has no condition.';

  @override
  String get deleteTreatmentQst => 'Delete treatment?';

  @override
  String deleteTreatmentConfirm(String name) {
    return 'Delete $name? This cannot be undone.';
  }

  @override
  String get egEveryDay => 'e.g. Every day';

  @override
  String get selectStartDate => 'Select start date';

  @override
  String get periodEveryDay => 'Every day';

  @override
  String get periodEvery2Days => 'Every 2 days';

  @override
  String get periodEvery3Days => 'Every 3 days';

  @override
  String get periodOnceAWeek => 'Once a week';

  @override
  String get periodEvery2Weeks => 'Every 2 weeks';

  @override
  String get periodOnceAMonth => 'Once a month';

  @override
  String get plzEnterDoctor => 'Please enter the doctor name.';

  @override
  String unableLoadConditions(Object error) {
    return 'Unable to load conditions: $error';
  }

  @override
  String get noConditionFolders => 'No condition folders';

  @override
  String get selectCondition => 'Select a condition';

  @override
  String unableChoosePhoto(Object error) {
    return 'Unable to choose the photo: $error';
  }

  @override
  String get plzEnterName => 'Please enter your name.';

  @override
  String get plzEnterValidWeight => 'Please enter a valid weight.';

  @override
  String get plzEnterValidHeight => 'Please enter a valid height.';

  @override
  String unableSaveProfile(Object error) {
    return 'Unable to save the profile: $error';
  }

  @override
  String get nameLabel => 'Name';

  @override
  String get weightKg => 'Weight (kg)';

  @override
  String get heightCm => 'Height (cm)';

  @override
  String get sexFemale => 'Female';

  @override
  String get sexMale => 'Male';

  @override
  String get updatePersonalInfo => 'Update your personal information';

  @override
  String get allergiesHint => 'e.g. Penicillin, peanuts';

  @override
  String visitsDocsCount(int visits, int documents) {
    return '$visits visits · $documents documents';
  }

  @override
  String medicationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medications',
      one: '1 medication',
    );
    return '$_temp0';
  }

  @override
  String get genericError => 'An error occurred';

  @override
  String errorLoadingConditions(Object error) {
    return 'Error loading conditions: $error';
  }

  @override
  String pagesSize(int pages, String size) {
    return '$pages pages · $size';
  }

  @override
  String get somethingWentWrong => 'Something went wrong.';

  @override
  String get reportSaved => 'Report saved successfully.';

  @override
  String get pdfMedicalSummary => 'Medical Summary';

  @override
  String get pdfMadeWith => 'Made with Heloderma';

  @override
  String get pdfConditions => 'Conditions';

  @override
  String get pdfNA => 'N/A';

  @override
  String get pdfInvalidDate => 'Invalid date';

  @override
  String get pdfUntitled => 'Untitled';

  @override
  String get pdfNoVisits => 'No visits.';

  @override
  String get pdfNoDocuments => 'No documents.';

  @override
  String pdfTakenFor(String condition) {
    return 'Taken for $condition';
  }

  @override
  String pdfSchedule(String frequency, String times, String start) {
    return '$frequency at $times since $start';
  }

  @override
  String pdfScheduleUntil(
    String frequency,
    String times,
    String start,
    String end,
  ) {
    return '$frequency at $times since $start until $end';
  }

  @override
  String get visitAdded => 'Visit added';

  @override
  String get treatmentAdded => 'Treatment added';

  @override
  String get treatmentUpdated => 'Treatment updated';

  @override
  String get treatmentDeleted => 'Treatment deleted';

  @override
  String get appointmentAdded => 'Appointment added';

  @override
  String get appointmentUpdated => 'Appointment updated';

  @override
  String get appointmentDeleted => 'Appointment deleted';

  @override
  String get plzEnterTitle => 'Please enter a title.';

  @override
  String get plzAttachFile => 'Please attach a file.';

  @override
  String get documentAdded => 'Document added';

  @override
  String get documentDeleted => 'Document deleted';

  @override
  String get fileNotFound => 'File not found';

  @override
  String get couldNotOpenFile => 'Could not open file';

  @override
  String get noDocumentsYet => 'No documents yet';

  @override
  String get deleteDocumentQst => 'Delete document?';

  @override
  String get unableLoadTreatments => 'Unable to load treatments';

  @override
  String get unableLoadProfile => 'Unable to load your profile';

  @override
  String get tryAgain => 'Please try again.';

  @override
  String get createYourProfile => 'Create your profile';

  @override
  String get personalizeProfileSub =>
      'Add your personal information to personalize Heloderma.';

  @override
  String get personalInfo => 'Personal information';

  @override
  String get noVisitsYet => 'No visits yet';

  @override
  String get noTreatmentsYet => 'No treatments yet';

  @override
  String get onLabel => 'On';

  @override
  String get offLabel => 'Off';

  @override
  String get edit => 'Edit';

  @override
  String get folderNotFound => 'The folder no longer exists.';

  @override
  String get emailSubject => 'Medical summary';

  @override
  String get emailBody =>
      'Please find my medical summary attached, made with Heloderma!';

  @override
  String deleteDocumentConfirm(String name) {
    return 'Delete $name? This cannot be undone.';
  }
}
