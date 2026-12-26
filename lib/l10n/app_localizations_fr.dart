// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Celia Coach intégral';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionEdit => 'Modifier';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionDone => 'Terminé';

  @override
  String get actionClose => 'Fermer';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionSeeAll => 'Tout voir';

  @override
  String get actionYesDoIt => 'Oui, allez-y';

  @override
  String get actionNotNow => 'Pas maintenant';

  @override
  String get loadingPreparing => 'Préparation de Celia...';

  @override
  String get loadingGeneric => 'Chargement...';

  @override
  String get errorGeneric => 'Une erreur s’est produite. Veuillez réessayer.';

  @override
  String get errorCanceled => 'Action annulée.';

  @override
  String get errorTooManyRequests =>
      'Trop de tentatives. Veuillez patienter une minute, puis réessayer.';

  @override
  String get errorNetwork =>
      'Vérifiez votre connexion Internet, puis réessayez.';

  @override
  String get errorBadCredentials => 'Adresse e-mail ou mot de passe incorrect.';

  @override
  String get errorEmailInUse =>
      'Cette adresse e-mail est déjà utilisée. Essayez plutôt de vous connecter.';

  @override
  String get errorWeakPassword =>
      'Utilisez un mot de passe plus sécurisé, puis réessayez.';

  @override
  String get errorInvalidEmail => 'Veuillez saisir une adresse e-mail valide.';

  @override
  String get errorNoPermission =>
      'Vous n’avez pas l’autorisation d’effectuer cette action.';

  @override
  String get errorNotSignedIn => 'Veuillez vous connecter, puis réessayer.';

  @override
  String get errorDeleteAccount =>
      'Nous n\'avons pas pu supprimer votre compte. Veuillez réessayer.';

  @override
  String get errorNoConversation =>
      'Démarrez une nouvelle discussion pour continuer.';

  @override
  String get errorNoPlayableVideos =>
      'Aucune vidéo lisible n’est encore disponible pour cette routine.';

  @override
  String get errorLoadRoutines =>
      'Impossible de charger les routines pour le moment. Veuillez réessayer.';

  @override
  String get errorLoadSavedRoutines =>
      'Impossible de charger les routines enregistrées pour le moment. Veuillez réessayer.';

  @override
  String get errorGenerateRoutine =>
      'Impossible de générer une routine pour le moment. Veuillez réessayer.';

  @override
  String get errorLoadChats =>
      'Impossible de charger les discussions enregistrées pour le moment.';

  @override
  String get errorCeliaUnavailable =>
      'Celia est indisponible pour le moment. Veuillez réessayer.';

  @override
  String get errorOpenConversation => 'Impossible d’ouvrir cette conversation.';

  @override
  String get errorDeleteConversation =>
      'Impossible de supprimer cette conversation. Veuillez réessayer.';

  @override
  String get errorSignIn => 'Impossible de se connecter. Veuillez réessayer.';

  @override
  String get errorCreateAccount =>
      'Impossible de créer votre compte. Veuillez réessayer.';

  @override
  String get errorSendResetEmail =>
      'Impossible d’envoyer l’e-mail de réinitialisation. Veuillez réessayer.';

  @override
  String get errorSendVerificationEmail =>
      'Impossible d’envoyer l’e-mail de vérification. Veuillez réessayer.';

  @override
  String get errorGoogleSignIn =>
      'La connexion avec Google a échoué. Veuillez réessayer.';

  @override
  String get errorAppleSignIn =>
      'La connexion avec Apple a échoué. Veuillez réessayer.';

  @override
  String get errorRefreshNutrition =>
      'Impossible d’actualiser les données nutritionnelles.';

  @override
  String get errorLoadNutritionProfile =>
      'Impossible de charger votre profil nutritionnel.';

  @override
  String get startupErrorTitle => 'Impossible de démarrer l’application';

  @override
  String get startupErrorBody =>
      'Fermez et rouvrez l’application. Si le problème persiste, contactez l’assistance.';

  @override
  String get authTagline => 'Votre compagnon fitness';

  @override
  String get authSignUp => 'S’inscrire';

  @override
  String get authLogIn => 'Se connecter';

  @override
  String authVersion(String version) {
    return 'Version $version';
  }

  @override
  String get authForgotPassword => 'Mot de passe oublié ?';

  @override
  String get authOr => 'OU';

  @override
  String get authContinueWithGoogle => 'Continuer avec Google';

  @override
  String get authContinueWithApple => 'Continuer avec Apple';

  @override
  String get authAuthenticating => 'Authentification...';

  @override
  String get authEnterYourName => 'Veuillez saisir votre nom.';

  @override
  String get authNeedAccount => 'Besoin d’un compte ? S’inscrire';

  @override
  String get authHaveAccount => 'Vous avez déjà un compte ? Se connecter';

  @override
  String get authFieldName => 'Votre nom';

  @override
  String get authFieldEmail => 'E-mail';

  @override
  String get authFieldPassword => 'Mot de passe';

  @override
  String get verifyEmailTitle => 'Vérifiez votre adresse e-mail';

  @override
  String get verifyEmailHeading => 'Consultez votre boîte de réception';

  @override
  String get verifyEmailBody =>
      'Un lien de vérification a été envoyé à votre adresse e-mail.';

  @override
  String get verifyEmailSent => 'E-mail de vérification envoyé !';

  @override
  String get verifyEmailContinue => 'J’ai vérifié, continuer';

  @override
  String get verifyEmailSignOut => 'Se déconnecter';

  @override
  String get verifyEmailSending => 'Envoi...';

  @override
  String get verifyEmailResend => 'Renvoyer l’e-mail de vérification';

  @override
  String verifyEmailResendIn(int seconds) {
    return 'Renvoyer dans ${seconds}s';
  }

  @override
  String verifyEmailAddress(String email) {
    return 'E-mail : $email';
  }

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié';

  @override
  String get forgotPasswordBody =>
      'Saisissez votre adresse e-mail pour recevoir un lien de réinitialisation du mot de passe.';

  @override
  String get forgotPasswordEmptyEmail => 'Veuillez saisir une adresse e-mail';

  @override
  String get forgotPasswordSent => 'E-mail de réinitialisation envoyé.';

  @override
  String get forgotPasswordSend => 'Envoyer le lien de réinitialisation';

  @override
  String get forgotPasswordSending => 'Envoi...';

  @override
  String get nameSetupTitle => 'Comment Celia doit-elle vous appeler ?';

  @override
  String get nameSetupBody =>
      'Nous utilisons votre nom dans toute l’application pour personnaliser votre accompagnement.';

  @override
  String get nameSetupSaveFailed =>
      'Impossible d’enregistrer votre nom. Veuillez réessayer.';

  @override
  String get homeGoodMorning => 'Bonjour,';

  @override
  String get homeCeliaActive => 'CELIA ACTIVE';

  @override
  String get homeGenerateRoutine =>
      'Générez votre\nprogramme\npersonnalisé avec l’IA';

  @override
  String get homeCreateRoutine => 'Créer un programme';

  @override
  String get homeQuickActions => 'Actions rapides';

  @override
  String get homeUpNext => 'À venir';

  @override
  String get homeNoUpcoming =>
      'Aucun programme à venir pour le moment.\nCréez-en un ou parcourez la bibliothèque.';

  @override
  String get homeChatWithCelia => 'Discuter avec Celia';

  @override
  String get homeChatSubtitle =>
      'Posez vos questions sur votre technique ou votre alimentation';

  @override
  String get homeScanMeal => 'Scanner un repas';

  @override
  String get homeScanMealSubtitle => 'Identifier les aliments et les calories';

  @override
  String get homeNutrition => 'Nutrition';

  @override
  String get homeNutritionSubtitle =>
      'Voir les calories, les macros et les repas';

  @override
  String get homeBrowseLibrary => 'Parcourir la\nbibliothèque';

  @override
  String get homeTrackProgress => 'Suivre\nvos progrès';

  @override
  String get chatTitle => 'Coach Celia';

  @override
  String get chatEmptyPrompt =>
      'Comment puis-je vous aider\nà vous remettre en forme aujourd’hui ?';

  @override
  String get chatYourChats => 'Vos conversations';

  @override
  String get chatNoSavedChats =>
      'Aucune conversation enregistrée pour le moment.';

  @override
  String get chatHistory => 'Historique des conversations';

  @override
  String get chatNew => 'Nouvelle conversation';

  @override
  String get chatOpening => 'Ouverture de la conversation...';

  @override
  String get chatScanAMeal => 'Scanner un repas';

  @override
  String get chatInputHint =>
      'Posez une question à Celia sur votre entraînement...';

  @override
  String get chatMicTooltip => 'Maintenez pour parler';

  @override
  String get chatListening => 'Écoute…';

  @override
  String get chatMicDenied =>
      'L\'accès au micro est nécessaire pour parler à Celia.';

  @override
  String get chatSpeechUnavailable =>
      'La reconnaissance vocale n\'est pas disponible sur cet appareil.';

  @override
  String get chatVoiceEmpty =>
      'Couldn\'t catch that. Hold the mic a bit longer and speak clearly.';

  @override
  String get chatVoiceFailed =>
      'Voice failed. Check your connection and try again.';

  @override
  String get avatarModeReady => 'Prête';

  @override
  String get avatarModeGreeting =>
      'Salut ! Je suis Celia. Prêt à t’entraîner, enregistrer un repas ou planifier ta journée ?';

  @override
  String avatarModeGreetingNamed(String name) {
    return 'Salut $name ! Je suis Celia. Prêt à t’entraîner, enregistrer un repas ou planifier ta journée ?';
  }

  @override
  String get avatarModeThinking => 'Réflexion…';

  @override
  String get avatarModeSpeaking => 'Elle parle…';

  @override
  String get avatarModeHoldToTalk => 'Maintenir pour parler';

  @override
  String get avatarModeExit => 'Mode manuel';

  @override
  String get avatarModeConfirmTitle => 'Confirmer avec Celia ?';

  @override
  String get avatarModeConfirmBody =>
      'Celia veut enregistrer quelque chose. Autoriser ?';

  @override
  String get avatarModeConfirmYes => 'Autoriser';

  @override
  String get chatCouldNotOpenRoutine => 'Impossible d’ouvrir ce programme';

  @override
  String get chatThisRoutine => 'ce programme';

  @override
  String get chatThisMeal => 'ce repas';

  @override
  String get chatYourRoutine => 'Votre programme';

  @override
  String chatMoreExercises(int count) {
    return '+ $count de plus';
  }

  @override
  String get chatEmptySubtitle =>
      'Posez vos questions sur votre entraînement, votre alimentation ou vos progrès.';

  @override
  String chatLoggedToday(int calories) {
    return 'Vous avez enregistré $calories kcal aujourd’hui.';
  }

  @override
  String get chatSuggestionHiit => 'Crée-moi un programme HIIT de 20 minutes';

  @override
  String get chatSuggestionDinner => 'Que devrais-je manger ce soir ?';

  @override
  String get chatSuggestionProgress =>
      'Comment est-ce que je progresse cette semaine ?';

  @override
  String get chatSuggestionIngredients =>
      'J’ai du poulet, du riz et des épinards';

  @override
  String get chatJustNow => 'À l’instant';

  @override
  String chatMinutesAgo(int minutes) {
    return 'Il y a $minutes min';
  }

  @override
  String chatHoursAgo(int hours) {
    return 'Il y a $hours h';
  }

  @override
  String chatDaysAgo(int days) {
    return 'Il y a $days j';
  }

  @override
  String get chatRoutineAlreadySaved =>
      'Déjà dans votre bibliothèque — appuyez pour ouvrir';

  @override
  String get chatRoutineTapToOpen => 'Appuyez pour ouvrir';

  @override
  String get chatToolCancelled => 'Annulé';

  @override
  String chatToolFailed(String label) {
    return '$label — cela n’a pas fonctionné';
  }

  @override
  String get chatToolRoutineSaveFailed => 'Impossible d’enregistrer la routine';

  @override
  String get chatToolRoutineSaved => 'Enregistrée dans votre bibliothèque';

  @override
  String get chatToolMealLogged => 'Ajouté au journal d’aujourd’hui';

  @override
  String get chatToolRoutineAdded => 'Ajoutée à votre bibliothèque';

  @override
  String get activityCheckingProgress => 'Vérification de votre progression';

  @override
  String get activityCheckingNutrition =>
      'Vérification de ce que vous avez mangé aujourd’hui';

  @override
  String get activityReviewingMeals => 'Analyse de vos repas récents';

  @override
  String get activityLookingAtRoutines => 'Consultation de vos routines';

  @override
  String get activityReadingRoutine => 'Lecture de cette routine';

  @override
  String get activitySearchingLibrary =>
      'Recherche dans la bibliothèque d’exercices';

  @override
  String get activityBuildingRoutine => 'Création de votre routine';

  @override
  String get activityLoggingMeal => 'Ajout de votre repas au journal';

  @override
  String get activitySavingToLibrary =>
      'Enregistrement dans votre bibliothèque';

  @override
  String get activityWorking => 'Traitement en cours';

  @override
  String get specialistPatriciaHelping =>
      'Patricia vous aide pour la nutrition';

  @override
  String get specialistCarlosHelping => 'Carlos vous aide pour l\'entraînement';

  @override
  String approvalSaveRoutineWithCount(String name, int count) {
    return 'Enregistrer « $name » avec $count exercices dans votre bibliothèque ?';
  }

  @override
  String approvalSaveRoutine(String name) {
    return 'Enregistrer « $name » dans votre bibliothèque ?';
  }

  @override
  String approvalLogMealWithCalories(String name, int calories) {
    return 'Enregistrer « $name » avec $calories kcal ?';
  }

  @override
  String approvalLogMeal(String name) {
    return 'Enregistrer « $name » ?';
  }

  @override
  String get approvalAddRoutine =>
      'Ajouter cette routine à votre bibliothèque ?';

  @override
  String get approvalGeneric => 'Autoriser Celia à effectuer cette action ?';

  @override
  String get libraryTitle => 'Bibliothèque de routines';

  @override
  String librarySteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '$count étape',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmpty => 'Aucune routine pour le moment';

  @override
  String get libraryEmptyBody =>
      'Créez et publiez des routines dans le tableau de bord d’administration.';

  @override
  String get libraryLoadFailed => 'Impossible de charger les routines';

  @override
  String get routineStartWorkout => 'Commencer la séance';

  @override
  String get routineNoSteps => 'Aucune étape disponible';

  @override
  String get routineNoVideoForStep =>
      'Aucune vidéo disponible pour cette étape';

  @override
  String get routineVideoProcessing =>
      'La vidéo est encore en cours de traitement. Veuillez réessayer plus tard.';

  @override
  String get routineMissingPlaybackUrl =>
      'L’URL de lecture est manquante pour cette vidéo';

  @override
  String get routinePreviewBanner =>
      'APERÇU — la vidéo complète sera bientôt disponible';

  @override
  String get routinePreview => 'APERÇU';

  @override
  String get routineDetails => 'Détails';

  @override
  String get routineNotFound => 'Routine introuvable';

  @override
  String routineCompletedTimes(int count) {
    return 'Terminée $count fois';
  }

  @override
  String get playerVideoUnavailable =>
      'Cette vidéo n’est pas disponible pour le moment.';

  @override
  String get playerSteps => 'Étapes';

  @override
  String playerStepCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get playerNoPlayableVideos => 'Aucune vidéo lisible';

  @override
  String get playerWorkoutComplete => 'Séance terminée !';

  @override
  String get playerSavingStreak => 'Enregistrement dans votre série…';

  @override
  String get playerSavedStreak => 'Enregistré dans votre série';

  @override
  String get playerRetrySave => 'Réessayer l’enregistrement';

  @override
  String get playerReplay => 'Rejouer';

  @override
  String get playerNotReady => 'Lecteur non prêt';

  @override
  String get playerPreviewUnavailable =>
      'L’aperçu n’est pas disponible pour le moment.';

  @override
  String playerClipCounter(int current, int total, String duration) {
    return 'Clip $current sur $total · $duration';
  }

  @override
  String get playerErrorLoadingVideo => 'Erreur lors du chargement de la vidéo';

  @override
  String get playerLoadingVideo => 'Chargement de la vidéo…';

  @override
  String get playerFailedToLoadVideo => 'Impossible de charger la vidéo';

  @override
  String get playerNotInitialized => 'Le lecteur vidéo n’est pas initialisé';

  @override
  String guidedExerciseCounter(int current, int total) {
    return 'Exercice $current/$total';
  }

  @override
  String get guidedGetReady => 'PRÉPAREZ-VOUS';

  @override
  String guidedSetOf(int current, int total) {
    return 'Série $current sur $total';
  }

  @override
  String get guidedRest => 'REPOS';

  @override
  String get guidedSkipRest => 'Passer le repos';

  @override
  String get guidedPaused => 'En pause';

  @override
  String get guidedResume => 'Reprendre';

  @override
  String get guidedWorkoutComplete => 'Séance terminée';

  @override
  String get guidedEndTitle => 'Terminer la séance ?';

  @override
  String get guidedEndBody =>
      'Votre progression pour cette séance ne sera pas enregistrée.';

  @override
  String get guidedKeepGoing => 'Continuez';

  @override
  String get guidedEnd => 'Terminer';

  @override
  String guidedReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count répétitions',
      one: '$count répétition',
    );
    return '$_temp0';
  }

  @override
  String get generateSheetTitle => 'Générer une routine avec l’IA';

  @override
  String get generateSheetPrompt => 'Quel type d’entraînement souhaitez-vous ?';

  @override
  String get generateSheetHint =>
      'ex. : « Des étirements rapides le matin pour se réveiller » ou « Renforcement musculaire complet pour débutants »';

  @override
  String get generateSheetDuration => 'Durée';

  @override
  String generateSheetMinutes(int count) {
    return '$count min';
  }

  @override
  String get generateSheetDifficulty => 'Difficulté';

  @override
  String get generateSheetEquipment => 'Matériel disponible';

  @override
  String get generateSheetGenerating => 'Génération…';

  @override
  String get generateSheetSubmit => 'Générer la routine';

  @override
  String get generateSheetDescribeFirst =>
      'Veuillez décrire l’entraînement souhaité';

  @override
  String generateSheetAlreadyExists(String title) {
    return 'Vous avez déjà celle-ci : $title';
  }

  @override
  String generateSheetCreated(String title) {
    return 'Créée : $title';
  }

  @override
  String get generateSheetFailed => 'Échec de la génération de la routine';

  @override
  String get guidedNoExercises =>
      'Cette routine ne contient encore aucun exercice.';

  @override
  String get guidedStartFailed =>
      'Impossible de démarrer cet entraînement pour le moment. Veuillez réessayer.';

  @override
  String get guidedSaveFailed =>
      'Impossible d’enregistrer cet entraînement. Appuyez sur Réessayer pour mettre à jour votre série.';

  @override
  String guidedOfReps(int count) {
    return 'sur $count répétitions';
  }

  @override
  String get guidedHold => 'maintenir';

  @override
  String get guidedNextSet => 'Série suivante';

  @override
  String get guidedUpNext => 'À suivre';

  @override
  String guidedSetsHold(int sets, int seconds) {
    return '$sets × ${seconds}s de maintien';
  }

  @override
  String coachGetReady(String exercise) {
    return 'Préparez-vous. $exercise';
  }

  @override
  String coachStartReps(int count) {
    return 'C’est parti. $count répétitions.';
  }

  @override
  String coachStartHold(int seconds) {
    return 'Maintenez pendant $seconds secondes.';
  }

  @override
  String coachRest(String exercise) {
    return 'Repos. À suivre : $exercise';
  }

  @override
  String get coachRestShort => 'Repos.';

  @override
  String get coachComplete => 'Excellent travail. Entraînement terminé.';

  @override
  String coachRep(int count) {
    return '$count';
  }

  @override
  String coachCountdown(int seconds) {
    return '$seconds';
  }

  @override
  String get playerNoVideosInRoutine =>
      'Aucune vidéo lisible trouvée dans cette routine.';

  @override
  String get playerLoadRoutineFailed =>
      'Impossible de charger cette routine pour le moment. Veuillez réessayer.';

  @override
  String playerStepLoadFailedSkipping(String title) {
    return 'Échec du chargement de « $title ». Passage à la suite…';
  }

  @override
  String playerStepLoadFailed(String title) {
    return 'Échec du chargement de « $title ».';
  }

  @override
  String get playerSaveCompletionFailed =>
      'Impossible d’enregistrer la séance terminée. Appuyez sur Réessayer pour mettre à jour votre série.';

  @override
  String playerStepPreviewSubtitle(String duration) {
    return '$duration • Aperçu';
  }

  @override
  String get playerNoVideosReady =>
      'Cette routine ne contient pas encore de vidéos prêtes à être lues.';

  @override
  String get playerPlaybackFailed =>
      'Impossible de lire cette vidéo pour le moment. Veuillez réessayer.';

  @override
  String get libraryTabCurated => 'Sélection';

  @override
  String get libraryTabAiGenerated => 'Générées par l’IA';

  @override
  String get profileClub => 'The Fit Club';

  @override
  String get clubSheetTitle => 'Rejoignez The Fit Club';

  @override
  String get clubSheetBody =>
      'Le club a sa propre application, où les membres se retrouvent et suivent la communauté.';

  @override
  String get clubSheetNote =>
      'Il s’agit d’une version préliminaire, bientôt remplacée par l’application complète du club. Elle s’ouvre dans votre navigateur.';

  @override
  String get clubOpenButton => 'Ouvrir le club';

  @override
  String get clubOpenFailed =>
      'Impossible d’ouvrir le club. Veuillez réessayer.';

  @override
  String get updateAvailableTitle => 'Mise à jour disponible';

  @override
  String get updateAvailableBody =>
      'Une nouvelle version de Celia est prête. Mettez à jour pour profiter des dernières améliorations.';

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateRequiredBody =>
      'Cette version de Celia n’est plus prise en charge. Veuillez mettre à jour pour continuer.';

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get updateOpenFailed =>
      'Impossible de démarrer la mise à jour. Veuillez réessayer.';

  @override
  String get libraryTabHowTo => 'Comment faire';

  @override
  String get libraryHowToIntro =>
      'Tapez un exercice, ou une série comme « pectoraux et triceps avec haltères », pour voir comment bien le faire avec des démonstrations complètes.';

  @override
  String get libraryHowToSearchHint => 'ex. rowing haltère, ou dos et biceps';

  @override
  String howToPlaySeries(int count) {
    return 'Lancer la série ($count)';
  }

  @override
  String get howToSeriesTitle => 'Série technique';

  @override
  String get howToNext => 'Suivant';

  @override
  String get howToRest => 'Repos';

  @override
  String howToUpNext(String name) {
    return 'Ensuite : $name';
  }

  @override
  String get howToUpNextBadge => 'Ensuite';

  @override
  String get howToChooseNextHint =>
      'Touchez un exercice pour choisir le suivant.';

  @override
  String get howToSeriesDone => 'Série terminée';

  @override
  String get howToPlayAgain => 'Rejouer';

  @override
  String get howToDone => 'Terminé';

  @override
  String libraryHowToNoMatch(String query) {
    return 'Pas encore de démonstration pour « $query ». Essayez un autre nom d’exercice.';
  }

  @override
  String get profileSavedRoutines => 'Routines enregistrées';

  @override
  String get savedRoutinesNoFavorites =>
      'Aucune routine favorite pour le moment.';

  @override
  String get savedRoutinesEmpty => 'Aucune routine enregistrée pour le moment.';

  @override
  String get actionFavorite => 'Ajouter aux favoris';

  @override
  String get actionUnfavorite => 'Retirer des favoris';

  @override
  String routineDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String routineDurationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String routineDurationHours(int hours) {
    return '$hours h';
  }

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Moyenne';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get categoryStrength => 'Renforcement';

  @override
  String get categoryCardio => 'Cardio';

  @override
  String get categoryFlexibility => 'Souplesse';

  @override
  String get categoryMindfulness => 'Pleine conscience';

  @override
  String get categoryDance => 'Danse';

  @override
  String get categoryHiit => 'HIIT';

  @override
  String get categoryYoga => 'Yoga';

  @override
  String get categoryCustom => 'Personnalisé';

  @override
  String get navHome => 'Accueil';

  @override
  String get navLibrary => 'Bibliothèque';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profil';

  @override
  String get equipmentNone => 'Aucun';

  @override
  String get equipmentDumbbells => 'Haltères';

  @override
  String get equipmentResistanceBands => 'Bandes de résistance';

  @override
  String get equipmentYogaMat => 'Tapis de yoga';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get equipmentPullUpBar => 'Barre de traction';

  @override
  String get equipmentJumpRope => 'Corde à sauter';

  @override
  String get nutritionTitle => 'Nutrition';

  @override
  String get nutritionSubtitle => 'Calories, macros et historique des repas';

  @override
  String get nutritionSetGoalsTitle =>
      'Définissez vos objectifs nutritionnels quotidiens';

  @override
  String get nutritionSetGoalsBody =>
      'Ajoutez votre poids, votre taille, votre âge et votre sexe pour que Celia puisse calculer combien de calories et de nutriments vous devriez consommer chaque jour.';

  @override
  String get nutritionSetUpGoals => 'Définir les objectifs';

  @override
  String get nutritionDailyTarget => 'Objectif quotidien';

  @override
  String get nutritionDailyGoals => 'Objectifs quotidiens';

  @override
  String nutritionKcal(int calories) {
    return '$calories kcal';
  }

  @override
  String nutritionMacroSummary(int protein, int carbs, int fat) {
    return 'P ${protein}g · C ${carbs}g · F ${fat}g';
  }

  @override
  String get nutritionToday => 'Aujourd’hui';

  @override
  String get nutritionMealHistory => 'Historique des repas';

  @override
  String get nutritionCeliaInsights => 'Conseils de Celia';

  @override
  String get nutritionWeeklyTrend => 'Tendance hebdomadaire';

  @override
  String nutritionTodayMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas',
      one: '$count repas',
    );
    return 'kcal • $_temp0';
  }

  @override
  String nutritionTodayOfTargetMeals(int target, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas',
      one: '$count repas',
    );
    return 'sur $target kcal • $_temp0';
  }

  @override
  String get nutritionWeekdayInitials => 'L,M,M,J,V,S,D';

  @override
  String get nutritionFieldFoodName => 'Nom de l’aliment';

  @override
  String get nutritionFieldGrams => 'Grammes';

  @override
  String get nutritionFieldCalories => 'Calories';

  @override
  String get scannerStatusAnalyzing => 'ANALYSE EN COURS...';

  @override
  String get scannerStatusIdle => 'SCANNER CELIA';

  @override
  String get scannerFieldFoodName => 'Nom de l’aliment';

  @override
  String get scannerFieldGrams => 'Grammes';

  @override
  String get scannerFieldCalories => 'Calories';

  @override
  String get scannerFieldPro => 'Pro';

  @override
  String get scannerMacroPro => 'PRO';

  @override
  String get scannerMacroCarb => 'CARB';

  @override
  String get scannerMacroFat => 'FAT';

  @override
  String scannerRemainingAfterLogging(int calories, int grams) {
    return 'Il vous reste $calories kcal et ${grams}g de protéines aujourd’hui';
  }

  @override
  String scannerOverTargetAfterLogging(int calories) {
    return '$calories kcal au-dessus de votre objectif quotidien';
  }

  @override
  String get scannerButtonAnalyzing => 'Analyse en cours';

  @override
  String get scannerButtonQuotaNeeded => 'Quota requis';

  @override
  String get scannerButtonScanNow => 'Scanner maintenant';

  @override
  String get scannerButtonLogging => 'Enregistrement';

  @override
  String get scannerButtonLogMeal => 'Enregistrer le repas';

  @override
  String get scannerNoClearFood =>
      'Aucun aliment clairement détecté pour le moment. Essayez avec un meilleur éclairage ou rapprochez-vous.';

  @override
  String get scannerReviewLowConfidence =>
      'Faible confiance — vérifiez les aliments et les portions avant d\'enregistrer.';

  @override
  String get scannerErrorCameraPermission =>
      'L’autorisation d’utiliser la caméra est nécessaire pour scanner les repas.';

  @override
  String get scannerErrorBackendMissing =>
      'Le système de scan des calories n’est pas encore configuré.';

  @override
  String get scannerErrorApiKeyInvalid =>
      'La clé API OpenAI utilisée pour scanner les calories est invalide. Remplacez-la dans l’environnement backend, redéployez, puis réessayez.';

  @override
  String get scannerErrorApiKeyMissing =>
      'Une clé API OpenAI est requise pour scanner les calories. Ajoutez-la dans Vercel, redéployez, puis réessayez.';

  @override
  String get scannerErrorQuotaExhausted =>
      'Les crédits OpenAI pour le scan des calories sont épuisés. Ajoutez des crédits API ou augmentez la limite de facturation, puis réessayez.';

  @override
  String get scannerErrorTimeout =>
      'Celia a besoin de plus de temps pour analyser ce repas. Gardez la caméra immobile et scannez à nouveau.';

  @override
  String get scannerErrorNotSignedIn =>
      'Veuillez vous connecter avant de scanner des repas.';

  @override
  String get scannerErrorMealTableMissing =>
      'La table d’enregistrement des repas n’est pas encore prête. Le résultat du scan est toujours disponible.';

  @override
  String get scannerErrorGeneric =>
      'Celia n’a pas encore pu analyser ce repas. Gardez la caméra immobile, centrez l’aliment et scannez à nouveau.';

  @override
  String nutritionGrams(String grams) {
    return '${grams}g';
  }

  @override
  String nutritionMealSubtitle(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$time · $_temp0';
  }

  @override
  String get nutritionMealDetails => 'Détails du repas';

  @override
  String get nutritionFoodItems => 'Aliments';

  @override
  String nutritionItemSubtitle(int grams, int calories) {
    return '${grams}g · $calories kcal';
  }

  @override
  String get nutritionNeedsOneItem =>
      'Un repas doit contenir au moins un aliment.';

  @override
  String get nutritionMealUpdated => 'Repas mis à jour';

  @override
  String nutritionUpdateFailed(String error) {
    return 'Impossible de mettre à jour le repas : $error';
  }

  @override
  String get nutritionDeleteMealTitle => 'Supprimer le repas ?';

  @override
  String get nutritionDeleteMealBody =>
      'Cette action supprimera le repas de votre historique nutritionnel.';

  @override
  String get nutritionDeleteMeal => 'Supprimer le repas';

  @override
  String nutritionDeleteFailed(String error) {
    return 'Impossible de supprimer le repas : $error';
  }

  @override
  String get nutritionEditFood => 'Modifier l’aliment';

  @override
  String get nutritionSaveFood => 'Enregistrer l’aliment';

  @override
  String get nutritionLoadFailed => 'Impossible de charger les repas';

  @override
  String get nutritionLoadFailedBody =>
      'Tirez vers le bas pour actualiser ou vérifiez la connexion au backend.';

  @override
  String get nutritionNoMeals => 'Aucun repas enregistré';

  @override
  String get nutritionNoMealsBody =>
      'Scannez votre premier repas et Celia constituera votre historique nutritionnel.';

  @override
  String get progressToday => 'Aujourd’hui';

  @override
  String get progressSetGoals =>
      'Définissez vos objectifs nutritionnels pour activer le suivi des calories et des macros.';

  @override
  String progressOfTarget(int target) {
    return 'sur $target kcal';
  }

  @override
  String progressMacroAmount(int consumed, int target) {
    return '$consumed / ${target}g';
  }

  @override
  String progressKcalOver(int calories) {
    return '$calories kcal en trop';
  }

  @override
  String progressKcalLeft(int calories) {
    return '$calories kcal restantes';
  }

  @override
  String get progressProtein => 'Protéines';

  @override
  String get progressCarbs => 'Glucides';

  @override
  String get progressFat => 'Lipides';

  @override
  String get scannerEditItem => 'Modifier l’aliment';

  @override
  String get scannerSaveChanges => 'Enregistrer les modifications';

  @override
  String scannerItemCalories(String name, int calories) {
    return '$name · $calories kcal';
  }

  @override
  String scannerConfidence(int percent, String provider) {
    return 'Fiabilité $percent% · $provider';
  }

  @override
  String scannerMoreItems(int count) {
    return '+ $count aliments supplémentaires inclus dans ce journal de repas';
  }

  @override
  String get scannerIfYouLog => 'Si vous enregistrez ce repas';

  @override
  String scannerAfterLogging(int after, int target) {
    return '$after / $target kcal aujourd’hui';
  }

  @override
  String scannerGramsDecimal(String grams) {
    return '${grams}g';
  }

  @override
  String scannerItemServing(String name, int grams) {
    return '$name · ${grams}g';
  }

  @override
  String get scannerNoMealDetected => 'Aucun repas détecté';

  @override
  String onboardingWelcome(String name) {
    return 'Bienvenue, $name';
  }

  @override
  String get onboardingGender => 'Genre';

  @override
  String get onboardingCalculateGoals => 'Calculer mes objectifs';

  @override
  String get onboardingScanFirstMeal => 'Scanner mon premier repas';

  @override
  String get onboardingExploreRoutines => 'Découvrir les routines';

  @override
  String get onboardingGoHome => 'Accéder à l’accueil';

  @override
  String get onboardingDailyTargets => 'Vos objectifs quotidiens';

  @override
  String onboardingProtein(int grams) {
    return 'Protéines ${grams}g ·';
  }

  @override
  String onboardingMacroTargets(int protein, int carbs, int fat) {
    return 'Protéines ${protein}g • Glucides ${carbs}g • Lipides ${fat}g';
  }

  @override
  String get onboardingTargetsReady =>
      'Vos objectifs nutritionnels quotidiens sont prêts. Choisissez comment commencer.';

  @override
  String get onboardingWeightKg => 'Poids (kg)';

  @override
  String get onboardingHeightCm => 'Taille (cm)';

  @override
  String get onboardingAge => 'Âge';

  @override
  String get onboardingInvalidWeight => 'Saisissez un poids valide en kg.';

  @override
  String get onboardingInvalidHeight => 'Saisissez une taille valide en cm.';

  @override
  String get onboardingInvalidAge =>
      'Saisissez un âge valide entre 13 et 100 ans.';

  @override
  String get onboardingSaveFailed =>
      'Impossible d’enregistrer votre profil nutritionnel.';

  @override
  String get genderMale => 'Homme';

  @override
  String get genderFemale => 'Femme';

  @override
  String get genderOther => 'Autre';

  @override
  String get nutritionSetupTitle => 'Objectifs nutritionnels quotidiens';

  @override
  String get nutritionSetupBody =>
      'Parlez à Celia de votre morphologie afin qu’elle calcule vos calories et macros quotidiennes.';

  @override
  String get nutritionSetupGender => 'Genre';

  @override
  String get nutritionSetupFootnote =>
      'Celia utilise votre poids, votre taille, votre âge et votre genre pour estimer vos objectifs quotidiens de calories et de macros selon un niveau d’activité modéré.';

  @override
  String get nutritionSourcesTitle => 'Comment ces objectifs sont calculés';

  @override
  String get nutritionSourcesBody =>
      'Les calories quotidiennes utilisent l\'équation de dépense énergétique au repos de Mifflin–St Jeor avec un facteur d\'activité physique modérée (environ 1,55). Les protéines sont estimées près de 1,8 g par kg de poids corporel pour les adultes actifs. Les lipides sont fixés près de 25 % des calories, les glucides comblant le reste — dans des fourchettes courantes de recommandations alimentaires.';

  @override
  String get nutritionSourcesDisclaimer =>
      'Ces chiffres sont uniquement des estimations générales de bien-être. Ils ne constituent ni un diagnostic, ni une prescription, ni un substitut aux conseils d\'un clinicien ou d\'un diététicien qualifié.';

  @override
  String get nutritionSetupSave => 'Enregistrer les objectifs';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileCeliaAi => 'Celia AI';

  @override
  String get profileEliteMember => 'Membre';

  @override
  String get profileAccount => 'Compte';

  @override
  String profileSignedInAs(String email) {
    return 'Connecté en tant que :\n$email';
  }

  @override
  String get profileUnknownEmail => 'Inconnu';

  @override
  String get profileDarkMode => 'Mode sombre';

  @override
  String get profileAvatarMode => 'Mode avatar';

  @override
  String get profileAvatarModeSubtitle => 'Parlez à Celia en plein écran';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get profileLogOutTitle => 'Se déconnecter ?';

  @override
  String get profileLogOutBody => 'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get profileLogOut => 'Se déconnecter';

  @override
  String get profileLogOutButton => 'Se déconnecter';

  @override
  String get profileDeleteAccount => 'Supprimer le compte';

  @override
  String get profileDeleteAccountConfirmTitle => 'Supprimer votre compte ?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'Cela supprime définitivement votre compte et toutes vos données, y compris les routines enregistrées, les journaux de repas et l\'historique de chat. Cette action est irréversible.';

  @override
  String get profileDeleteAccountPasswordPrompt =>
      'Saisissez votre mot de passe pour confirmer.';

  @override
  String get profileDeleteAccountPasswordLabel => 'Mot de passe';

  @override
  String get profileDeleteAccountButton => 'Supprimer mon compte';

  @override
  String get profileFavoriteRoutines => 'Routines favorites';

  @override
  String get profileSubscription => 'Abonnement';

  @override
  String get profileNutrition => 'Nutrition';

  @override
  String get profileHelpSupport => 'Aide et assistance';

  @override
  String get profileFriend => 'Ami';

  @override
  String get profileStatSaved => 'Enregistrés';

  @override
  String get profileStatStreak => 'Série';

  @override
  String get profileStatWorkouts => 'Entraînements';

  @override
  String get streakDayOneStarted =>
      'Jour 1 commencé — revenez demain pour prolonger votre série.';

  @override
  String get streakRebuild =>
      'Vous étiez actif hier — enregistrez un repas ou terminez un entraînement aujourd’hui pour reconstruire votre série.';

  @override
  String get streakStart =>
      'Enregistrez un repas ou terminez un entraînement pour commencer votre série active.';

  @override
  String streakLongRun(int days) {
    return 'Série de $days jours ! Continuez à être régulier — Celia suit votre assiduité.';
  }

  @override
  String streakBothLogged(int days) {
    return 'Série de $days jours — entraînement et nutrition enregistrés aujourd’hui.';
  }

  @override
  String streakNeedWorkout(int days) {
    return 'Série de $days jours. Un entraînement rapide compléterait bien votre journée.';
  }

  @override
  String streakNeedMeal(int days) {
    return 'Série de $days jours. Enregistrez un repas pour suivre votre alimentation.';
  }

  @override
  String streakStayActive(int days) {
    return 'Série de $days jours — restez actif aujourd’hui.';
  }

  @override
  String get editProfileTitle => 'Modifier le profil';

  @override
  String get editProfileName => 'Nom';

  @override
  String get editProfileFootnote =>
      'Les modifications sont enregistrées dans votre compte et s’afficheront dans Accueil/Profil.';

  @override
  String get editProfileSaveFailed =>
      'Impossible de mettre à jour le profil. Veuillez réessayer.';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSystem => 'Langue de l’appareil';

  @override
  String get languageSystemSubtitle =>
      'Utiliser la langue définie sur votre téléphone';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageSpanish => 'Espagnol';

  @override
  String get insightStartFuelingTitle =>
      'Commencez à vous alimenter aujourd’hui';

  @override
  String get insightStartFuelingBody =>
      'Il vous reste tout votre budget calorique. Scannez ou enregistrez votre premier repas pour rester sur la bonne voie.';

  @override
  String get insightAboveTargetTitle => 'Objectif dépassé aujourd’hui';

  @override
  String insightAboveTargetBody(int calories) {
    return 'Vous dépassez votre objectif quotidien de $calories kcal. Optez pour un dîner plus léger ou ajoutez un court entraînement.';
  }

  @override
  String get insightLowProteinTitle => 'Protéines encore insuffisantes';

  @override
  String insightLowProteinBody(int grams) {
    return 'Il vous manque encore environ ${grams}g de protéines aujourd’hui pour atteindre votre objectif.';
  }

  @override
  String get insightAlmostThereTitle => 'Objectif presque atteint';

  @override
  String insightAlmostThereBody(int calories) {
    return 'Il vous reste $calories kcal aujourd’hui. Une collation équilibrée devrait parfaitement convenir.';
  }

  @override
  String get insightOnTrackTitle => 'Bonne journée jusqu’ici';

  @override
  String insightOnTrackBody(int calories, int grams) {
    return 'Il vous reste $calories kcal et ${grams}g de protéines pour atteindre vos objectifs quotidiens.';
  }

  @override
  String get insightWeeklyRhythmTitle => 'Trouvez votre rythme hebdomadaire';

  @override
  String get insightWeeklyRhythmBody =>
      'Enregistrez vos repas tout au long de la semaine pour que Celia puisse repérer vos habitudes et mieux vous guider.';

  @override
  String get insightWeeklyTrendTitle => 'Tendance hebdomadaire';

  @override
  String insightWeeklyTrendBody(int days, int average, String direction) {
    return 'Vous avez enregistré des repas pendant $days des 7 derniers jours, avec une moyenne de $average kcal — $direction.';
  }

  @override
  String get insightTrendOnTarget => 'tout près de votre objectif quotidien';

  @override
  String insightTrendAbove(int delta) {
    return '$delta kcal au-dessus de votre objectif en moyenne';
  }

  @override
  String insightTrendBelow(int delta) {
    return '$delta kcal en dessous de votre objectif en moyenne';
  }

  @override
  String get insightsSectionTitle => 'Analyses Celia';

  @override
  String get bodyScanTitle => 'Analyse corporelle';

  @override
  String get bodyScanContinue => 'Continuer';

  @override
  String get bodyScanDone => 'Terminé';

  @override
  String get bodyScanConsentTitle => 'Avant l’analyse';

  @override
  String get bodyScanConsentBody =>
      'Une analyse corporelle estime votre composition corporelle à partir de deux photos. Voici exactement ce qui leur arrive.';

  @override
  String get bodyScanConsentPhotosTitle => 'Deux photos, prises par vous';

  @override
  String get bodyScanConsentPhotosBody =>
      'Une de face, l’autre depuis votre côté droit. Portez des vêtements près du corps afin que votre silhouette soit bien visible.';

  @override
  String get bodyScanConsentProcessingTitle => 'Analysées par Bodygram';

  @override
  String get bodyScanConsentProcessingBody =>
      'Vos photos sont envoyées à notre prestataire d’analyse, Bodygram, afin d’estimer vos mensurations. Elles ne sont utilisées à aucune autre fin.';

  @override
  String get bodyScanConsentStorageTitle =>
      'Vos photos ne sont jamais conservées';

  @override
  String get bodyScanConsentStorageBody =>
      'Celia ne les conserve pas. Seules les mesures de l\'analyse sont enregistrées dans votre compte. La suppression de votre compte les supprime également.';

  @override
  String get bodyScanConsentAgeTitle => 'Vous devez avoir 18 ans ou plus';

  @override
  String get bodyScanConsentAgeBody =>
      'L’analyse corporelle n’est pas disponible pour les moins de 18 ans.';

  @override
  String get bodyScanConsentAgree =>
      'Je comprends et j’accepte que mes photos soient analysées';

  @override
  String get bodyScanStatsTitle => 'Confirmez vos informations';

  @override
  String get bodyScanStatsBody =>
      'Elles alimentent directement l’estimation : un poids qui n’est plus à jour faussera vos résultats.';

  @override
  String get bodyScanStatsHeight => 'Taille';

  @override
  String get bodyScanStatsWeight => 'Poids';

  @override
  String get bodyScanStatsAge => 'Âge';

  @override
  String get bodyScanStatsSex => 'Sexe';

  @override
  String get bodyScanStatsSexNote =>
      'Le modèle d’analyse repose uniquement sur deux groupes de référence. Choisissez celui qui correspond le mieux à votre corps ; cela influence l’estimation, pas la façon dont Celia vous traite.';

  @override
  String get bodyScanStatsFemale => 'Femme';

  @override
  String get bodyScanStatsMale => 'Homme';

  @override
  String get bodyScanStatsInvalid =>
      'Saisissez une taille, un poids et un âge valides. Vous devez avoir 18 ans ou plus pour effectuer une analyse.';

  @override
  String get bodyScanCaptureFrontTitle => 'Faites face à la caméra selfie';

  @override
  String get bodyScanCaptureRightTitle =>
      'Tournez-vous vers la gauche, côté droit face à la caméra';

  @override
  String get bodyScanCaptureHowTo =>
      'Placez le téléphone au sol ou sur une surface basse, penchez-le légèrement en arrière (contre un mur, c’est idéal), puis reculez de 2 à 3 m jusqu’à ce que tout votre corps tienne dans le contour à l’écran. Vous devez vous voir en direct — c’est ainsi que vous savez que le cadrage est bon.';

  @override
  String get bodyScanCaptureTips =>
      'Vêtements près du corps, arrière-plan uni, lumière uniforme et suffisante, bras légèrement écartés du corps.';

  @override
  String get bodyScanLevelOk => 'Téléphone bien droit — restez immobile';

  @override
  String get bodyScanLevelTilt =>
      'Redressez le téléphone pour qu’il soit vertical';

  @override
  String get bodyScanSavingPhoto => 'Enregistrement de la photo…';

  @override
  String get bodyScanPoseFront => 'De face';

  @override
  String get bodyScanPoseRight => 'Côté droit';

  @override
  String get bodyScanStartTimer => 'Lancer le minuteur';

  @override
  String get bodyScanCancelTimer => 'Annuler le minuteur';

  @override
  String get bodyScanRetake => 'Reprendre';

  @override
  String get bodyScanNextPose => 'Photo suivante';

  @override
  String get bodyScanGetResults => 'Obtenir mes résultats';

  @override
  String get bodyScanProcessingTitle => 'Analyse de votre scan';

  @override
  String get bodyScanProcessingBody =>
      'Estimation de vos mensurations. Cela prend jusqu’à une minute.';

  @override
  String get bodyScanResultTitle => 'Votre analyse corporelle';

  @override
  String get bodyScanResultSubtitle =>
      'Estimée à partir de vos photos. À utiliser de préférence pour suivre une tendance au fil du temps.';

  @override
  String get bodyScanBodyFat => 'Masse grasse';

  @override
  String get bodyScanLeanMass => 'Masse maigre';

  @override
  String get bodyScanFatMass => 'Masse grasse';

  @override
  String get bodyScanWaist => 'Tour de taille';

  @override
  String get bodyScanHip => 'Hanches';

  @override
  String get bodyScanChest => 'Tour de poitrine';

  @override
  String get bodyScanWaistToHip => 'Rapport taille-hanches';

  @override
  String get bodyScanMoreMeasurements => 'Autres mensurations';

  @override
  String get bodyScanNeck => 'Cou';

  @override
  String get bodyScanUnderBust => 'Sous la poitrine';

  @override
  String get bodyScanBelly => 'Ventre';

  @override
  String get bodyScanUpperArm => 'Bras';

  @override
  String get bodyScanForearm => 'Avant-bras';

  @override
  String get bodyScanWrist => 'Poignet';

  @override
  String get bodyScanThigh => 'Cuisse';

  @override
  String get bodyScanMidThigh => 'Mi-cuisse';

  @override
  String get bodyScanKnee => 'Genou';

  @override
  String get bodyScanCalf => 'Mollet';

  @override
  String bodyScanQuotaRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans restants pour cette période',
      one: '1 scan restant pour cette période',
      zero: 'Aucun scan restant pour cette période',
    );
    return '$_temp0';
  }

  @override
  String get bodyScanEmptyTitle => 'Voyez comment votre corps évolue';

  @override
  String get bodyScanEmptyBody =>
      'Deux photos vous donnent une estimation de votre masse grasse, de votre masse maigre et de vos principales mensurations, sur un dessin du corps que vous pouvez comparer au fil du temps.';

  @override
  String get bodyScanLatestTitle => 'Dernier scan';

  @override
  String get bodyScanHistoryTitle => 'Scans précédents';

  @override
  String get bodyScanStartCta => 'Commencer un scan corporel';

  @override
  String get bodyScanRescanCta => 'Scanner à nouveau';

  @override
  String get bodyScanRescanHint =>
      'La composition corporelle évolue lentement. Scanner environ une fois par mois permet une comparaison plus pertinente.';

  @override
  String bodyScanDeltaSinceLast(String value) {
    return '$value% de variation depuis votre dernier scan';
  }

  @override
  String get bodyScanNoComposition => 'Aucune estimation';

  @override
  String get bodyScanSourcesTitle => 'Comment cette estimation est établie';

  @override
  String get bodyScanSourcesBody =>
      'Vos photos servent à estimer la forme de votre corps. La masse grasse et la masse maigre sont estimées à partir de cette forme, ainsi que de votre taille, votre poids, votre âge et votre sexe. La masse maigre comprend les muscles, l’eau, les os et les organes, et pas uniquement les protéines.';

  @override
  String get bodyScanDisclaimer =>
      'Il s’agit d’estimations, pas de mesures médicales. Les études sur cette méthode font état d’une erreur moyenne d’environ 3,5 % de masse grasse par rapport à un scan DXA clinique, et la concordance est moins bonne pour suivre une évolution que pour une mesure unique. Ne pas utiliser à des fins de diagnostic. Parlez à un professionnel de santé de vos décisions concernant votre santé.';

  @override
  String get bodyScanErrorCameraPermission =>
      'Celia a besoin d’accéder à l’appareil photo pour scanner votre corps.';

  @override
  String get bodyScanErrorNoCamera =>
      'Aucun appareil photo n’est disponible sur cet appareil.';

  @override
  String get bodyScanErrorFraming =>
      'Votre corps entier doit être dans le cadre. Éloignez le téléphone et vérifiez que votre tête et vos pieds sont visibles.';

  @override
  String get bodyScanErrorQuality =>
      'Les photos étaient trop sombres ou trop floues. Choisissez un éclairage plus lumineux et uniforme, et ne bougez pas pendant le compte à rebours.';

  @override
  String get bodyScanErrorPose =>
      'Votre position n’était pas tout à fait correcte. Tenez-vous droit face à l’appareil photo, les bras légèrement écartés du corps, puis tournez-vous complètement vers votre droite pour la deuxième photo.';

  @override
  String get bodyScanErrorClothing =>
      'Les vêtements amples masquent votre silhouette. Des vêtements près du corps permettent d’obtenir un scan exploitable.';

  @override
  String get bodyScanErrorPhotoUnknown =>
      'Ces photos n’ont pas pu être utilisées. Assurez-vous que tout votre corps est dans le contour, avec une bonne lumière, puis réessayez.';

  @override
  String get bodyScanErrorCaptureFailed =>
      'Impossible d’enregistrer cette photo. Relancez le minuteur et réessayez.';

  @override
  String get bodyScanErrorPhotosTooLarge =>
      'Ces photos étaient trop volumineuses pour être importées. Réessayez.';

  @override
  String get bodyScanErrorQuota =>
      'Vous n\'avez plus de scans corporels. Achetez-en un ou saisissez un code gratuit pour continuer.';

  @override
  String get bodyScanPaywallTitle => 'Accès au scan corporel';

  @override
  String get bodyScanPaywallHeadline => 'Acheter un scan corporel';

  @override
  String get bodyScanPaywallBody =>
      'Chaque scan est un achat dans le store. L\'abonnement Premium n\'inclut pas les scans corporels — tout le monde peut les acheter séparément.';

  @override
  String bodyScanPaywallRemaining(int count) {
    return 'Scans disponibles : $count';
  }

  @override
  String bodyScanPaywallBuy(String price) {
    return 'Acheter 1 scan · $price';
  }

  @override
  String get bodyScanPaywallPriceFallback => '€7.99';

  @override
  String get bodyScanPaywallStoreUnavailable =>
      'Le produit du store n\'est pas encore disponible sur cet appareil. Vous pouvez toujours saisir un code ci-dessous.';

  @override
  String get bodyScanPaywallCodeTitle => 'Vous avez un code gratuit ?';

  @override
  String get bodyScanPaywallCodeBody =>
      'Les coachs et les essais peuvent débloquer des scans avec un code. Saisissez-le ici.';

  @override
  String get bodyScanPaywallCodeHint => 'CODE';

  @override
  String get bodyScanPaywallRedeem => 'Utiliser le code';

  @override
  String get bodyScanPaywallLoadFailed =>
      'Impossible de charger l\'accès au scan. Réessayez.';

  @override
  String get bodyScanPaywallPurchaseFailed =>
      'L\'achat n\'a pas pu être finalisé. Réessayez.';

  @override
  String bodyScanPaywallPurchaseOk(int count) {
    return 'Scan débloqué. Vous en avez maintenant $count disponible(s).';
  }

  @override
  String bodyScanPaywallRedeemOk(int granted, int remaining) {
    return 'Code accepté. $granted scan(s) ajouté(s). Vous en avez maintenant $remaining disponible(s).';
  }

  @override
  String get bodyScanPaywallRedeemFailed => 'Ce code n\'a pas pu être utilisé.';

  @override
  String get bodyScanPaywallOpen => 'Acheter ou utiliser un code';

  @override
  String get bodyScanErrorAge =>
      'Le scan corporel est disponible uniquement pour les utilisateurs âgés de 18 ans et plus.';

  @override
  String get bodyScanErrorStats =>
      'Vérifiez votre taille, votre poids, votre âge et votre sexe, puis réessayez.';

  @override
  String get bodyScanErrorSignedIn => 'Veuillez vous reconnecter pour scanner.';

  @override
  String get bodyScanErrorUnavailable =>
      'Le scan corporel n’est pas disponible pour le moment.';

  @override
  String get bodyScanErrorNetwork =>
      'Celia n’a pas pu être jointe. Vérifiez votre connexion et réessayez.';

  @override
  String get bodyScanErrorServer =>
      'Un problème est survenu lors de votre scan. Veuillez réessayer.';

  @override
  String get bodyScanErrorLoadHistory =>
      'Impossible de charger vos scans précédents.';

  @override
  String get profileBodyScan => 'Scan corporel';

  @override
  String get homeBodyScan => 'Scan corporel';

  @override
  String get homeBodyScanSubtitle =>
      'Estimez votre masse grasse à partir de deux photos';

  @override
  String obStepOf(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get obBack => 'Retour';

  @override
  String get obSkip => 'Passer';

  @override
  String get obYes => 'Oui';

  @override
  String get obNo => 'Non';

  @override
  String get obOptional => 'Facultatif';

  @override
  String get obAddHint => 'Saisissez puis appuyez sur entrée pour ajouter';

  @override
  String get obFinish => 'Commencer avec Celia';

  @override
  String get obAnswerRequired => 'Veuillez répondre pour continuer';

  @override
  String get obConsentTitle => 'Avant de commencer';

  @override
  String get obConsentBody =>
      'Celia construit vos plans de nutrition, d\'entraînement et de coaching à partir de vos réponses. Vous pourrez les modifier plus tard dans votre profil.';

  @override
  String get obDisclaimerTitle => 'Ce ne sont pas des conseils médicaux';

  @override
  String get obDisclaimerBody =>
      'Celia est un coach de bien-être, pas un médecin. Elle ne diagnostique pas, ne traite pas et ne prescrit pas. Consultez un professionnel de santé avant de modifier votre alimentation ou votre entraînement si vous êtes enceinte, blessé ou suivi pour une pathologie.';

  @override
  String get obAcceptTerms =>
      'J\'accepte les conditions générales et la politique de confidentialité';

  @override
  String get obAcceptDisclaimer =>
      'Je comprends que Celia ne fournit pas de conseils médicaux';

  @override
  String get obConsentRequired => 'Acceptez les deux pour continuer';

  @override
  String get obPhysicalTitle => 'Votre corps';

  @override
  String get obPhysicalBody =>
      'Sert à estimer l\'énergie que vous brûlez au repos.';

  @override
  String get obBmrTitle => 'Métabolisme de base estimé';

  @override
  String obBmrValue(int kcal) {
    return '$kcal kcal par jour au repos';
  }

  @override
  String get obBmrExplainer =>
      'Formule de Mifflin–St Jeor. Votre objectif quotidien y ajoute votre activité et votre but.';

  @override
  String get obGoalTitle => 'Votre objectif principal';

  @override
  String get obGoalBody =>
      'Cela détermine si votre plan est en déficit, en maintien ou en surplus.';

  @override
  String get obGoalLoseWeight => 'Perdre du poids';

  @override
  String get obGoalGainWeight => 'Prendre du poids';

  @override
  String get obGoalBuildMuscle => 'Prendre du muscle';

  @override
  String get obNutritionTitle => 'Nutrition';

  @override
  String get obDietPattern => 'Comment mangez-vous ?';

  @override
  String get obDietOmnivore => 'Sans restriction';

  @override
  String get obDietVegetarian => 'Végétarien';

  @override
  String get obDietVegan => 'Végétalien';

  @override
  String get obDietPescatarian => 'Pescétarien';

  @override
  String get obIntolerances => 'Intolérances';

  @override
  String get obIntoleranceGluten => 'Gluten / maladie cœliaque';

  @override
  String get obIntoleranceLactose => 'Lactose';

  @override
  String get obIntoleranceFructose => 'Fructose';

  @override
  String get obAllergiesLabel => 'Allergies alimentaires';

  @override
  String get obEatingDisorderQuestion =>
      'Avez-vous déjà été suivi pour un trouble alimentaire ?';

  @override
  String get obEatingDisorderWhy =>
      'Si oui, Celia maintient vos calories au niveau d\'entretien au lieu de proposer un déficit, et évite le langage centré sur le poids.';

  @override
  String get obNutritionMode => 'Qui planifie vos repas ?';

  @override
  String get obModeAutomatic => 'Celia planifie pour moi';

  @override
  String get obModeManual => 'Je planifie moi-même';

  @override
  String get obWaterTarget => 'Objectif d\'eau quotidien (ml)';

  @override
  String get obTrainingTitle => 'Entraînement';

  @override
  String get obTrainingLocation => 'Où allez-vous vous entraîner ?';

  @override
  String get obLocationHome => 'À la maison';

  @override
  String get obLocationGym => 'En salle';

  @override
  String get obLocationBoth => 'Les deux';

  @override
  String get obInjuriesLabel => 'Blessures ou zones à éviter';

  @override
  String get obInjuryKnee => 'Genou';

  @override
  String get obInjuryLowerBack => 'Lombaires';

  @override
  String get obInjuryShoulder => 'Épaule';

  @override
  String get obInjuryNeck => 'Nuque';

  @override
  String get obInjuryAnkle => 'Cheville';

  @override
  String get obInjuryWrist => 'Poignet';

  @override
  String get obConditionsLabel => 'Problèmes de santé';

  @override
  String get obConditionHypertension => 'Hypertension';

  @override
  String get obConditionDiabetes => 'Diabète';

  @override
  String get obConditionAsthma => 'Asthme';

  @override
  String get obConditionHeart => 'Problème cardiaque';

  @override
  String get obConditionPregnancy => 'Grossesse ou post-partum';

  @override
  String get obFitnessGoalLabel => 'Qu\'attendez-vous de l\'entraînement ?';

  @override
  String get obFitnessLoseFat => 'Perdre de la graisse';

  @override
  String get obFitnessStrength => 'Gagner en force';

  @override
  String get obFitnessTone => 'Me tonifier';

  @override
  String get obFitnessHealth => 'Santé générale';

  @override
  String get obFitnessTactical => 'Performance';

  @override
  String get obFitnessCustom => 'Autre chose';

  @override
  String get obOutcomesLabel =>
      'Sur quoi d\'autre Celia doit-elle travailler ?';

  @override
  String get obOutcomeStress => 'Stress';

  @override
  String get obOutcomeSleep => 'Sommeil';

  @override
  String get obOutcomeEnergy => 'Énergie';

  @override
  String get obOutcomeHabits => 'Habitudes';

  @override
  String get obOutcomeConfidence => 'Confiance en soi';

  @override
  String get obIntensityLabel => 'À quelle intensité voulez-vous aller ?';

  @override
  String get obIntensityEasy => 'Facile';

  @override
  String get obIntensityModerate => 'Modérée';

  @override
  String get obIntensityIntense => 'Intense';

  @override
  String get obExperienceLabel => 'Quelle est votre expérience ?';

  @override
  String get obExperienceBeginner => 'Je débute';

  @override
  String get obExperienceRegular => 'Je m\'entraîne régulièrement';

  @override
  String get obPlanningMode => 'Qui planifie vos séances ?';

  @override
  String get obMinutesPerDay => 'Minutes par séance';

  @override
  String obMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get obPreferredTime => 'Heure préférée';

  @override
  String get obPickTime => 'Choisir une heure';

  @override
  String get obCoachingTitle => 'Coaching de vie';

  @override
  String get obMoodQuestion => 'Comment vous sentez-vous ces derniers temps ?';

  @override
  String get obMoodGreat => 'Très bien';

  @override
  String get obMoodOkay => 'Ça va';

  @override
  String get obMoodTired => 'Fatigué';

  @override
  String get obMoodStressed => 'Stressé';

  @override
  String get obMoodLow => 'Déprimé';

  @override
  String get obCoachingFocusLabel =>
      'Quelque chose sur quoi vous aimeriez travailler ?';

  @override
  String get obCoachingFocusHint => 'Une phrase suffit';

  @override
  String get obNotificationsTitle => 'Notifications';

  @override
  String get obNotificationsBody =>
      'Choisissez ce que vous voulez recevoir. Vous pourrez le modifier à tout moment.';

  @override
  String get obNotifyMeals => 'Rappels de repas';

  @override
  String get obNotifyWorkouts => 'Rappels d\'entraînement';

  @override
  String get obNotifyWater => 'Rappels d\'hydratation';

  @override
  String get obNotifyProgress => 'Progrès hebdomadaire';

  @override
  String get obNotifyCoach => 'Messages de Celia';

  @override
  String get obNotificationsPending =>
      'Nous enregistrons vos choix dès maintenant. Les rappels arriveront lorsque l\'envoi sera activé dans une prochaine mise à jour.';

  @override
  String get obWearablesTitle => 'Connecter un objet connecté';

  @override
  String get obWearablesBody =>
      'Facultatif. Dites-nous ce que vous utilisez et nous le connecterons dès que ce sera prêt.';

  @override
  String get obWearableNone => 'Pas maintenant';

  @override
  String obSummaryTitle(String name) {
    return 'Tout est prêt, $name';
  }

  @override
  String get obSummaryBody => 'Voici ce que Celia utilisera pour vos plans.';

  @override
  String get obSummaryGoal => 'Objectif';

  @override
  String get obSummaryNutrition => 'Nutrition';

  @override
  String get obSummaryTraining => 'Entraînement';

  @override
  String get obSummaryCoaching => 'Coaching';

  @override
  String get obSummaryEditLater =>
      'Vous pourrez tout modifier plus tard dans votre profil.';

  @override
  String get obFirstRecommendation => 'Votre première étape aujourd\'hui';

  @override
  String obRecoCalories(int kcal, int protein) {
    return 'Visez environ $kcal kcal aujourd\'hui, avec $protein g de protéines.';
  }

  @override
  String obRecoTraining(int minutes) {
    return 'Faites une séance de $minutes minutes : Celia choisit les exercices.';
  }

  @override
  String obRecoWater(int ml) {
    return 'Buvez $ml ml d\'eau.';
  }

  @override
  String get obRecoCheckIn =>
      'Prenez cinq minutes pour faire le point sur votre ressenti.';

  @override
  String get obEquipmentMode => 'Entraînez-vous avec du matériel ?';

  @override
  String get obEquipmentBodyweight => 'Poids du corps uniquement';

  @override
  String get obEquipmentWith => 'Avec matériel';

  @override
  String get obEquipmentWhich => 'De quoi disposez-vous ?';

  @override
  String get obEquipmentRequired =>
      'Choisissez poids du corps ou au moins un équipement';

  @override
  String get obEquipDumbbell => 'Haltères';

  @override
  String get obEquipBarbell => 'Barre';

  @override
  String get obEquipKettlebell => 'Kettlebell';

  @override
  String get obEquipBand => 'Bandes de résistance';

  @override
  String get obEquipCable => 'Poulie';

  @override
  String get obEquipMachine => 'Machines de salle';

  @override
  String get obEquipPullUpBar => 'Barre de traction';

  @override
  String get obEquipJumpRope => 'Corde à sauter';

  @override
  String get obEquipMat => 'Tapis de yoga';

  @override
  String get genEquipmentMode => 'Matériel';

  @override
  String get genEquipmentBodyweight => 'Poids du corps uniquement';

  @override
  String get genEquipmentWith => 'Avec matériel';

  @override
  String get profileMemory => 'Ce que Celia retient';

  @override
  String get memoryTitle => 'Ce que Celia retient';

  @override
  String get memoryIntro =>
      'Celia se souvient de vous automatiquement dans le chat et en mode Avatar : qui vous êtes, ce que vous faites et ce dont vous avez parlé. Vous pouvez tout supprimer ici.';

  @override
  String get memoryFactsHeading => 'Faits retenus';

  @override
  String get memorySavedExplicit => 'Retenu';

  @override
  String memoryLearnedFact(String category) {
    return 'Retenu · $category';
  }

  @override
  String get memoryEpisodesHeading => 'Conversations récentes';

  @override
  String get memoryEmpty => 'Celia n\'a encore rien retenu.';

  @override
  String get memoryLoadError => 'Impossible de charger ce que Celia retient.';

  @override
  String get memoryDeleteError => 'Impossible de supprimer ce souvenir.';

  @override
  String get memoryClearAll => 'Tout effacer';

  @override
  String get memoryClearConfirmTitle => 'Effacer tout ce que Celia retient ?';

  @override
  String get memoryClearConfirmBody =>
      'Cela supprime les faits et résumés de conversation. L\'historique de chat reste. Cette action est irréversible.';

  @override
  String get memoryClearConfirmButton => 'Effacer la mémoire';

  @override
  String get memoryCleared => 'Mémoire effacée.';

  @override
  String get memoryFromChat => 'Depuis le chat';

  @override
  String get memoryFromAvatar => 'Depuis le mode Avatar';

  @override
  String get memoryDeleteFact => 'Supprimer ce fait';

  @override
  String get memoryDeleteEpisode => 'Supprimer ce résumé';
}
