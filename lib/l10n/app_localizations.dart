import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Heloderma'**
  String get appTitle;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}'**
  String hello(String name);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get navFolders;

  /// No description provided for @navTreatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get navTreatments;

  /// No description provided for @navCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get navCalendar;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @noUpcomingAppointment.
  ///
  /// In en, this message translates to:
  /// **'No upcoming appointments'**
  String get noUpcomingAppointment;

  /// No description provided for @nextDose.
  ///
  /// In en, this message translates to:
  /// **'Next Dose : {time}'**
  String nextDose(Object time);

  /// No description provided for @markAsTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark as taken'**
  String get markAsTaken;

  /// No description provided for @todayProgress.
  ///
  /// In en, this message translates to:
  /// **'Today - {done} of {total}'**
  String todayProgress(int done, int total);

  /// No description provided for @appointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get appointments;

  /// No description provided for @folders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get folders;

  /// No description provided for @oneFolderPerCondition.
  ///
  /// In en, this message translates to:
  /// **'One folder per condition'**
  String get oneFolderPerCondition;

  /// No description provided for @noFoldersYet.
  ///
  /// In en, this message translates to:
  /// **'No folders yet'**
  String get noFoldersYet;

  /// No description provided for @followedSince.
  ///
  /// In en, this message translates to:
  /// **'Followed since {year}'**
  String followedSince(String year);

  /// No description provided for @unableToLoadFolders.
  ///
  /// In en, this message translates to:
  /// **'Unable to load folders: {error}'**
  String unableToLoadFolders(Object error);

  /// No description provided for @visitsCount.
  ///
  /// In en, this message translates to:
  /// **'visits'**
  String get visitsCount;

  /// No description provided for @deleteFolderQst.
  ///
  /// In en, this message translates to:
  /// **'Delete folder?'**
  String get deleteFolderQst;

  /// No description provided for @deleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get deleteFolder;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @visits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visits;

  /// No description provided for @treatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get treatments;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @egAsthma.
  ///
  /// In en, this message translates to:
  /// **'e.g. Asthma'**
  String get egAsthma;

  /// No description provided for @eg.
  ///
  /// In en, this message translates to:
  /// **'e.g. {example}'**
  String eg(Object example);

  /// No description provided for @plzEnterCond.
  ///
  /// In en, this message translates to:
  /// **'Please enter a condition name.'**
  String get plzEnterCond;

  /// No description provided for @enterValidFollowedSinceYear.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid followed-since year.'**
  String get enterValidFollowedSinceYear;

  /// No description provided for @folderForConditionExists.
  ///
  /// In en, this message translates to:
  /// **'A folder for this condition already exists.'**
  String get folderForConditionExists;

  /// No description provided for @unableSaveFldr.
  ///
  /// In en, this message translates to:
  /// **'Unable to save folder: {error}'**
  String unableSaveFldr(Object error);

  /// No description provided for @savingThreePoints.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get savingThreePoints;

  /// No description provided for @unavSugg.
  ///
  /// In en, this message translates to:
  /// **'Suggestions unavailable : {error}'**
  String unavSugg(Object error);

  /// No description provided for @deleteFolderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {name} and all its visits, documents, treatments, and appointments? This cannot be undone.'**
  String deleteFolderConfirm(Object name);

  /// No description provided for @folderAndRecsDel.
  ///
  /// In en, this message translates to:
  /// **'Folder and associated records deleted.'**
  String get folderAndRecsDel;

  /// No description provided for @folderDelBut.
  ///
  /// In en, this message translates to:
  /// **'Folder deleted, but a document file could not be removed: {failedFiles}'**
  String folderDelBut(Object failedFiles);

  /// No description provided for @unableDel.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete folder: {error}'**
  String unableDel(Object error);

  /// No description provided for @documentsCount.
  ///
  /// In en, this message translates to:
  /// **'documents'**
  String get documentsCount;

  /// No description provided for @treatmentsCount.
  ///
  /// In en, this message translates to:
  /// **'treatments'**
  String get treatmentsCount;

  /// No description provided for @newFolder.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get newFolder;

  /// No description provided for @conditionName.
  ///
  /// In en, this message translates to:
  /// **'Condition name'**
  String get conditionName;

  /// No description provided for @suggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestions;

  /// No description provided for @icon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get icon;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @saveFolder.
  ///
  /// In en, this message translates to:
  /// **'Save folder'**
  String get saveFolder;

  /// No description provided for @visitTab.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visitTab;

  /// No description provided for @documentTab.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documentTab;

  /// No description provided for @treatmentTab.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get treatmentTab;

  /// No description provided for @addVisit.
  ///
  /// In en, this message translates to:
  /// **'Add Visit'**
  String get addVisit;

  /// No description provided for @addDocument.
  ///
  /// In en, this message translates to:
  /// **'Add Document'**
  String get addDocument;

  /// No description provided for @addTreatment.
  ///
  /// In en, this message translates to:
  /// **'Add Treatment'**
  String get addTreatment;

  /// No description provided for @doctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get doctor;

  /// No description provided for @specialty.
  ///
  /// In en, this message translates to:
  /// **'Specialty'**
  String get specialty;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @place.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get place;

  /// No description provided for @condition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get condition;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Results, advice, changes to treatment...'**
  String get notesHint;

  /// No description provided for @attachDocument.
  ///
  /// In en, this message translates to:
  /// **'Attach a document'**
  String get attachDocument;

  /// No description provided for @scanOrChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Scan or choose a file'**
  String get scanOrChooseFile;

  /// No description provided for @saveVisit.
  ///
  /// In en, this message translates to:
  /// **'Save visit'**
  String get saveVisit;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @saveDocument.
  ///
  /// In en, this message translates to:
  /// **'Save document'**
  String get saveDocument;

  /// No description provided for @remindersByCondition.
  ///
  /// In en, this message translates to:
  /// **'Reminders by condition'**
  String get remindersByCondition;

  /// No description provided for @medication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get medication;

  /// No description provided for @dose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get dose;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @times.
  ///
  /// In en, this message translates to:
  /// **'Times'**
  String get times;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get end;

  /// No description provided for @ongoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get ongoing;

  /// No description provided for @remindAtEachTime.
  ///
  /// In en, this message translates to:
  /// **'Remind me at each time'**
  String get remindAtEachTime;

  /// No description provided for @saveTreatment.
  ///
  /// In en, this message translates to:
  /// **'Save treatment'**
  String get saveTreatment;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @addAppointment.
  ///
  /// In en, this message translates to:
  /// **'Add appointment'**
  String get addAppointment;

  /// No description provided for @remind24h.
  ///
  /// In en, this message translates to:
  /// **'Remind me 24 hours before'**
  String get remind24h;

  /// No description provided for @remind1h.
  ///
  /// In en, this message translates to:
  /// **'Remind me 1 hour before'**
  String get remind1h;

  /// No description provided for @saveAppointment.
  ///
  /// In en, this message translates to:
  /// **'Save appointment'**
  String get saveAppointment;

  /// No description provided for @yearsOld.
  ///
  /// In en, this message translates to:
  /// **'{age} years'**
  String yearsOld(int age);

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @bloodType.
  ///
  /// In en, this message translates to:
  /// **'Blood type'**
  String get bloodType;

  /// No description provided for @allergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get allergies;

  /// No description provided for @emergencyContact.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact'**
  String get emergencyContact;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @summarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'PDF to share with your doctor'**
  String get summarySubtitle;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary for your doctor'**
  String get summaryTitle;

  /// No description provided for @summaryHeaderSub.
  ///
  /// In en, this message translates to:
  /// **'One PDF, readable anywhere'**
  String get summaryHeaderSub;

  /// No description provided for @include.
  ///
  /// In en, this message translates to:
  /// **'Include'**
  String get include;

  /// No description provided for @currentTreatments.
  ///
  /// In en, this message translates to:
  /// **'Current treatments'**
  String get currentTreatments;

  /// No description provided for @generatePdf.
  ///
  /// In en, this message translates to:
  /// **'Generate PDF'**
  String get generatePdf;

  /// No description provided for @nothingSentNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing is sent until you share it.'**
  String get nothingSentNote;

  /// No description provided for @shareSummary.
  ///
  /// In en, this message translates to:
  /// **'Share summary'**
  String get shareSummary;

  /// No description provided for @emailDoctor.
  ///
  /// In en, this message translates to:
  /// **'Email to my doctor'**
  String get emailDoctor;

  /// No description provided for @sendWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Send on WhatsApp'**
  String get sendWhatsapp;

  /// No description provided for @saveOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Save on this phone'**
  String get saveOnPhone;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose app language'**
  String get languageSubtitle;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @appointmentNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This appointment has not been saved.'**
  String get appointmentNotSaved;

  /// No description provided for @deleteAppointmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete appointment?'**
  String get deleteAppointmentConfirm;

  /// No description provided for @attachPDF.
  ///
  /// In en, this message translates to:
  /// **'Attach a PDF'**
  String get attachPDF;

  /// No description provided for @editAppointment.
  ///
  /// In en, this message translates to:
  /// **'Edit appointment'**
  String get editAppointment;

  /// No description provided for @conditionOptional.
  ///
  /// In en, this message translates to:
  /// **'Condition (optional)'**
  String get conditionOptional;

  /// No description provided for @editTreatment.
  ///
  /// In en, this message translates to:
  /// **'Edit treatment'**
  String get editTreatment;

  /// No description provided for @deleteTreatment.
  ///
  /// In en, this message translates to:
  /// **'Delete treatment'**
  String get deleteTreatment;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @timeExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. 8:00 AM'**
  String get timeExample;

  /// No description provided for @noEndDate.
  ///
  /// In en, this message translates to:
  /// **'Lifetime treatment (no end date)'**
  String get noEndDate;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @previousDays.
  ///
  /// In en, this message translates to:
  /// **'Previous days'**
  String get previousDays;

  /// No description provided for @selectSex.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectSex;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @createProfile.
  ///
  /// In en, this message translates to:
  /// **'Create profile'**
  String get createProfile;

  /// No description provided for @profilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get profilePhoto;

  /// No description provided for @choosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get choosePhoto;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get birthDate;

  /// No description provided for @selectBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Select your birth date'**
  String get selectBirthDate;

  /// No description provided for @sexLabel.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sexLabel;

  /// No description provided for @leaveNoEndDate.
  ///
  /// In en, this message translates to:
  /// **'Leave the end date empty for a lifetime treatment (no end date).'**
  String get leaveNoEndDate;

  /// No description provided for @treatmentEnded.
  ///
  /// In en, this message translates to:
  /// **'Treatment ended'**
  String get treatmentEnded;

  /// No description provided for @noDoseToday.
  ///
  /// In en, this message translates to:
  /// **'No dose today'**
  String get noDoseToday;

  /// No description provided for @noDoseTodayNext.
  ///
  /// In en, this message translates to:
  /// **'No dose today · next: {date}'**
  String noDoseTodayNext(String date);

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get french;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @markAsMissed.
  ///
  /// In en, this message translates to:
  /// **'Mark as missed'**
  String get markAsMissed;

  /// No description provided for @choosePdfFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a PDF file'**
  String get choosePdfFile;

  /// No description provided for @plzEnterMedication.
  ///
  /// In en, this message translates to:
  /// **'Please enter the medication name.'**
  String get plzEnterMedication;

  /// No description provided for @plzEnterDoseNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter the dose as a number (in mg).'**
  String get plzEnterDoseNumber;

  /// No description provided for @plzSelectFrequency.
  ///
  /// In en, this message translates to:
  /// **'Please select the treatment frequency.'**
  String get plzSelectFrequency;

  /// No description provided for @plzSelectStartDate.
  ///
  /// In en, this message translates to:
  /// **'Please select a start date.'**
  String get plzSelectStartDate;

  /// No description provided for @addAtLeastOneTime.
  ///
  /// In en, this message translates to:
  /// **'Add at least one time.'**
  String get addAtLeastOneTime;

  /// No description provided for @endDateAfterStart.
  ///
  /// In en, this message translates to:
  /// **'The end date must be after the start date.'**
  String get endDateAfterStart;

  /// No description provided for @noFolderCondition.
  ///
  /// In en, this message translates to:
  /// **'This folder has no condition.'**
  String get noFolderCondition;

  /// No description provided for @deleteTreatmentQst.
  ///
  /// In en, this message translates to:
  /// **'Delete treatment?'**
  String get deleteTreatmentQst;

  /// No description provided for @deleteTreatmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}? This cannot be undone.'**
  String deleteTreatmentConfirm(String name);

  /// No description provided for @egEveryDay.
  ///
  /// In en, this message translates to:
  /// **'e.g. Every day'**
  String get egEveryDay;

  /// No description provided for @selectStartDate.
  ///
  /// In en, this message translates to:
  /// **'Select start date'**
  String get selectStartDate;

  /// No description provided for @periodEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get periodEveryDay;

  /// No description provided for @periodEvery2Days.
  ///
  /// In en, this message translates to:
  /// **'Every 2 days'**
  String get periodEvery2Days;

  /// No description provided for @periodEvery3Days.
  ///
  /// In en, this message translates to:
  /// **'Every 3 days'**
  String get periodEvery3Days;

  /// No description provided for @periodOnceAWeek.
  ///
  /// In en, this message translates to:
  /// **'Once a week'**
  String get periodOnceAWeek;

  /// No description provided for @periodEvery2Weeks.
  ///
  /// In en, this message translates to:
  /// **'Every 2 weeks'**
  String get periodEvery2Weeks;

  /// No description provided for @periodOnceAMonth.
  ///
  /// In en, this message translates to:
  /// **'Once a month'**
  String get periodOnceAMonth;

  /// No description provided for @plzEnterDoctor.
  ///
  /// In en, this message translates to:
  /// **'Please enter the doctor name.'**
  String get plzEnterDoctor;

  /// No description provided for @unableLoadConditions.
  ///
  /// In en, this message translates to:
  /// **'Unable to load conditions: {error}'**
  String unableLoadConditions(Object error);

  /// No description provided for @noConditionFolders.
  ///
  /// In en, this message translates to:
  /// **'No condition folders'**
  String get noConditionFolders;

  /// No description provided for @selectCondition.
  ///
  /// In en, this message translates to:
  /// **'Select a condition'**
  String get selectCondition;

  /// No description provided for @unableChoosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Unable to choose the photo: {error}'**
  String unableChoosePhoto(Object error);

  /// No description provided for @plzEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get plzEnterName;

  /// No description provided for @plzEnterValidWeight.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid weight.'**
  String get plzEnterValidWeight;

  /// No description provided for @plzEnterValidHeight.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid height.'**
  String get plzEnterValidHeight;

  /// No description provided for @unableSaveProfile.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the profile: {error}'**
  String unableSaveProfile(Object error);

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKg;

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get heightCm;

  /// No description provided for @sexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get sexFemale;

  /// No description provided for @sexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get sexMale;

  /// No description provided for @updatePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Update your personal information'**
  String get updatePersonalInfo;

  /// No description provided for @allergiesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Penicillin, peanuts'**
  String get allergiesHint;

  /// No description provided for @visitsDocsCount.
  ///
  /// In en, this message translates to:
  /// **'{visits} visits · {documents} documents'**
  String visitsDocsCount(int visits, int documents);

  /// No description provided for @medicationsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 medication} other{{count} medications}}'**
  String medicationsCount(int count);

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get genericError;

  /// No description provided for @errorLoadingConditions.
  ///
  /// In en, this message translates to:
  /// **'Error loading conditions: {error}'**
  String errorLoadingConditions(Object error);

  /// No description provided for @pagesSize.
  ///
  /// In en, this message translates to:
  /// **'{pages} pages · {size}'**
  String pagesSize(int pages, String size);

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWentWrong;

  /// No description provided for @reportSaved.
  ///
  /// In en, this message translates to:
  /// **'Report saved successfully.'**
  String get reportSaved;

  /// No description provided for @pdfMedicalSummary.
  ///
  /// In en, this message translates to:
  /// **'Medical Summary'**
  String get pdfMedicalSummary;

  /// No description provided for @pdfMadeWith.
  ///
  /// In en, this message translates to:
  /// **'Made with Heloderma'**
  String get pdfMadeWith;

  /// No description provided for @pdfConditions.
  ///
  /// In en, this message translates to:
  /// **'Conditions'**
  String get pdfConditions;

  /// No description provided for @pdfNA.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get pdfNA;

  /// No description provided for @pdfInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Invalid date'**
  String get pdfInvalidDate;

  /// No description provided for @pdfUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get pdfUntitled;

  /// No description provided for @pdfNoVisits.
  ///
  /// In en, this message translates to:
  /// **'No visits.'**
  String get pdfNoVisits;

  /// No description provided for @pdfNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents.'**
  String get pdfNoDocuments;

  /// No description provided for @pdfTakenFor.
  ///
  /// In en, this message translates to:
  /// **'Taken for {condition}'**
  String pdfTakenFor(String condition);

  /// No description provided for @pdfSchedule.
  ///
  /// In en, this message translates to:
  /// **'{frequency} at {times} since {start}'**
  String pdfSchedule(String frequency, String times, String start);

  /// No description provided for @pdfScheduleUntil.
  ///
  /// In en, this message translates to:
  /// **'{frequency} at {times} since {start} until {end}'**
  String pdfScheduleUntil(
    String frequency,
    String times,
    String start,
    String end,
  );

  /// No description provided for @visitAdded.
  ///
  /// In en, this message translates to:
  /// **'Visit added'**
  String get visitAdded;

  /// No description provided for @treatmentAdded.
  ///
  /// In en, this message translates to:
  /// **'Treatment added'**
  String get treatmentAdded;

  /// No description provided for @treatmentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Treatment updated'**
  String get treatmentUpdated;

  /// No description provided for @treatmentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Treatment deleted'**
  String get treatmentDeleted;

  /// No description provided for @appointmentAdded.
  ///
  /// In en, this message translates to:
  /// **'Appointment added'**
  String get appointmentAdded;

  /// No description provided for @appointmentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Appointment updated'**
  String get appointmentUpdated;

  /// No description provided for @appointmentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Appointment deleted'**
  String get appointmentDeleted;

  /// No description provided for @plzEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title.'**
  String get plzEnterTitle;

  /// No description provided for @plzAttachFile.
  ///
  /// In en, this message translates to:
  /// **'Please attach a file.'**
  String get plzAttachFile;

  /// No description provided for @documentAdded.
  ///
  /// In en, this message translates to:
  /// **'Document added'**
  String get documentAdded;

  /// No description provided for @documentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Document deleted'**
  String get documentDeleted;

  /// No description provided for @fileNotFound.
  ///
  /// In en, this message translates to:
  /// **'File not found'**
  String get fileNotFound;

  /// No description provided for @couldNotOpenFile.
  ///
  /// In en, this message translates to:
  /// **'Could not open file'**
  String get couldNotOpenFile;

  /// No description provided for @noDocumentsYet.
  ///
  /// In en, this message translates to:
  /// **'No documents yet'**
  String get noDocumentsYet;

  /// No description provided for @deleteDocumentQst.
  ///
  /// In en, this message translates to:
  /// **'Delete document?'**
  String get deleteDocumentQst;

  /// No description provided for @unableLoadTreatments.
  ///
  /// In en, this message translates to:
  /// **'Unable to load treatments'**
  String get unableLoadTreatments;

  /// No description provided for @unableLoadProfile.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your profile'**
  String get unableLoadProfile;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get tryAgain;

  /// No description provided for @createYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Create your profile'**
  String get createYourProfile;

  /// No description provided for @personalizeProfileSub.
  ///
  /// In en, this message translates to:
  /// **'Add your personal information to personalize Heloderma.'**
  String get personalizeProfileSub;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInfo;

  /// No description provided for @noVisitsYet.
  ///
  /// In en, this message translates to:
  /// **'No visits yet'**
  String get noVisitsYet;

  /// No description provided for @noTreatmentsYet.
  ///
  /// In en, this message translates to:
  /// **'No treatments yet'**
  String get noTreatmentsYet;

  /// No description provided for @onLabel.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get onLabel;

  /// No description provided for @offLabel.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get offLabel;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @folderNotFound.
  ///
  /// In en, this message translates to:
  /// **'The folder no longer exists.'**
  String get folderNotFound;

  /// No description provided for @emailSubject.
  ///
  /// In en, this message translates to:
  /// **'Medical summary'**
  String get emailSubject;

  /// No description provided for @emailBody.
  ///
  /// In en, this message translates to:
  /// **'Please find my medical summary attached, made with Heloderma!'**
  String get emailBody;

  /// No description provided for @deleteDocumentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}? This cannot be undone.'**
  String deleteDocumentConfirm(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
