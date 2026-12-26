// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Celia Integral Coach';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionSave => 'Salva';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get actionEdit => 'Modifica';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get actionDone => 'Fatto';

  @override
  String get actionClose => 'Chiudi';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionSeeAll => 'Vedi tutto';

  @override
  String get actionYesDoIt => 'Sì, fallo';

  @override
  String get actionNotNow => 'Non ora';

  @override
  String get loadingPreparing => 'Celia si sta preparando...';

  @override
  String get loadingGeneric => 'Caricamento...';

  @override
  String get errorGeneric => 'Qualcosa è andato storto. Riprova.';

  @override
  String get errorCanceled => 'Azione annullata.';

  @override
  String get errorTooManyRequests =>
      'Troppi tentativi. Attendi un minuto e riprova.';

  @override
  String get errorNetwork => 'Controlla la connessione a internet e riprova.';

  @override
  String get errorBadCredentials => 'Email o password errata.';

  @override
  String get errorEmailInUse =>
      'Questa email è già in uso. Prova invece ad accedere.';

  @override
  String get errorWeakPassword => 'Usa una password più sicura e riprova.';

  @override
  String get errorInvalidEmail => 'Inserisci un indirizzo email valido.';

  @override
  String get errorNoPermission => 'Non hai l\'autorizzazione per farlo.';

  @override
  String get errorNotSignedIn => 'Accedi e riprova.';

  @override
  String get errorDeleteAccount =>
      'Non siamo riusciti a eliminare il tuo account. Riprova.';

  @override
  String get errorNoConversation => 'Avvia una nuova chat per continuare.';

  @override
  String get errorNoPlayableVideos =>
      'Non sono ancora disponibili video riproducibili per questa routine.';

  @override
  String get errorLoadRoutines =>
      'Non è stato possibile caricare le routine. Riprova.';

  @override
  String get errorLoadSavedRoutines =>
      'Non è stato possibile caricare le routine salvate. Riprova.';

  @override
  String get errorGenerateRoutine =>
      'Non è stato possibile generare una routine. Riprova.';

  @override
  String get errorLoadChats =>
      'Non è stato possibile caricare le chat salvate.';

  @override
  String get errorCeliaUnavailable =>
      'Celia non è al momento disponibile. Riprova.';

  @override
  String get errorOpenConversation =>
      'Non è stato possibile aprire la conversazione.';

  @override
  String get errorDeleteConversation =>
      'Non è stato possibile eliminare questa conversazione. Riprova.';

  @override
  String get errorSignIn => 'Non è stato possibile accedere. Riprova.';

  @override
  String get errorCreateAccount =>
      'Non è stato possibile creare il tuo account. Riprova.';

  @override
  String get errorSendResetEmail =>
      'Non è stato possibile inviare l\'email di reimpostazione. Riprova.';

  @override
  String get errorSendVerificationEmail =>
      'Non è stato possibile inviare l\'email di verifica. Riprova.';

  @override
  String get errorGoogleSignIn => 'Accesso con Google non riuscito. Riprova.';

  @override
  String get errorAppleSignIn => 'Accesso con Apple non riuscito. Riprova.';

  @override
  String get errorRefreshNutrition =>
      'Non è stato possibile aggiornare i dati nutrizionali.';

  @override
  String get errorLoadNutritionProfile =>
      'Non è stato possibile caricare il tuo profilo nutrizionale.';

  @override
  String get startupErrorTitle => 'Impossibile avviare l\'app';

  @override
  String get startupErrorBody =>
      'Chiudi e riapri l\'app. Se il problema persiste, contatta l\'assistenza.';

  @override
  String get authTagline => 'Il tuo compagno di fitness';

  @override
  String get authSignUp => 'Registrati';

  @override
  String get authLogIn => 'Accedi';

  @override
  String authVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get authForgotPassword => 'Hai dimenticato la password?';

  @override
  String get authOr => 'OPPURE';

  @override
  String get authContinueWithGoogle => 'Continua con Google';

  @override
  String get authContinueWithApple => 'Continua con Apple';

  @override
  String get authAuthenticating => 'Autenticazione...';

  @override
  String get authEnterYourName => 'Inserisci il tuo nome.';

  @override
  String get authNeedAccount => 'Non hai un account? Registrati';

  @override
  String get authHaveAccount => 'Hai già un account? Accedi';

  @override
  String get authFieldName => 'Il tuo nome';

  @override
  String get authFieldEmail => 'Email';

  @override
  String get authFieldPassword => 'Password';

  @override
  String get verifyEmailTitle => 'Verifica la tua email';

  @override
  String get verifyEmailHeading => 'Controlla la posta in arrivo';

  @override
  String get verifyEmailBody =>
      'Un link di verifica è stato inviato alla tua email.';

  @override
  String get verifyEmailSent => 'Email di verifica inviata!';

  @override
  String get verifyEmailContinue => 'Ho verificato, continua';

  @override
  String get verifyEmailSignOut => 'Esci';

  @override
  String get verifyEmailSending => 'Invio...';

  @override
  String get verifyEmailResend => 'Invia di nuovo l\'email di verifica';

  @override
  String verifyEmailResendIn(int seconds) {
    return 'Invia di nuovo tra ${seconds}s';
  }

  @override
  String verifyEmailAddress(String email) {
    return 'Email: $email';
  }

  @override
  String get forgotPasswordTitle => 'Password dimenticata';

  @override
  String get forgotPasswordBody =>
      'Inserisci la tua email per ricevere un link per reimpostare la password.';

  @override
  String get forgotPasswordEmptyEmail => 'Inserisci un\'email';

  @override
  String get forgotPasswordSent => 'Email per reimpostare la password inviata.';

  @override
  String get forgotPasswordSend => 'Invia link di reimpostazione';

  @override
  String get forgotPasswordSending => 'Invio...';

  @override
  String get nameSetupTitle => 'Come vuoi che Celia ti chiami?';

  @override
  String get nameSetupBody =>
      'Usiamo il tuo nome in tutta l\'app per rendere il coaching più personale.';

  @override
  String get nameSetupSaveFailed => 'Impossibile salvare il tuo nome. Riprova.';

  @override
  String get homeGoodMorning => 'Buongiorno,';

  @override
  String get homeCeliaActive => 'CELIA ATTIVA';

  @override
  String get homeGenerateRoutine =>
      'Genera la tua\nroutine\npersonalizzata con l\'IA';

  @override
  String get homeCreateRoutine => 'Crea routine';

  @override
  String get homeQuickActions => 'Azioni rapide';

  @override
  String get homeUpNext => 'In arrivo';

  @override
  String get homeNoUpcoming =>
      'Ancora nessuna routine in programma.\nCreane una o esplora la libreria.';

  @override
  String get homeChatWithCelia => 'Chatta con Celia';

  @override
  String get homeChatSubtitle => 'Chiedi della tua tecnica o della tua dieta';

  @override
  String get homeScanMeal => 'Scansiona pasto';

  @override
  String get homeScanMealSubtitle => 'Identifica cibi e calorie';

  @override
  String get homeNutrition => 'Nutrizione';

  @override
  String get homeNutritionSubtitle => 'Visualizza calorie, macro e pasti';

  @override
  String get homeBrowseLibrary => 'Esplora\nlibreria';

  @override
  String get homeTrackProgress => 'Monitora\ni progressi';

  @override
  String get chatTitle => 'Coach Celia';

  @override
  String get chatEmptyPrompt =>
      'Come posso aiutarti\na rimetterti in forma oggi?';

  @override
  String get chatYourChats => 'Le tue chat';

  @override
  String get chatNoSavedChats => 'Nessuna chat salvata.';

  @override
  String get chatHistory => 'Cronologia chat';

  @override
  String get chatNew => 'Nuova chat';

  @override
  String get chatOpening => 'Apertura chat...';

  @override
  String get chatScanAMeal => 'Scansiona un pasto';

  @override
  String get chatInputHint =>
      'Chiedi a Celia qualsiasi cosa sul tuo allenamento...';

  @override
  String get chatMicTooltip => 'Tieni premuto per parlare';

  @override
  String get chatListening => 'In ascolto…';

  @override
  String get chatMicDenied =>
      'Serve l\'accesso al microfono per parlare con Celia.';

  @override
  String get chatSpeechUnavailable =>
      'Il riconoscimento vocale non è disponibile su questo dispositivo.';

  @override
  String get chatVoiceEmpty =>
      'Couldn\'t catch that. Hold the mic a bit longer and speak clearly.';

  @override
  String get chatVoiceFailed =>
      'Voice failed. Check your connection and try again.';

  @override
  String get avatarModeReady => 'Pronta';

  @override
  String get avatarModeGreeting =>
      'Ciao! Sono Celia. Pronto ad allenarti, registrare un pasto o pianificare la tua giornata?';

  @override
  String avatarModeGreetingNamed(String name) {
    return 'Ciao $name! Sono Celia. Pronto ad allenarti, registrare un pasto o pianificare la tua giornata?';
  }

  @override
  String get avatarModeThinking => 'Sta pensando…';

  @override
  String get avatarModeSpeaking => 'Sta parlando…';

  @override
  String get avatarModeHoldToTalk => 'Tieni premuto per parlare';

  @override
  String get avatarModeExit => 'Modalità manuale';

  @override
  String get avatarModeConfirmTitle => 'Confermare con Celia?';

  @override
  String get avatarModeConfirmBody =>
      'Celia vuole salvare qualcosa. Consentire?';

  @override
  String get avatarModeConfirmYes => 'Consenti';

  @override
  String get chatCouldNotOpenRoutine => 'Impossibile aprire questa routine';

  @override
  String get chatThisRoutine => 'questa routine';

  @override
  String get chatThisMeal => 'questo pasto';

  @override
  String get chatYourRoutine => 'La tua routine';

  @override
  String chatMoreExercises(int count) {
    return '+ $count altri';
  }

  @override
  String get chatEmptySubtitle =>
      'Chiedi del tuo allenamento, della tua alimentazione o dei tuoi progressi.';

  @override
  String chatLoggedToday(int calories) {
    return 'Oggi hai registrato $calories kcal.';
  }

  @override
  String get chatSuggestionHiit => 'Crea una routine HIIT di 20 minuti';

  @override
  String get chatSuggestionDinner => 'Cosa dovrei mangiare stasera?';

  @override
  String get chatSuggestionProgress => 'Come sto andando questa settimana?';

  @override
  String get chatSuggestionIngredients => 'Ho pollo, riso e spinaci';

  @override
  String get chatJustNow => 'Proprio ora';

  @override
  String chatMinutesAgo(int minutes) {
    return '$minutes min fa';
  }

  @override
  String chatHoursAgo(int hours) {
    return '$hours ore fa';
  }

  @override
  String chatDaysAgo(int days) {
    return '$days giorni fa';
  }

  @override
  String get chatRoutineAlreadySaved =>
      'Già nella tua libreria — tocca per aprire';

  @override
  String get chatRoutineTapToOpen => 'Tocca per aprire';

  @override
  String get chatToolCancelled => 'Annullato';

  @override
  String chatToolFailed(String label) {
    return '$label — operazione non riuscita';
  }

  @override
  String get chatToolRoutineSaveFailed => 'Impossibile salvare la routine';

  @override
  String get chatToolRoutineSaved => 'Salvata nella tua libreria';

  @override
  String get chatToolMealLogged => 'Aggiunto al registro di oggi';

  @override
  String get chatToolRoutineAdded => 'Aggiunta alla tua libreria';

  @override
  String get activityCheckingProgress => 'Controllo i tuoi progressi';

  @override
  String get activityCheckingNutrition => 'Controllo cosa hai mangiato oggi';

  @override
  String get activityReviewingMeals => 'Controllo i tuoi pasti recenti';

  @override
  String get activityLookingAtRoutines => 'Guardo le tue routine';

  @override
  String get activityReadingRoutine => 'Leggo quella routine';

  @override
  String get activitySearchingLibrary => 'Cerco nella libreria degli esercizi';

  @override
  String get activityBuildingRoutine => 'Creo la tua routine';

  @override
  String get activityLoggingMeal => 'Registro il tuo pasto';

  @override
  String get activitySavingToLibrary => 'Salvo nella tua libreria';

  @override
  String get activityWorking => 'Ci sto lavorando';

  @override
  String get specialistPatriciaHelping => 'Patricia is helping with nutrition';

  @override
  String get specialistCarlosHelping => 'Carlos is helping with training';

  @override
  String approvalSaveRoutineWithCount(String name, int count) {
    return 'Salvare \"$name\" con $count esercizi nella tua libreria?';
  }

  @override
  String approvalSaveRoutine(String name) {
    return 'Salvare \"$name\" nella tua libreria?';
  }

  @override
  String approvalLogMealWithCalories(String name, int calories) {
    return 'Registrare \"$name\" con $calories kcal?';
  }

  @override
  String approvalLogMeal(String name) {
    return 'Registrare \"$name\"?';
  }

  @override
  String get approvalAddRoutine =>
      'Aggiungere questa routine alla tua libreria?';

  @override
  String get approvalGeneric => 'Consentire a Celia di farlo?';

  @override
  String get libraryTitle => 'Libreria delle routine';

  @override
  String librarySteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passaggi',
      one: '$count passaggio',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmpty => 'Nessuna routine';

  @override
  String get libraryEmptyBody =>
      'Crea e pubblica routine nella dashboard di amministrazione.';

  @override
  String get libraryLoadFailed => 'Impossibile caricare le routine';

  @override
  String get routineStartWorkout => 'Inizia allenamento';

  @override
  String get routineNoSteps => 'Nessun passaggio disponibile';

  @override
  String get routineNoVideoForStep =>
      'Nessun video disponibile per questo passaggio';

  @override
  String get routineVideoProcessing =>
      'Il video è ancora in elaborazione. Riprova più tardi.';

  @override
  String get routineMissingPlaybackUrl =>
      'URL di riproduzione mancante per questo video';

  @override
  String get routinePreviewBanner => 'ANTEPRIMA — video completo in arrivo';

  @override
  String get routinePreview => 'ANTEPRIMA';

  @override
  String get routineDetails => 'Dettagli';

  @override
  String get routineNotFound => 'Routine non trovata';

  @override
  String routineCompletedTimes(int count) {
    return 'Completata $count volte';
  }

  @override
  String get playerVideoUnavailable =>
      'Questo video non è disponibile al momento.';

  @override
  String get playerSteps => 'Passaggi';

  @override
  String playerStepCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get playerNoPlayableVideos => 'Nessun video riproducibile';

  @override
  String get playerWorkoutComplete => 'Allenamento completato!';

  @override
  String get playerSavingStreak => 'Salvataggio nella tua serie…';

  @override
  String get playerSavedStreak => 'Salvato nella tua serie';

  @override
  String get playerRetrySave => 'Riprova a salvare';

  @override
  String get playerReplay => 'Riproduci di nuovo';

  @override
  String get playerNotReady => 'Player non pronto';

  @override
  String get playerPreviewUnavailable =>
      'L\'anteprima non è disponibile al momento.';

  @override
  String playerClipCounter(int current, int total, String duration) {
    return 'Clip $current di $total · $duration';
  }

  @override
  String get playerErrorLoadingVideo =>
      'Errore durante il caricamento del video';

  @override
  String get playerLoadingVideo => 'Caricamento del video...';

  @override
  String get playerFailedToLoadVideo => 'Impossibile caricare il video';

  @override
  String get playerNotInitialized => 'Player video non inizializzato';

  @override
  String guidedExerciseCounter(int current, int total) {
    return 'Esercizio $current/$total';
  }

  @override
  String get guidedGetReady => 'PREPARATI';

  @override
  String guidedSetOf(int current, int total) {
    return 'Serie $current di $total';
  }

  @override
  String get guidedRest => 'RIPOSO';

  @override
  String get guidedSkipRest => 'Salta il riposo';

  @override
  String get guidedPaused => 'In pausa';

  @override
  String get guidedResume => 'Riprendi';

  @override
  String get guidedWorkoutComplete => 'Allenamento completato';

  @override
  String get guidedEndTitle => 'Terminare l\'allenamento?';

  @override
  String get guidedEndBody =>
      'I tuoi progressi per questa sessione non verranno salvati.';

  @override
  String get guidedKeepGoing => 'Continua così';

  @override
  String get guidedEnd => 'Termina';

  @override
  String guidedReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ripetizioni',
      one: '$count ripetizione',
    );
    return '$_temp0';
  }

  @override
  String get generateSheetTitle => 'Genera una routine con l\'AI';

  @override
  String get generateSheetPrompt => 'Che tipo di allenamento vuoi?';

  @override
  String get generateSheetHint =>
      'es. \"Un rapido stretching mattutino per svegliarmi\" oppure \"Allenamento di forza per tutto il corpo per principianti\"';

  @override
  String get generateSheetDuration => 'Durata';

  @override
  String generateSheetMinutes(int count) {
    return '$count min';
  }

  @override
  String get generateSheetDifficulty => 'Difficoltà';

  @override
  String get generateSheetEquipment => 'Attrezzatura disponibile';

  @override
  String get generateSheetGenerating => 'Generazione in corso...';

  @override
  String get generateSheetSubmit => 'Genera routine';

  @override
  String get generateSheetDescribeFirst => 'Descrivi l\'allenamento che vuoi';

  @override
  String generateSheetAlreadyExists(String title) {
    return 'Hai già questa routine: $title';
  }

  @override
  String generateSheetCreated(String title) {
    return 'Creata: $title';
  }

  @override
  String get generateSheetFailed => 'Impossibile generare la routine';

  @override
  String get guidedNoExercises =>
      'Questa routine non contiene ancora esercizi.';

  @override
  String get guidedStartFailed =>
      'Impossibile iniziare questo allenamento al momento. Riprova.';

  @override
  String get guidedSaveFailed =>
      'Impossibile salvare questo allenamento. Tocca Riprova per aggiornare la tua serie.';

  @override
  String guidedOfReps(int count) {
    return 'di $count ripetizioni';
  }

  @override
  String get guidedHold => 'mantieni';

  @override
  String get guidedNextSet => 'Serie successiva';

  @override
  String get guidedUpNext => 'Segue';

  @override
  String guidedSetsHold(int sets, int seconds) {
    return '$sets × ${seconds}s di mantenimento';
  }

  @override
  String coachGetReady(String exercise) {
    return 'Preparati. $exercise';
  }

  @override
  String coachStartReps(int count) {
    return 'Via. $count ripetizioni.';
  }

  @override
  String coachStartHold(int seconds) {
    return 'Mantieni per $seconds secondi.';
  }

  @override
  String coachRest(String exercise) {
    return 'Riposa. Prossimo: $exercise';
  }

  @override
  String get coachRestShort => 'Riposa.';

  @override
  String get coachComplete => 'Ottimo lavoro. Allenamento completato.';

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
      'Non sono stati trovati video riproducibili in questa routine.';

  @override
  String get playerLoadRoutineFailed =>
      'Impossibile caricare questa routine al momento. Riprova.';

  @override
  String playerStepLoadFailedSkipping(String title) {
    return 'Impossibile caricare \"$title\". Salto…';
  }

  @override
  String playerStepLoadFailed(String title) {
    return 'Impossibile caricare \"$title\".';
  }

  @override
  String get playerSaveCompletionFailed =>
      'Impossibile salvare il completamento. Tocca Riprova per aggiornare la tua serie.';

  @override
  String playerStepPreviewSubtitle(String duration) {
    return '$duration • Anteprima';
  }

  @override
  String get playerNoVideosReady =>
      'Questa routine non contiene ancora video pronti per la riproduzione.';

  @override
  String get playerPlaybackFailed =>
      'Impossibile riprodurre questo video al momento. Riprova.';

  @override
  String get libraryTabCurated => 'Selezionate';

  @override
  String get libraryTabAiGenerated => 'Generate dall\'AI';

  @override
  String get profileClub => 'The Fit Club';

  @override
  String get clubSheetTitle => 'Join The Fit Club';

  @override
  String get clubSheetBody =>
      'The club has its own app, where members meet and follow the community.';

  @override
  String get clubSheetNote =>
      'This is an early version and will be replaced by the full club app soon. It opens in your browser.';

  @override
  String get clubOpenButton => 'Open the club';

  @override
  String get clubOpenFailed => 'Could not open the club. Please try again.';

  @override
  String get updateAvailableTitle => 'Update available';

  @override
  String get updateAvailableBody =>
      'A newer version of Celia is ready. Update to get the latest improvements.';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody =>
      'This version of Celia is no longer supported. Please update to continue.';

  @override
  String get updateNow => 'Update';

  @override
  String get updateLater => 'Later';

  @override
  String get updateOpenFailed =>
      'Could not start the update. Please try again.';

  @override
  String get libraryTabHowTo => 'How to';

  @override
  String get libraryHowToIntro =>
      'Type an exercise, or a series like \"dumbbell chest and triceps\", to see how to do it properly with full demonstrations.';

  @override
  String get libraryHowToSearchHint => 'e.g. dumbbell row, or back and biceps';

  @override
  String howToPlaySeries(int count) {
    return 'Play series ($count)';
  }

  @override
  String get howToSeriesTitle => 'How-to series';

  @override
  String get howToNext => 'Next';

  @override
  String get howToRest => 'Rest';

  @override
  String howToUpNext(String name) {
    return 'Up next: $name';
  }

  @override
  String get howToUpNextBadge => 'Up next';

  @override
  String get howToChooseNextHint =>
      'Tap an exercise to choose what plays next.';

  @override
  String get howToSeriesDone => 'Series complete';

  @override
  String get howToPlayAgain => 'Play again';

  @override
  String get howToDone => 'Done';

  @override
  String libraryHowToNoMatch(String query) {
    return 'No demonstration for \"$query\" yet. Try another exercise name.';
  }

  @override
  String get profileSavedRoutines => 'Routine salvate';

  @override
  String get savedRoutinesNoFavorites => 'Non hai ancora routine preferite.';

  @override
  String get savedRoutinesEmpty => 'Non hai ancora routine salvate.';

  @override
  String get actionFavorite => 'Aggiungi ai preferiti';

  @override
  String get actionUnfavorite => 'Rimuovi dai preferiti';

  @override
  String routineDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String routineDurationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String routineDurationHours(int hours) {
    return '${hours}h';
  }

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Media';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get categoryStrength => 'Forza';

  @override
  String get categoryCardio => 'Cardio';

  @override
  String get categoryFlexibility => 'Flessibilità';

  @override
  String get categoryMindfulness => 'Mindfulness';

  @override
  String get categoryDance => 'Danza';

  @override
  String get categoryHiit => 'HIIT';

  @override
  String get categoryYoga => 'Yoga';

  @override
  String get categoryCustom => 'Personalizzato';

  @override
  String get navHome => 'Home';

  @override
  String get navLibrary => 'Libreria';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profilo';

  @override
  String get equipmentNone => 'Nessuno';

  @override
  String get equipmentDumbbells => 'Manubri';

  @override
  String get equipmentResistanceBands => 'Bande elastiche';

  @override
  String get equipmentYogaMat => 'Tappetino da yoga';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get equipmentPullUpBar => 'Sbarra per trazioni';

  @override
  String get equipmentJumpRope => 'Corda per saltare';

  @override
  String get nutritionTitle => 'Nutrizione';

  @override
  String get nutritionSubtitle => 'Calorie, macro e cronologia dei pasti';

  @override
  String get nutritionSetGoalsTitle =>
      'Imposta i tuoi obiettivi nutrizionali giornalieri';

  @override
  String get nutritionSetGoalsBody =>
      'Aggiungi peso, altezza, età e genere per permettere a Celia di calcolare quante calorie e quali nutrienti dovresti assumere ogni giorno.';

  @override
  String get nutritionSetUpGoals => 'Imposta obiettivi';

  @override
  String get nutritionDailyTarget => 'Obiettivo giornaliero';

  @override
  String get nutritionDailyGoals => 'Obiettivi giornalieri';

  @override
  String nutritionKcal(int calories) {
    return '$calories kcal';
  }

  @override
  String nutritionMacroSummary(int protein, int carbs, int fat) {
    return 'P ${protein}g · C ${carbs}g · G ${fat}g';
  }

  @override
  String get nutritionToday => 'Oggi';

  @override
  String get nutritionMealHistory => 'Cronologia dei pasti';

  @override
  String get nutritionCeliaInsights => 'Insights di Celia';

  @override
  String get nutritionWeeklyTrend => 'Andamento settimanale';

  @override
  String nutritionTodayMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti',
      one: '$count pasto',
    );
    return 'kcal • $_temp0';
  }

  @override
  String nutritionTodayOfTargetMeals(int target, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti',
      one: '$count pasto',
    );
    return 'su $target kcal • $_temp0';
  }

  @override
  String get nutritionWeekdayInitials => 'L,M,M,G,V,S,D';

  @override
  String get nutritionFieldFoodName => 'Nome dell\'alimento';

  @override
  String get nutritionFieldGrams => 'Grammi';

  @override
  String get nutritionFieldCalories => 'Calorie';

  @override
  String get scannerStatusAnalyzing => 'ANALISI IN CORSO...';

  @override
  String get scannerStatusIdle => 'SCANNER CELIA';

  @override
  String get scannerFieldFoodName => 'Nome dell\'alimento';

  @override
  String get scannerFieldGrams => 'Grammi';

  @override
  String get scannerFieldCalories => 'Calorie';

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
    return 'Ti restano $calories kcal e ${grams}g di proteine per oggi';
  }

  @override
  String scannerOverTargetAfterLogging(int calories) {
    return '$calories kcal oltre il tuo obiettivo giornaliero';
  }

  @override
  String get scannerButtonAnalyzing => 'Analisi in corso';

  @override
  String get scannerButtonQuotaNeeded => 'Quota necessaria';

  @override
  String get scannerButtonScanNow => 'Scansiona ora';

  @override
  String get scannerButtonLogging => 'Registrazione in corso';

  @override
  String get scannerButtonLogMeal => 'Registra pasto';

  @override
  String get scannerNoClearFood =>
      'Non è stato ancora rilevato alcun alimento chiaramente. Prova a migliorare l\'illuminazione o ad avvicinarti.';

  @override
  String get scannerReviewLowConfidence =>
      'Bassa confidenza — controlla gli alimenti e le porzioni prima di registrare.';

  @override
  String get scannerErrorCameraPermission =>
      'È necessaria l\'autorizzazione della fotocamera per scansionare i pasti.';

  @override
  String get scannerErrorBackendMissing =>
      'Il backend dello scanner delle calorie non è ancora configurato.';

  @override
  String get scannerErrorApiKeyInvalid =>
      'La chiave API OpenAI per la scansione delle calorie non è valida. Sostituiscila nell\'ambiente del backend, esegui nuovamente il deploy e riprova.';

  @override
  String get scannerErrorApiKeyMissing =>
      'La chiave API OpenAI è necessaria per la scansione delle calorie. Aggiungila in Vercel, esegui nuovamente il deploy e riprova.';

  @override
  String get scannerErrorQuotaExhausted =>
      'I crediti OpenAI per la scansione delle calorie sono esauriti. Aggiungi crediti API o aumenta il limite di fatturazione, quindi riprova.';

  @override
  String get scannerErrorTimeout =>
      'Celia ha bisogno di più tempo per analizzare questo pasto. Tieni ferma la fotocamera e scansiona di nuovo.';

  @override
  String get scannerErrorNotSignedIn => 'Accedi prima di scansionare i pasti.';

  @override
  String get scannerErrorMealTableMissing =>
      'La tabella per la registrazione dei pasti non è ancora pronta. Il risultato della scansione è comunque disponibile.';

  @override
  String get scannerErrorGeneric =>
      'Celia non ha ancora potuto analizzare questo pasto. Tieni ferma la fotocamera, mantieni il cibo al centro e scansiona di nuovo.';

  @override
  String nutritionGrams(String grams) {
    return '${grams}g';
  }

  @override
  String nutritionMealSubtitle(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '$count elemento',
    );
    return '$time · $_temp0';
  }

  @override
  String get nutritionMealDetails => 'Dettagli del pasto';

  @override
  String get nutritionFoodItems => 'Alimenti';

  @override
  String nutritionItemSubtitle(int grams, int calories) {
    return '${grams}g · $calories kcal';
  }

  @override
  String get nutritionNeedsOneItem =>
      'Un pasto deve contenere almeno un alimento.';

  @override
  String get nutritionMealUpdated => 'Pasto aggiornato';

  @override
  String nutritionUpdateFailed(String error) {
    return 'Impossibile aggiornare il pasto: $error';
  }

  @override
  String get nutritionDeleteMealTitle => 'Eliminare il pasto?';

  @override
  String get nutritionDeleteMealBody =>
      'Il pasto verrà rimosso dalla cronologia nutrizionale.';

  @override
  String get nutritionDeleteMeal => 'Elimina pasto';

  @override
  String nutritionDeleteFailed(String error) {
    return 'Impossibile eliminare il pasto: $error';
  }

  @override
  String get nutritionEditFood => 'Modifica alimento';

  @override
  String get nutritionSaveFood => 'Salva alimento';

  @override
  String get nutritionLoadFailed => 'Impossibile caricare i pasti';

  @override
  String get nutritionLoadFailedBody =>
      'Trascina per aggiornare o controlla la connessione al backend.';

  @override
  String get nutritionNoMeals => 'Nessun pasto registrato';

  @override
  String get nutritionNoMealsBody =>
      'Scansiona il tuo primo pasto e Celia creerà la tua cronologia nutrizionale.';

  @override
  String get progressToday => 'Oggi';

  @override
  String get progressSetGoals =>
      'Imposta i tuoi obiettivi nutrizionali per attivare il monitoraggio delle calorie e dei macronutrienti.';

  @override
  String progressOfTarget(int target) {
    return 'su $target kcal';
  }

  @override
  String progressMacroAmount(int consumed, int target) {
    return '$consumed / ${target}g';
  }

  @override
  String progressKcalOver(int calories) {
    return '$calories kcal oltre';
  }

  @override
  String progressKcalLeft(int calories) {
    return '$calories kcal rimanenti';
  }

  @override
  String get progressProtein => 'Proteine';

  @override
  String get progressCarbs => 'Carboidrati';

  @override
  String get progressFat => 'Grassi';

  @override
  String get scannerEditItem => 'Modifica alimento';

  @override
  String get scannerSaveChanges => 'Salva modifiche';

  @override
  String scannerItemCalories(String name, int calories) {
    return '$name · $calories kcal';
  }

  @override
  String scannerConfidence(int percent, String provider) {
    return 'Affidabilità $percent% · $provider';
  }

  @override
  String scannerMoreItems(int count) {
    return '+ altri $count alimenti inclusi nel registro del pasto';
  }

  @override
  String get scannerIfYouLog => 'Se registri questo pasto';

  @override
  String scannerAfterLogging(int after, int target) {
    return '$after / $target kcal oggi';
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
  String get scannerNoMealDetected => 'Nessun pasto rilevato';

  @override
  String onboardingWelcome(String name) {
    return 'Benvenuto, $name';
  }

  @override
  String get onboardingGender => 'Genere';

  @override
  String get onboardingCalculateGoals => 'Calcola i miei obiettivi';

  @override
  String get onboardingScanFirstMeal => 'Scansiona il mio primo pasto';

  @override
  String get onboardingExploreRoutines => 'Esplora le routine';

  @override
  String get onboardingGoHome => 'Vai alla home';

  @override
  String get onboardingDailyTargets => 'I tuoi obiettivi giornalieri';

  @override
  String onboardingProtein(int grams) {
    return 'Proteine ${grams}g ·';
  }

  @override
  String onboardingMacroTargets(int protein, int carbs, int fat) {
    return 'Proteine ${protein}g • Carboidrati ${carbs}g • Grassi ${fat}g';
  }

  @override
  String get onboardingTargetsReady =>
      'I tuoi obiettivi nutrizionali giornalieri sono pronti. Scegli come iniziare.';

  @override
  String get onboardingWeightKg => 'Peso (kg)';

  @override
  String get onboardingHeightCm => 'Altezza (cm)';

  @override
  String get onboardingAge => 'Età';

  @override
  String get onboardingInvalidWeight => 'Inserisci un peso valido in kg.';

  @override
  String get onboardingInvalidHeight => 'Inserisci un\'altezza valida in cm.';

  @override
  String get onboardingInvalidAge =>
      'Inserisci un\'età valida tra 13 e 100 anni.';

  @override
  String get onboardingSaveFailed =>
      'Impossibile salvare il tuo profilo nutrizionale.';

  @override
  String get genderMale => 'Uomo';

  @override
  String get genderFemale => 'Donna';

  @override
  String get genderOther => 'Altro';

  @override
  String get nutritionSetupTitle => 'Obiettivi nutrizionali giornalieri';

  @override
  String get nutritionSetupBody =>
      'Parla a Celia del tuo corpo per consentirle di calcolare le calorie e i macronutrienti giornalieri.';

  @override
  String get nutritionSetupGender => 'Genere';

  @override
  String get nutritionSetupFootnote =>
      'Celia usa il tuo peso, la tua altezza, la tua età e il tuo genere per stimare gli obiettivi giornalieri di calorie e macronutrienti, utilizzando un livello di attività moderato.';

  @override
  String get nutritionSourcesTitle => 'Come vengono calcolati questi obiettivi';

  @override
  String get nutritionSourcesBody =>
      'Le calorie giornaliere usano l\'equazione di energia a riposo Mifflin–St Jeor con un fattore di attività fisica moderata (circa 1,55). Le proteine sono stimate vicino a 1,8 g per kg di peso corporeo per adulti attivi. I grassi sono impostati vicino al 25% delle calorie, con i carboidrati a riempire il resto — entro intervalli comuni delle linee guida alimentari.';

  @override
  String get nutritionSourcesDisclaimer =>
      'Queste cifre sono solo stime generali di benessere. Non sono una diagnosi, una prescrizione né un sostituto del consiglio di un clinico o di un dietista qualificati.';

  @override
  String get nutritionSetupSave => 'Salva obiettivi';

  @override
  String get profileTitle => 'Profilo';

  @override
  String get profileCeliaAi => 'Celia AI';

  @override
  String get profileEliteMember => 'Membro';

  @override
  String get profileAccount => 'Account';

  @override
  String profileSignedInAs(String email) {
    return 'Accesso effettuato come:\n$email';
  }

  @override
  String get profileUnknownEmail => 'Sconosciuta';

  @override
  String get profileDarkMode => 'Modalità scura';

  @override
  String get profileAvatarMode => 'Modalità avatar';

  @override
  String get profileAvatarModeSubtitle => 'Parla con Celia a schermo intero';

  @override
  String get profileLanguage => 'Lingua';

  @override
  String get profileLogOutTitle => 'Disconnettersi?';

  @override
  String get profileLogOutBody => 'Sei sicuro di voler uscire?';

  @override
  String get profileLogOut => 'Esci';

  @override
  String get profileLogOutButton => 'Esci';

  @override
  String get profileDeleteAccount => 'Elimina account';

  @override
  String get profileDeleteAccountConfirmTitle => 'Eliminare il tuo account?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'Questo elimina definitivamente il tuo account e tutti i tuoi dati, incluse le routine salvate, i diari dei pasti e la cronologia chat. L\'operazione non può essere annullata.';

  @override
  String get profileDeleteAccountPasswordPrompt =>
      'Inserisci la password per confermare.';

  @override
  String get profileDeleteAccountPasswordLabel => 'Password';

  @override
  String get profileDeleteAccountButton => 'Elimina il mio account';

  @override
  String get profileFavoriteRoutines => 'Routine preferite';

  @override
  String get profileSubscription => 'Abbonamento';

  @override
  String get profileNutrition => 'Nutrizione';

  @override
  String get profileHelpSupport => 'Aiuto e supporto';

  @override
  String get profileFriend => 'Amico';

  @override
  String get profileStatSaved => 'Salvati';

  @override
  String get profileStatStreak => 'Serie';

  @override
  String get profileStatWorkouts => 'Allenamenti';

  @override
  String get streakDayOneStarted =>
      'Giorno 1 iniziato: torna domani per continuare la tua serie.';

  @override
  String get streakRebuild =>
      'Ieri sei stato attivo: registra un pasto o completa un allenamento oggi per ricostruire la tua serie.';

  @override
  String get streakStart =>
      'Registra un pasto o completa un allenamento per iniziare la tua serie attiva.';

  @override
  String streakLongRun(int days) {
    return 'Serie di $days giorni! Continua a esserci: Celia sta monitorando la tua costanza.';
  }

  @override
  String streakBothLogged(int days) {
    return 'Serie di $days giorni: oggi hai registrato sia l\'allenamento sia la nutrizione.';
  }

  @override
  String streakNeedWorkout(int days) {
    return 'Serie di $days giorni. Un allenamento veloce completerebbe la giornata.';
  }

  @override
  String streakNeedMeal(int days) {
    return 'Serie di $days giorni. Registra un pasto per monitorare il tuo apporto nutrizionale.';
  }

  @override
  String streakStayActive(int days) {
    return 'Serie di $days giorni: resta attivo oggi.';
  }

  @override
  String get editProfileTitle => 'Modifica profilo';

  @override
  String get editProfileName => 'Nome';

  @override
  String get editProfileFootnote =>
      'Le modifiche vengono salvate nel tuo account e saranno visibili in Home/Profilo.';

  @override
  String get editProfileSaveFailed =>
      'Impossibile aggiornare il profilo. Riprova.';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageSystem => 'Lingua del dispositivo';

  @override
  String get languageSystemSubtitle =>
      'Segui la lingua impostata sul tuo telefono';

  @override
  String get languageEnglish => 'Inglese';

  @override
  String get languageSpanish => 'Spagnolo';

  @override
  String get insightStartFuelingTitle => 'Inizia a nutrirti oggi';

  @override
  String get insightStartFuelingBody =>
      'Hai ancora a disposizione tutto il tuo budget calorico. Scansiona o registra il primo pasto per restare in linea.';

  @override
  String get insightAboveTargetTitle => 'Oltre l\'obiettivo di oggi';

  @override
  String insightAboveTargetBody(int calories) {
    return 'Sei a $calories kcal oltre il tuo obiettivo giornaliero. Scegli una cena più leggera o aggiungi un breve allenamento.';
  }

  @override
  String get insightLowProteinTitle => 'Le proteine sono ancora basse';

  @override
  String insightLowProteinBody(int grams) {
    return 'Oggi ti servono ancora circa ${grams}g di proteine per raggiungere il tuo obiettivo.';
  }

  @override
  String get insightAlmostThereTitle => 'Quasi al tuo obiettivo';

  @override
  String insightAlmostThereBody(int calories) {
    return 'Oggi ti restano $calories kcal. Uno spuntino equilibrato ci sta alla perfezione.';
  }

  @override
  String get insightOnTrackTitle => 'In linea oggi';

  @override
  String insightOnTrackBody(int calories, int grams) {
    return 'Ti restano $calories kcal e ${grams}g di proteine per raggiungere i tuoi obiettivi giornalieri.';
  }

  @override
  String get insightWeeklyRhythmTitle => 'Crea il tuo ritmo settimanale';

  @override
  String get insightWeeklyRhythmBody =>
      'Registra i pasti durante la settimana, così Celia potrà individuare gli schemi e aiutarti meglio.';

  @override
  String get insightWeeklyTrendTitle => 'Tendenza settimanale';

  @override
  String insightWeeklyTrendBody(int days, int average, String direction) {
    return 'Hai registrato i pasti per $days degli ultimi 7 giorni, con una media di $average kcal: $direction.';
  }

  @override
  String get insightTrendOnTarget =>
      'in linea con il tuo obiettivo giornaliero';

  @override
  String insightTrendAbove(int delta) {
    return '$delta kcal sopra il tuo obiettivo in media';
  }

  @override
  String insightTrendBelow(int delta) {
    return '$delta kcal sotto il tuo obiettivo in media';
  }

  @override
  String get insightsSectionTitle => 'Insights di Celia';

  @override
  String get bodyScanTitle => 'Scansione del corpo';

  @override
  String get bodyScanContinue => 'Continua';

  @override
  String get bodyScanDone => 'Fine';

  @override
  String get bodyScanConsentTitle => 'Prima della scansione';

  @override
  String get bodyScanConsentBody =>
      'Una scansione del corpo stima la tua composizione corporea a partire da due foto. Ecco esattamente cosa succede alle foto.';

  @override
  String get bodyScanConsentPhotosTitle => 'Due foto, scattate da te';

  @override
  String get bodyScanConsentPhotosBody =>
      'Una di fronte alla fotocamera e una dal tuo lato destro. Indossa abiti aderenti, così il tuo profilo sarà ben visibile.';

  @override
  String get bodyScanConsentProcessingTitle => 'Analizzate da Bodygram';

  @override
  String get bodyScanConsentProcessingBody =>
      'Le tue foto vengono inviate al nostro fornitore del servizio di scansione, Bodygram, per stimare le tue misure. Non vengono usate per altro.';

  @override
  String get bodyScanConsentStorageTitle =>
      'Le tue foto non vengono mai conservate';

  @override
  String get bodyScanConsentStorageBody =>
      'Celia non le conserva. Solo le misure della scansione vengono salvate nel tuo account; eliminando l\'account, elimini anche questi dati.';

  @override
  String get bodyScanConsentAgeTitle => 'Devi avere almeno 18 anni';

  @override
  String get bodyScanConsentAgeBody =>
      'La scansione del corpo non è disponibile per chi ha meno di 18 anni.';

  @override
  String get bodyScanConsentAgree =>
      'Comprendo e accetto che le mie foto vengano analizzate';

  @override
  String get bodyScanStatsTitle => 'Conferma i tuoi dati';

  @override
  String get bodyScanStatsBody =>
      'Questi dati confluiscono direttamente nella stima, quindi un peso non aggiornato falserebbe i risultati.';

  @override
  String get bodyScanStatsHeight => 'Altezza';

  @override
  String get bodyScanStatsWeight => 'Peso';

  @override
  String get bodyScanStatsAge => 'Età';

  @override
  String get bodyScanStatsSex => 'Sesso';

  @override
  String get bodyScanStatsSexNote =>
      'Il modello di scansione si basa solo su due gruppi di riferimento. Scegli quello più vicino al tuo corpo: influisce sulla stima, non sul modo in cui Celia ti tratta.';

  @override
  String get bodyScanStatsFemale => 'Donna';

  @override
  String get bodyScanStatsMale => 'Uomo';

  @override
  String get bodyScanStatsInvalid =>
      'Inserisci un\'altezza, un peso e un\'età validi. Devi avere almeno 18 anni per eseguire la scansione.';

  @override
  String get bodyScanCaptureFrontTitle => 'Rivolgiti alla fotocamera';

  @override
  String get bodyScanCaptureRightTitle =>
      'Girati a sinistra, lato destro verso la fotocamera';

  @override
  String get bodyScanCaptureHowTo =>
      'Appoggia il telefono a circa 3 m di distanza, allontanati finché tutto il corpo rientra nel contorno, poi avvia il timer.';

  @override
  String get bodyScanCaptureTips =>
      'Abiti aderenti, sfondo semplice, luce uniforme e buona, braccia leggermente staccate dai fianchi.';

  @override
  String get bodyScanLevelOk => 'Phone is upright — hold still';

  @override
  String get bodyScanLevelTilt => 'Straighten the phone so it is upright';

  @override
  String get bodyScanSavingPhoto => 'Saving photo…';

  @override
  String get bodyScanPoseFront => 'Fronte';

  @override
  String get bodyScanPoseRight => 'Lato destro';

  @override
  String get bodyScanStartTimer => 'Avvia timer';

  @override
  String get bodyScanCancelTimer => 'Annulla timer';

  @override
  String get bodyScanRetake => 'Ripeti foto';

  @override
  String get bodyScanNextPose => 'Foto successiva';

  @override
  String get bodyScanGetResults => 'Ottieni i miei risultati';

  @override
  String get bodyScanProcessingTitle => 'Analisi della scansione';

  @override
  String get bodyScanProcessingBody =>
      'Stiamo stimando le tue misure. L\'operazione richiede fino a un minuto.';

  @override
  String get bodyScanResultTitle => 'La tua scansione del corpo';

  @override
  String get bodyScanResultSubtitle =>
      'Stimata dalle tue foto. Usala al meglio per seguire l\'andamento nel tempo.';

  @override
  String get bodyScanBodyFat => 'Massa grassa';

  @override
  String get bodyScanLeanMass => 'Massa magra';

  @override
  String get bodyScanFatMass => 'Massa grassa';

  @override
  String get bodyScanWaist => 'Vita';

  @override
  String get bodyScanHip => 'Fianchi';

  @override
  String get bodyScanChest => 'Torace';

  @override
  String get bodyScanWaistToHip => 'Rapporto vita-fianchi';

  @override
  String get bodyScanMoreMeasurements => 'More measurements';

  @override
  String get bodyScanNeck => 'Neck';

  @override
  String get bodyScanUnderBust => 'Under bust';

  @override
  String get bodyScanBelly => 'Belly';

  @override
  String get bodyScanUpperArm => 'Upper arm';

  @override
  String get bodyScanForearm => 'Forearm';

  @override
  String get bodyScanWrist => 'Wrist';

  @override
  String get bodyScanThigh => 'Thigh';

  @override
  String get bodyScanMidThigh => 'Mid-thigh';

  @override
  String get bodyScanKnee => 'Knee';

  @override
  String get bodyScanCalf => 'Calf';

  @override
  String bodyScanQuotaRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scansioni rimaste in questo periodo',
      one: '1 scansione rimasta in questo periodo',
      zero: 'Nessuna scansione rimasta in questo periodo',
    );
    return '$_temp0';
  }

  @override
  String get bodyScanEmptyTitle => 'Scopri come cambia il tuo corpo';

  @override
  String get bodyScanEmptyBody =>
      'Due foto forniscono una stima della massa grassa, della massa magra e delle misure principali del tuo corpo, su un disegno del corpo da confrontare nel tempo.';

  @override
  String get bodyScanLatestTitle => 'Ultima scansione';

  @override
  String get bodyScanHistoryTitle => 'Scansioni precedenti';

  @override
  String get bodyScanStartCta => 'Inizia una scansione del corpo';

  @override
  String get bodyScanRescanCta => 'Esegui una nuova scansione';

  @override
  String get bodyScanRescanHint =>
      'La composizione corporea cambia lentamente. Eseguire una scansione circa una volta al mese offre il confronto più significativo.';

  @override
  String bodyScanDeltaSinceLast(String value) {
    return 'Variazione del $value% dall\'ultima scansione';
  }

  @override
  String get bodyScanNoComposition => 'Nessuna stima';

  @override
  String get bodyScanSourcesTitle => 'Come viene calcolata';

  @override
  String get bodyScanSourcesBody =>
      'Le tue foto servono a stimare la forma del corpo; la massa grassa e la massa magra vengono stimate da questa forma, insieme ad altezza, peso, età e sesso. La massa magra comprende insieme muscoli, acqua, ossa e organi, non solo proteine.';

  @override
  String get bodyScanDisclaimer =>
      'Queste sono stime, non misurazioni mediche. Gli studi su questo metodo riportano un errore medio di circa il 3,5% della massa grassa rispetto a una scansione clinica DXA, e la concordanza è più debole nel monitorare i cambiamenti rispetto a una singola lettura. Non utilizzare per diagnosi. Rivolgiti a un professionista sanitario per decisioni sulla salute.';

  @override
  String get bodyScanErrorCameraPermission =>
      'Celia ha bisogno dell\'accesso alla fotocamera per scansionare il tuo corpo.';

  @override
  String get bodyScanErrorNoCamera =>
      'Nessuna fotocamera disponibile su questo dispositivo.';

  @override
  String get bodyScanErrorFraming =>
      'Il tuo corpo intero deve rientrare nell\'inquadratura. Allontana il telefono e assicurati che siano visibili sia la testa sia i piedi.';

  @override
  String get bodyScanErrorQuality =>
      'Le foto erano troppo scure o sfocate. Cerca un\'illuminazione più intensa e uniforme e resta fermo mentre scatta il timer.';

  @override
  String get bodyScanErrorPose =>
      'La posizione non era corretta. Stai in piedi di fronte alla fotocamera, con le braccia leggermente distanti dai fianchi, poi girati completamente verso destra per la seconda foto.';

  @override
  String get bodyScanErrorClothing =>
      'Gli abiti larghi nascondono il contorno del corpo. Gli abiti aderenti consentono di ottenere una scansione utilizzabile.';

  @override
  String get bodyScanErrorPhotoUnknown =>
      'Non è stato possibile utilizzare queste foto. Riprova davanti a uno sfondo uniforme e con una buona illuminazione.';

  @override
  String get bodyScanErrorCaptureFailed =>
      'Could not save that photo. Start the timer and try again.';

  @override
  String get bodyScanErrorPhotosTooLarge =>
      'Queste foto erano troppo grandi per essere caricate. Riprova.';

  @override
  String get bodyScanErrorQuota =>
      'Hai utilizzato tutte le scansioni disponibili per questo periodo. Potrai eseguire una nuova scansione quando il limite si reimposterà.';

  @override
  String get bodyScanPaywallTitle => 'Body scan access';

  @override
  String get bodyScanPaywallHeadline => 'Buy one body scan';

  @override
  String get bodyScanPaywallBody =>
      'Each scan costs a store purchase. Premium membership does not include body scans — anyone can buy them separately.';

  @override
  String bodyScanPaywallRemaining(int count) {
    return 'Scans available: $count';
  }

  @override
  String bodyScanPaywallBuy(String price) {
    return 'Buy 1 scan · $price';
  }

  @override
  String get bodyScanPaywallPriceFallback => '€7.99';

  @override
  String get bodyScanPaywallStoreUnavailable =>
      'The store product is not available on this device yet. You can still redeem a code below.';

  @override
  String get bodyScanPaywallCodeTitle => 'Have a free code?';

  @override
  String get bodyScanPaywallCodeBody =>
      'Coaches and trials can unlock scans with a code. Enter it here.';

  @override
  String get bodyScanPaywallCodeHint => 'CODE';

  @override
  String get bodyScanPaywallRedeem => 'Redeem code';

  @override
  String get bodyScanPaywallLoadFailed =>
      'Could not load scan access. Pull to refresh or try again.';

  @override
  String get bodyScanPaywallPurchaseFailed =>
      'Purchase could not be completed. Try again.';

  @override
  String bodyScanPaywallPurchaseOk(int count) {
    return 'Scan unlocked. You now have $count available.';
  }

  @override
  String bodyScanPaywallRedeemOk(int granted, int remaining) {
    return 'Code accepted. Added $granted scan(s). You now have $remaining available.';
  }

  @override
  String get bodyScanPaywallRedeemFailed => 'That code could not be redeemed.';

  @override
  String get bodyScanPaywallOpen => 'Buy or redeem a scan';

  @override
  String get bodyScanErrorAge =>
      'La scansione del corpo è disponibile solo per gli utenti di almeno 18 anni.';

  @override
  String get bodyScanErrorStats =>
      'Controlla altezza, peso, età e sesso, poi riprova.';

  @override
  String get bodyScanErrorSignedIn =>
      'Accedi di nuovo per eseguire la scansione.';

  @override
  String get bodyScanErrorUnavailable =>
      'La scansione del corpo non è disponibile al momento.';

  @override
  String get bodyScanErrorNetwork =>
      'Non è stato possibile raggiungere Celia. Controlla la connessione e riprova.';

  @override
  String get bodyScanErrorServer =>
      'Si è verificato un problema con la scansione. Riprova.';

  @override
  String get bodyScanErrorLoadHistory =>
      'Non è stato possibile caricare le scansioni precedenti.';

  @override
  String get profileBodyScan => 'Scansione del corpo';

  @override
  String get homeBodyScan => 'Scansione del corpo';

  @override
  String get homeBodyScanSubtitle => 'Stima la massa grassa da due foto';

  @override
  String obStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get obBack => 'Back';

  @override
  String get obSkip => 'Skip';

  @override
  String get obYes => 'Yes';

  @override
  String get obNo => 'No';

  @override
  String get obOptional => 'Optional';

  @override
  String get obAddHint => 'Type and press enter to add';

  @override
  String get obFinish => 'Start using Celia';

  @override
  String get obAnswerRequired => 'Please answer this to continue';

  @override
  String get obConsentTitle => 'Before we start';

  @override
  String get obConsentBody =>
      'Celia builds your nutrition, training and coaching plans from what you tell us here. You can change any answer later in your profile.';

  @override
  String get obDisclaimerTitle => 'Not medical advice';

  @override
  String get obDisclaimerBody =>
      'Celia is a wellbeing coach, not a doctor. It does not diagnose, treat or prescribe. Speak to a health professional before changing your diet or training if you are pregnant, injured, or managing a medical condition.';

  @override
  String get obAcceptTerms =>
      'I accept the Terms & Conditions and the Privacy Policy';

  @override
  String get obAcceptDisclaimer =>
      'I understand Celia does not provide medical advice';

  @override
  String get obConsentRequired => 'Please accept both to continue';

  @override
  String get obPhysicalTitle => 'Your body';

  @override
  String get obPhysicalBody =>
      'Used to estimate how much energy you burn at rest.';

  @override
  String get obBmrTitle => 'Estimated basal metabolism';

  @override
  String obBmrValue(int kcal) {
    return '$kcal kcal per day at rest';
  }

  @override
  String get obBmrExplainer =>
      'Mifflin–St Jeor formula. Your daily target adds your activity and your goal on top of this.';

  @override
  String get obGoalTitle => 'Your main goal';

  @override
  String get obGoalBody =>
      'This decides whether your plan runs at a deficit, at maintenance, or at a surplus.';

  @override
  String get obGoalLoseWeight => 'Lose weight';

  @override
  String get obGoalGainWeight => 'Gain weight';

  @override
  String get obGoalBuildMuscle => 'Build muscle';

  @override
  String get obNutritionTitle => 'Nutrition';

  @override
  String get obDietPattern => 'How do you eat?';

  @override
  String get obDietOmnivore => 'No restrictions';

  @override
  String get obDietVegetarian => 'Vegetarian';

  @override
  String get obDietVegan => 'Vegan';

  @override
  String get obDietPescatarian => 'Pescatarian';

  @override
  String get obIntolerances => 'Intolerances';

  @override
  String get obIntoleranceGluten => 'Gluten / celiac';

  @override
  String get obIntoleranceLactose => 'Lactose';

  @override
  String get obIntoleranceFructose => 'Fructose';

  @override
  String get obAllergiesLabel => 'Food allergies';

  @override
  String get obEatingDisorderQuestion =>
      'Have you ever been treated for an eating disorder?';

  @override
  String get obEatingDisorderWhy =>
      'If yes, Celia keeps your calories at maintenance instead of suggesting a deficit, and avoids weight-focused language.';

  @override
  String get obNutritionMode => 'Who plans your meals?';

  @override
  String get obModeAutomatic => 'Celia plans for me';

  @override
  String get obModeManual => 'I plan it myself';

  @override
  String get obWaterTarget => 'Daily water target (ml)';

  @override
  String get obTrainingTitle => 'Training';

  @override
  String get obTrainingLocation => 'Where will you train?';

  @override
  String get obLocationHome => 'At home';

  @override
  String get obLocationGym => 'At the gym';

  @override
  String get obLocationBoth => 'Both';

  @override
  String get obInjuriesLabel => 'Injuries or areas to avoid';

  @override
  String get obInjuryKnee => 'Knee';

  @override
  String get obInjuryLowerBack => 'Lower back';

  @override
  String get obInjuryShoulder => 'Shoulder';

  @override
  String get obInjuryNeck => 'Neck';

  @override
  String get obInjuryAnkle => 'Ankle';

  @override
  String get obInjuryWrist => 'Wrist';

  @override
  String get obConditionsLabel => 'Medical conditions';

  @override
  String get obConditionHypertension => 'High blood pressure';

  @override
  String get obConditionDiabetes => 'Diabetes';

  @override
  String get obConditionAsthma => 'Asthma';

  @override
  String get obConditionHeart => 'Heart condition';

  @override
  String get obConditionPregnancy => 'Pregnant or postpartum';

  @override
  String get obFitnessGoalLabel => 'What do you want from training?';

  @override
  String get obFitnessLoseFat => 'Lose fat';

  @override
  String get obFitnessStrength => 'Get stronger';

  @override
  String get obFitnessTone => 'Tone up';

  @override
  String get obFitnessHealth => 'General health';

  @override
  String get obFitnessTactical => 'Performance';

  @override
  String get obFitnessCustom => 'Something else';

  @override
  String get obOutcomesLabel => 'What else should Celia work on?';

  @override
  String get obOutcomeStress => 'Stress';

  @override
  String get obOutcomeSleep => 'Sleep';

  @override
  String get obOutcomeEnergy => 'Energy';

  @override
  String get obOutcomeHabits => 'Habits';

  @override
  String get obOutcomeConfidence => 'Confidence';

  @override
  String get obIntensityLabel => 'How hard do you want to go?';

  @override
  String get obIntensityEasy => 'Easy';

  @override
  String get obIntensityModerate => 'Moderate';

  @override
  String get obIntensityIntense => 'Intense';

  @override
  String get obExperienceLabel => 'How much have you trained before?';

  @override
  String get obExperienceBeginner => 'New to this';

  @override
  String get obExperienceRegular => 'I train regularly';

  @override
  String get obPlanningMode => 'Who plans your workouts?';

  @override
  String get obMinutesPerDay => 'Minutes per session';

  @override
  String obMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get obPreferredTime => 'Preferred time of day';

  @override
  String get obPickTime => 'Pick a time';

  @override
  String get obCoachingTitle => 'Life coaching';

  @override
  String get obMoodQuestion => 'How have you been feeling lately?';

  @override
  String get obMoodGreat => 'Great';

  @override
  String get obMoodOkay => 'Okay';

  @override
  String get obMoodTired => 'Tired';

  @override
  String get obMoodStressed => 'Stressed';

  @override
  String get obMoodLow => 'Low';

  @override
  String get obCoachingFocusLabel => 'Anything you would like to work on?';

  @override
  String get obCoachingFocusHint => 'A sentence is enough';

  @override
  String get obNotificationsTitle => 'Notifications';

  @override
  String get obNotificationsBody =>
      'Choose what you want to hear about. You can change this any time.';

  @override
  String get obNotifyMeals => 'Meal reminders';

  @override
  String get obNotifyWorkouts => 'Workout reminders';

  @override
  String get obNotifyWater => 'Water reminders';

  @override
  String get obNotifyProgress => 'Weekly progress';

  @override
  String get obNotifyCoach => 'Messages from Celia';

  @override
  String get obNotificationsPending =>
      'We are saving your choices now. Reminders start arriving when delivery is switched on in a coming update.';

  @override
  String get obWearablesTitle => 'Connect a wearable';

  @override
  String get obWearablesBody =>
      'Optional. Tell us what you use and we will connect it as soon as support is ready.';

  @override
  String get obWearableNone => 'Not now';

  @override
  String obSummaryTitle(String name) {
    return 'You are all set, $name';
  }

  @override
  String get obSummaryBody => 'This is what Celia will use to plan for you.';

  @override
  String get obSummaryGoal => 'Goal';

  @override
  String get obSummaryNutrition => 'Nutrition';

  @override
  String get obSummaryTraining => 'Training';

  @override
  String get obSummaryCoaching => 'Coaching';

  @override
  String get obSummaryEditLater =>
      'You can change any of this later in your profile.';

  @override
  String get obFirstRecommendation => 'Your first step today';

  @override
  String obRecoCalories(int kcal, int protein) {
    return 'Aim for about $kcal kcal today, with $protein g of protein.';
  }

  @override
  String obRecoTraining(int minutes) {
    return 'Do a $minutes minute session — Celia picks the exercises.';
  }

  @override
  String obRecoWater(int ml) {
    return 'Drink $ml ml of water.';
  }

  @override
  String get obRecoCheckIn =>
      'Take five minutes to check in with how you feel.';

  @override
  String get obEquipmentMode => 'Do you train with equipment?';

  @override
  String get obEquipmentBodyweight => 'Bodyweight only';

  @override
  String get obEquipmentWith => 'With equipment';

  @override
  String get obEquipmentWhich => 'What do you have?';

  @override
  String get obEquipmentRequired =>
      'Choose bodyweight or pick at least one item';

  @override
  String get obEquipDumbbell => 'Dumbbells';

  @override
  String get obEquipBarbell => 'Barbell';

  @override
  String get obEquipKettlebell => 'Kettlebell';

  @override
  String get obEquipBand => 'Resistance bands';

  @override
  String get obEquipCable => 'Cable machine';

  @override
  String get obEquipMachine => 'Gym machines';

  @override
  String get obEquipPullUpBar => 'Pull-up bar';

  @override
  String get obEquipJumpRope => 'Jump rope';

  @override
  String get obEquipMat => 'Yoga mat';

  @override
  String get genEquipmentMode => 'Equipment';

  @override
  String get genEquipmentBodyweight => 'Bodyweight only';

  @override
  String get genEquipmentWith => 'With equipment';

  @override
  String get profileMemory => 'What Celia remembers';

  @override
  String get memoryTitle => 'What Celia remembers';

  @override
  String get memoryIntro =>
      'Celia remembers you automatically from text chat and Avatar Mode: who you are, what you do, and what you talked about. You can delete anything here.';

  @override
  String get memoryFactsHeading => 'Remembered facts';

  @override
  String get memorySavedExplicit => 'Remembered';

  @override
  String memoryLearnedFact(String category) {
    return 'Remembered · $category';
  }

  @override
  String get memoryEpisodesHeading => 'Recent conversations';

  @override
  String get memoryEmpty => 'Celia has not saved any memories yet.';

  @override
  String get memoryLoadError => 'Could not load what Celia remembers.';

  @override
  String get memoryDeleteError => 'Could not delete that memory.';

  @override
  String get memoryClearAll => 'Clear all memory';

  @override
  String get memoryClearConfirmTitle => 'Clear everything Celia remembers?';

  @override
  String get memoryClearConfirmBody =>
      'This removes remembered facts and conversation summaries. Chat history stays. This cannot be undone.';

  @override
  String get memoryClearConfirmButton => 'Clear memory';

  @override
  String get memoryCleared => 'Memory cleared.';

  @override
  String get memoryFromChat => 'From chat';

  @override
  String get memoryFromAvatar => 'From Avatar Mode';

  @override
  String get memoryDeleteFact => 'Delete this fact';

  @override
  String get memoryDeleteEpisode => 'Delete this summary';
}
