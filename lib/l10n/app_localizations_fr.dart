// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Heloderma';

  @override
  String hello(String name) {
    return 'Bonjour $name';
  }

  @override
  String get navHome => 'Accueil';

  @override
  String get navFolders => 'Dossiers';

  @override
  String get navTreatments => 'Traitements';

  @override
  String get navCalendar => 'Agenda';

  @override
  String get navProfile => 'Profil';

  @override
  String get noUpcomingAppointment => 'Pas de rendez-vous à venir';

  @override
  String nextDose(Object time) {
    return 'Prochaine prise : $time';
  }

  @override
  String get markAsTaken => 'Marquer comme pris';

  @override
  String todayProgress(int done, int total) {
    return 'Aujourd\'hui - $done sur $total';
  }

  @override
  String get appointments => 'Rendez-vous';

  @override
  String get folders => 'Dossiers';

  @override
  String get oneFolderPerCondition => 'Un dossier par pathologie';

  @override
  String get noFoldersYet => 'Pas encore de dossiers';

  @override
  String followedSince(String year) {
    return 'Suivi depuis $year';
  }

  @override
  String unableToLoadFolders(Object error) {
    return 'Impossible de charger les dossiers: $error';
  }

  @override
  String get visitsCount => 'visites';

  @override
  String get deleteFolderQst => 'Supprimer le dossier?';

  @override
  String get deleteFolder => 'Supprimer le dossier';

  @override
  String get delete => 'Supprimer';

  @override
  String get cancel => 'Annuler';

  @override
  String get visits => 'Visites';

  @override
  String get treatments => 'Traitements';

  @override
  String get documents => 'Documents';

  @override
  String get egAsthma => 'par ex. Asthme';

  @override
  String eg(Object example) {
    return 'par ex. $example';
  }

  @override
  String get plzEnterCond => 'Merci d\'entrer le nom de la pathologie.';

  @override
  String get enterValidFollowedSinceYear => 'Merci d\'entrer une année valide.';

  @override
  String get folderForConditionExists =>
      'Un dossier pour cette pathologie existe déjà.';

  @override
  String unableSaveFldr(Object error) {
    return 'Impossible d\'enregistrer le dossier: $error';
  }

  @override
  String get savingThreePoints => 'Enregistrement...';

  @override
  String unavSugg(Object error) {
    return 'Suggestions non disponibles : $error';
  }

  @override
  String deleteFolderConfirm(Object name) {
    return 'Supprimer $name et toutes ses visites, documents, traitements et rendez-vous? Cette action ne peut être annulée.';
  }

  @override
  String get folderAndRecsDel =>
      'Le dossier et les informations associées ont été supprimés.';

  @override
  String folderDelBut(Object failedFiles) {
    return 'Dossier supprimé, mais un fichier de document n\'a pas pu être supprimé: $failedFiles';
  }

  @override
  String unableDel(Object error) {
    return 'Impossible de supprimer le dossier: $error';
  }

  @override
  String get documentsCount => 'documents';

  @override
  String get treatmentsCount => 'traitements';

  @override
  String get newFolder => 'Nouveau dossier';

  @override
  String get conditionName => 'Nom de la pathologie';

  @override
  String get suggestions => 'Suggestions';

  @override
  String get icon => 'Icône';

  @override
  String get retry => 'Réessayer';

  @override
  String get saveFolder => 'Enregistrer le dossier';

  @override
  String get visitTab => 'Visites';

  @override
  String get documentTab => 'Documents';

  @override
  String get treatmentTab => 'Traitements';

  @override
  String get addVisit => 'Ajouter une visite';

  @override
  String get addDocument => 'Ajouter un document';

  @override
  String get addTreatment => 'Ajouter un traitement';

  @override
  String get doctor => 'Médecin';

  @override
  String get specialty => 'Spécialité';

  @override
  String get date => 'Date';

  @override
  String get time => 'Heure';

  @override
  String get place => 'Lieu';

  @override
  String get condition => 'Pathologie';

  @override
  String get notes => 'Notes';

  @override
  String get notesHint => 'Résultats, conseils, changement de traitement...';

  @override
  String get attachDocument => 'Joindre un document';

  @override
  String get scanOrChooseFile => 'Scanner ou choisir un fichier';

  @override
  String get saveVisit => 'Enregistrer la visite';

  @override
  String get title => 'Titre';

  @override
  String get saveDocument => 'Enregistrer le document';

  @override
  String get remindersByCondition => 'Rappels par pathologie';

  @override
  String get medication => 'Médicament';

  @override
  String get dose => 'Dose';

  @override
  String get frequency => 'Fréquence';

  @override
  String get times => 'Horaires';

  @override
  String get add => 'Ajouter';

  @override
  String get start => 'Début';

  @override
  String get end => 'Fin';

  @override
  String get ongoing => 'En cours';

  @override
  String get remindAtEachTime => 'Me rappeler à chaque prise';

  @override
  String get saveTreatment => 'Enregistrer le traitement';

  @override
  String get calendar => 'Agenda';

  @override
  String get upcoming => 'À venir';

  @override
  String get addAppointment => 'Ajouter un rendez-vous';

  @override
  String get remind24h => 'Me rappeler 24 heures avant';

  @override
  String get remind1h => 'Me rappeler 1 heure avant';

  @override
  String get saveAppointment => 'Enregistrer le rendez-vous';

  @override
  String yearsOld(int age) {
    return '$age ans';
  }

  @override
  String get height => 'Taille';

  @override
  String get weight => 'Poids';

  @override
  String get bloodType => 'Groupe sanguin';

  @override
  String get allergies => 'Allergies';

  @override
  String get emergencyContact => 'Contact d\'urgence';

  @override
  String get options => 'Options';

  @override
  String get summary => 'Résumé médical';

  @override
  String get summarySubtitle => 'PDF à partager avec votre médecin';

  @override
  String get summaryTitle => 'Résumé pour votre médecin';

  @override
  String get summaryHeaderSub => 'Un seul PDF, lisible partout';

  @override
  String get include => 'Inclure';

  @override
  String get currentTreatments => 'Traitements actuels';

  @override
  String get generatePdf => 'Générer le PDF';

  @override
  String get nothingSentNote =>
      'Rien n\'est envoyé tant que vous ne partagez pas.';

  @override
  String get shareSummary => 'Partager le résumé';

  @override
  String get emailDoctor => 'Envoyer par e-mail au médecin';

  @override
  String get sendWhatsapp => 'Envoyer sur WhatsApp';

  @override
  String get saveOnPhone => 'Enregistrer sur ce téléphone';

  @override
  String get other => 'Autre';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get language => 'Langue';

  @override
  String get languageSubtitle => 'Choisir la langue de l\'application';

  @override
  String get english => 'English';

  @override
  String get appointmentNotSaved => 'Ce rendez-vous n\'a pas été enregistré.';

  @override
  String get deleteAppointmentConfirm => 'Supprimer le rendez-vous?';

  @override
  String get attachPDF => 'Joindre un PDF';

  @override
  String get editAppointment => 'Modifier le rendez-vous';

  @override
  String get conditionOptional => 'Pathologie (facultative)';

  @override
  String get editTreatment => 'Modifier le traitement';

  @override
  String get deleteTreatment => 'Supprimer le traitement';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get timeExample => 'ex. 8 h 00';

  @override
  String get noEndDate => 'Traitement à vie (sans date de fin)';

  @override
  String get reminders => 'Rappels';

  @override
  String get previousDays => 'Jours précédents';

  @override
  String get selectSex => 'Sélectionner';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get createProfile => 'Créer un profil';

  @override
  String get profilePhoto => 'Photo de profil';

  @override
  String get choosePhoto => 'Choisir une photo';

  @override
  String get changePhoto => 'Changer de photo';

  @override
  String get birthDate => 'Date de naissance';

  @override
  String get selectBirthDate => 'Sélectionner votre date de naissance';

  @override
  String get sexLabel => 'Sexe';

  @override
  String get leaveNoEndDate =>
      'Laissez la date de fin vide pour un traitement à vie.';

  @override
  String get treatmentEnded => 'Traitement terminé';

  @override
  String get noDoseToday => 'Aucune prise aujourd\'hui';

  @override
  String noDoseTodayNext(String date) {
    return 'Aucune prise aujourd\'hui · prochaine : $date';
  }

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get markAsMissed => 'Marquer comme manqué';

  @override
  String get choosePdfFile => 'Choisir un fichier PDF';

  @override
  String get plzEnterMedication => 'Merci d\'entrer le nom du médicament.';

  @override
  String get plzEnterDoseNumber =>
      'Merci d\'entrer la dose sous forme de nombre (en mg).';

  @override
  String get plzSelectFrequency =>
      'Merci de sélectionner la fréquence du traitement.';

  @override
  String get plzSelectStartDate => 'Merci de sélectionner une date de début.';

  @override
  String get addAtLeastOneTime => 'Ajoutez au moins un horaire.';

  @override
  String get endDateAfterStart =>
      'La date de fin doit être postérieure à la date de début.';

  @override
  String get noFolderCondition => 'Ce dossier n\'a pas de pathologie.';

  @override
  String get deleteTreatmentQst => 'Supprimer le traitement?';

  @override
  String deleteTreatmentConfirm(String name) {
    return 'Supprimer $name? Cette action ne peut être annulée.';
  }

  @override
  String get egEveryDay => 'par ex. Tous les jours';

  @override
  String get selectStartDate => 'Sélectionner la date de début';

  @override
  String get periodEveryDay => 'Tous les jours';

  @override
  String get periodEvery2Days => 'Tous les 2 jours';

  @override
  String get periodEvery3Days => 'Tous les 3 jours';

  @override
  String get periodOnceAWeek => 'Une fois par semaine';

  @override
  String get periodEvery2Weeks => 'Toutes les 2 semaines';

  @override
  String get periodOnceAMonth => 'Une fois par mois';

  @override
  String get plzEnterDoctor => 'Merci d\'entrer le nom du médecin.';

  @override
  String unableLoadConditions(Object error) {
    return 'Impossible de charger les pathologies: $error';
  }

  @override
  String get noConditionFolders => 'Aucun dossier de pathologie';

  @override
  String get selectCondition => 'Sélectionner une pathologie';

  @override
  String unableChoosePhoto(Object error) {
    return 'Impossible de choisir la photo: $error';
  }

  @override
  String get plzEnterName => 'Merci d\'entrer votre nom.';

  @override
  String get plzEnterValidWeight => 'Merci d\'entrer un poids valide.';

  @override
  String get plzEnterValidHeight => 'Merci d\'entrer une taille valide.';

  @override
  String unableSaveProfile(Object error) {
    return 'Impossible d\'enregistrer le profil: $error';
  }

  @override
  String get nameLabel => 'Nom';

  @override
  String get weightKg => 'Poids (kg)';

  @override
  String get heightCm => 'Taille (cm)';

  @override
  String get sexFemale => 'Femme';

  @override
  String get sexMale => 'Homme';

  @override
  String get updatePersonalInfo =>
      'Mettre à jour vos informations personnelles';

  @override
  String get allergiesHint => 'par ex. Pénicilline, arachides';

  @override
  String visitsDocsCount(int visits, int documents) {
    return '$visits visites · $documents documents';
  }

  @override
  String medicationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count médicaments',
      one: '1 médicament',
    );
    return '$_temp0';
  }

  @override
  String get genericError => 'Une erreur est survenue.';

  @override
  String errorLoadingConditions(Object error) {
    return 'Erreur lors du chargement des pathologies: $error';
  }

  @override
  String pagesSize(int pages, String size) {
    return '$pages pages · $size';
  }

  @override
  String get somethingWentWrong => 'Une erreur est survenue.';

  @override
  String get reportSaved => 'Rapport enregistré avec succès.';

  @override
  String get pdfMedicalSummary => 'Résumé médical';

  @override
  String get pdfMadeWith => 'Créé avec Heloderma';

  @override
  String get pdfConditions => 'Pathologies';

  @override
  String get pdfNA => 'N/A';

  @override
  String get pdfInvalidDate => 'Date invalide';

  @override
  String get pdfUntitled => 'Sans titre';

  @override
  String get pdfNoVisits => 'Aucune visite.';

  @override
  String get pdfNoDocuments => 'Aucun document.';

  @override
  String pdfTakenFor(String condition) {
    return 'Pris pour $condition';
  }

  @override
  String pdfSchedule(String frequency, String times, String start) {
    return '$frequency à $times depuis le $start';
  }

  @override
  String pdfScheduleUntil(
    String frequency,
    String times,
    String start,
    String end,
  ) {
    return '$frequency à $times depuis le $start jusqu\'au $end';
  }

  @override
  String get visitAdded => 'Visite ajoutée';

  @override
  String get treatmentAdded => 'Traitement ajouté';

  @override
  String get treatmentUpdated => 'Traitement modifié';

  @override
  String get treatmentDeleted => 'Traitement supprimé';

  @override
  String get appointmentAdded => 'Rendez-vous ajouté';

  @override
  String get appointmentUpdated => 'Rendez-vous modifié';

  @override
  String get appointmentDeleted => 'Rendez-vous supprimé';

  @override
  String get plzEnterTitle => 'Merci d\'entrer un titre.';

  @override
  String get plzAttachFile => 'Merci de joindre un fichier.';

  @override
  String get documentAdded => 'Document ajouté';

  @override
  String get documentDeleted => 'Document supprimé';

  @override
  String get fileNotFound => 'Fichier introuvable';

  @override
  String get couldNotOpenFile => 'Impossible d\'ouvrir le fichier';

  @override
  String get noDocumentsYet => 'Aucun document pour le moment';

  @override
  String get deleteDocumentQst => 'Supprimer le document?';

  @override
  String get unableLoadTreatments => 'Impossible de charger les traitements';

  @override
  String get unableLoadProfile => 'Impossible de charger votre profil';

  @override
  String get tryAgain => 'Veuillez réessayer.';

  @override
  String get createYourProfile => 'Créez votre profil';

  @override
  String get personalizeProfileSub =>
      'Ajoutez vos informations personnelles pour personnaliser Heloderma.';

  @override
  String get personalInfo => 'Informations personnelles';

  @override
  String get noVisitsYet => 'Aucune visite pour le moment';

  @override
  String get noTreatmentsYet => 'Aucun traitement pour le moment';

  @override
  String get onLabel => 'Activé';

  @override
  String get offLabel => 'Désactivé';

  @override
  String get edit => 'Modifier';

  @override
  String get folderNotFound => 'Ce dossier n\'existe plus.';

  @override
  String get emailSubject => 'Résumé médical';

  @override
  String get emailBody =>
      'Veuillez trouver ci-joint mon résumé médical, créé avec Heloderma !';

  @override
  String deleteDocumentConfirm(String name) {
    return 'Supprimer $name? Cette action ne peut être annulée.';
  }
}
