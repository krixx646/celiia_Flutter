// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Celia Integral Coach';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionDone => 'Listo';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionSeeAll => 'Ver todo';

  @override
  String get actionYesDoIt => 'Sí, adelante';

  @override
  String get actionNotNow => 'Ahora no';

  @override
  String get loadingPreparing => 'Preparando a Celia...';

  @override
  String get loadingGeneric => 'Cargando...';

  @override
  String get errorGeneric => 'Algo ha salido mal. Inténtalo de nuevo.';

  @override
  String get errorCanceled => 'Acción cancelada.';

  @override
  String get errorTooManyRequests =>
      'Demasiados intentos. Espera un minuto e inténtalo de nuevo.';

  @override
  String get errorNetwork =>
      'Comprueba tu conexión a internet e inténtalo de nuevo.';

  @override
  String get errorBadCredentials => 'Correo o contraseña incorrectos.';

  @override
  String get errorEmailInUse =>
      'Este correo ya está en uso. Prueba a iniciar sesión.';

  @override
  String get errorWeakPassword =>
      'Usa una contraseña más segura e inténtalo de nuevo.';

  @override
  String get errorInvalidEmail => 'Introduce una dirección de correo válida.';

  @override
  String get errorNoPermission => 'No tienes permiso para hacer eso.';

  @override
  String get errorNotSignedIn => 'Inicia sesión e inténtalo de nuevo.';

  @override
  String get errorDeleteAccount =>
      'No hemos podido eliminar tu cuenta. Inténtalo de nuevo.';

  @override
  String get errorNoConversation =>
      'Empieza una conversación nueva para continuar.';

  @override
  String get errorNoPlayableVideos =>
      'Aún no hay vídeos reproducibles para esta rutina.';

  @override
  String get errorLoadRoutines =>
      'No se pudieron cargar las rutinas ahora mismo. Inténtalo de nuevo.';

  @override
  String get errorLoadSavedRoutines =>
      'No se pudieron cargar las rutinas guardadas ahora mismo. Inténtalo de nuevo.';

  @override
  String get errorGenerateRoutine =>
      'No se pudo generar una rutina ahora mismo. Inténtalo de nuevo.';

  @override
  String get errorLoadChats =>
      'No se pueden cargar los chats guardados ahora mismo.';

  @override
  String get errorCeliaUnavailable =>
      'Celia no está disponible ahora mismo. Inténtalo de nuevo.';

  @override
  String get errorOpenConversation => 'No se pudo abrir esa conversación.';

  @override
  String get errorDeleteConversation =>
      'No se pudo eliminar esta conversación. Inténtalo de nuevo.';

  @override
  String get errorSignIn => 'No se pudo iniciar sesión. Inténtalo de nuevo.';

  @override
  String get errorCreateAccount =>
      'No se pudo crear tu cuenta. Inténtalo de nuevo.';

  @override
  String get errorSendResetEmail =>
      'No se pudo enviar el correo de restablecimiento. Inténtalo de nuevo.';

  @override
  String get errorSendVerificationEmail =>
      'No se pudo enviar el correo de verificación. Inténtalo de nuevo.';

  @override
  String get errorGoogleSignIn =>
      'No se pudo iniciar sesión con Google. Inténtalo de nuevo.';

  @override
  String get errorAppleSignIn =>
      'No se pudo iniciar sesión con Apple. Inténtalo de nuevo.';

  @override
  String get errorRefreshNutrition =>
      'No se pudieron actualizar los datos de nutrición.';

  @override
  String get errorLoadNutritionProfile =>
      'No se pudo cargar tu perfil nutricional.';

  @override
  String get startupErrorTitle => 'No se puede iniciar la aplicación';

  @override
  String get startupErrorBody =>
      'Cierra la aplicación y vuelve a abrirla. Si el problema continúa, contacta con soporte.';

  @override
  String get authTagline => 'Tu compañera de entrenamiento';

  @override
  String get authSignUp => 'Crear cuenta';

  @override
  String get authLogIn => 'Iniciar sesión';

  @override
  String authVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get authForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get authOr => 'O';

  @override
  String get authContinueWithGoogle => 'Continuar con Google';

  @override
  String get authContinueWithApple => 'Continuar con Apple';

  @override
  String get authAuthenticating => 'Autenticando...';

  @override
  String get authEnterYourName => 'Introduce tu nombre.';

  @override
  String get authNeedAccount => '¿No tienes cuenta? Regístrate';

  @override
  String get authHaveAccount => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get authFieldName => 'Tu nombre';

  @override
  String get authFieldEmail => 'Correo electrónico';

  @override
  String get authFieldPassword => 'Contraseña';

  @override
  String get verifyEmailTitle => 'Verifica tu correo';

  @override
  String get verifyEmailHeading => 'Revisa tu bandeja de entrada';

  @override
  String get verifyEmailBody =>
      'Hemos enviado un enlace de verificación a tu correo.';

  @override
  String get verifyEmailSent => '¡Correo de verificación enviado!';

  @override
  String get verifyEmailContinue => 'Ya lo verifiqué, continuar';

  @override
  String get verifyEmailSignOut => 'Cerrar sesión';

  @override
  String get verifyEmailSending => 'Enviando...';

  @override
  String get verifyEmailResend => 'Reenviar correo de verificación';

  @override
  String verifyEmailResendIn(int seconds) {
    return 'Reenviar en $seconds s';
  }

  @override
  String verifyEmailAddress(String email) {
    return 'Correo: $email';
  }

  @override
  String get forgotPasswordTitle => 'Recuperar contraseña';

  @override
  String get forgotPasswordBody =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get forgotPasswordEmptyEmail => 'Introduce un correo electrónico';

  @override
  String get forgotPasswordSent => 'Correo de restablecimiento enviado.';

  @override
  String get forgotPasswordSend => 'Enviar enlace';

  @override
  String get forgotPasswordSending => 'Enviando...';

  @override
  String get nameSetupTitle => '¿Cómo quieres que Celia te llame?';

  @override
  String get nameSetupBody =>
      'Usamos tu nombre en toda la aplicación para que el entrenamiento sea más cercano.';

  @override
  String get nameSetupSaveFailed =>
      'No se pudo guardar tu nombre. Inténtalo de nuevo.';

  @override
  String get homeGoodMorning => 'Buenos días,';

  @override
  String get homeCeliaActive => 'CELIA ACTIVA';

  @override
  String get homeGenerateRoutine => 'Crea tu rutina\npersonalizada\ncon IA';

  @override
  String get homeCreateRoutine => 'Crear rutina';

  @override
  String get homeQuickActions => 'Acciones rápidas';

  @override
  String get homeUpNext => 'A continuación';

  @override
  String get homeNoUpcoming =>
      'Aún no tienes rutinas pendientes.\nCrea una o explora la biblioteca.';

  @override
  String get homeChatWithCelia => 'Habla con Celia';

  @override
  String get homeChatSubtitle => 'Pregunta sobre tu técnica o dieta';

  @override
  String get homeScanMeal => 'Escanear comida';

  @override
  String get homeScanMealSubtitle => 'Identifica alimentos y calorías';

  @override
  String get homeNutrition => 'Nutrición';

  @override
  String get homeNutritionSubtitle => 'Consulta calorías, macros y comidas';

  @override
  String get homeBrowseLibrary => 'Explorar\nbiblioteca';

  @override
  String get homeTrackProgress => 'Seguir\nprogreso';

  @override
  String get chatTitle => 'Entrenadora Celia';

  @override
  String get chatEmptyPrompt =>
      '¿En qué puedo ayudarte\nhoy con tu entrenamiento?';

  @override
  String get chatYourChats => 'Tus conversaciones';

  @override
  String get chatNoSavedChats => 'Aún no tienes conversaciones guardadas.';

  @override
  String get chatHistory => 'Historial de chats';

  @override
  String get chatNew => 'Nueva conversación';

  @override
  String get chatOpening => 'Abriendo conversación...';

  @override
  String get chatScanAMeal => 'Escanear una comida';

  @override
  String get chatInputHint =>
      'Pregúntale a Celia lo que quieras sobre tu entrenamiento...';

  @override
  String get chatMicTooltip => 'Mantén pulsado para hablar';

  @override
  String get chatListening => 'Escuchando…';

  @override
  String get chatMicDenied =>
      'Se necesita acceso al micrófono para hablar con Celia.';

  @override
  String get chatSpeechUnavailable =>
      'El reconocimiento de voz no está disponible en este dispositivo.';

  @override
  String get chatVoiceEmpty =>
      'Couldn\'t catch that. Hold the mic a bit longer and speak clearly.';

  @override
  String get chatVoiceFailed =>
      'Voice failed. Check your connection and try again.';

  @override
  String get avatarModeReady => 'Lista';

  @override
  String get avatarModeGreeting =>
      '¡Hola! Soy Celia. ¿Listo para entrenar, registrar una comida o planificar tu día?';

  @override
  String avatarModeGreetingNamed(String name) {
    return '¡Hola, $name! Soy Celia. ¿Listo para entrenar, registrar una comida o planificar tu día?';
  }

  @override
  String get avatarModeThinking => 'Pensando…';

  @override
  String get avatarModeSpeaking => 'Hablando…';

  @override
  String get avatarModeHoldToTalk => 'Mantén pulsado para hablar';

  @override
  String get avatarModeExit => 'Modo manual';

  @override
  String get avatarModeConfirmTitle => '¿Confirmar con Celia?';

  @override
  String get avatarModeConfirmBody =>
      'Celia quiere guardar algo. ¿Lo permites?';

  @override
  String get avatarModeConfirmYes => 'Permitir';

  @override
  String get chatCouldNotOpenRoutine => 'No se pudo abrir esa rutina';

  @override
  String get chatThisRoutine => 'esta rutina';

  @override
  String get chatThisMeal => 'esta comida';

  @override
  String get chatYourRoutine => 'Tu rutina';

  @override
  String chatMoreExercises(int count) {
    return '+ $count más';
  }

  @override
  String get chatEmptySubtitle =>
      'Pregúntame por tu entrenamiento, tu comida o tu progreso.';

  @override
  String chatLoggedToday(int calories) {
    return 'Hoy has registrado $calories kcal.';
  }

  @override
  String get chatSuggestionHiit => 'Créame una rutina HIIT de 20 minutos';

  @override
  String get chatSuggestionDinner => '¿Qué debería cenar hoy?';

  @override
  String get chatSuggestionProgress => '¿Cómo voy esta semana?';

  @override
  String get chatSuggestionIngredients => 'Tengo pollo, arroz y espinacas';

  @override
  String get chatJustNow => 'Ahora mismo';

  @override
  String chatMinutesAgo(int minutes) {
    return 'hace $minutes min';
  }

  @override
  String chatHoursAgo(int hours) {
    return 'hace $hours h';
  }

  @override
  String chatDaysAgo(int days) {
    return 'hace $days d';
  }

  @override
  String get chatRoutineAlreadySaved =>
      'Ya está en tu biblioteca: toca para abrir';

  @override
  String get chatRoutineTapToOpen => 'Toca para abrir';

  @override
  String get chatToolCancelled => 'Cancelado';

  @override
  String chatToolFailed(String label) {
    return '$label: no funcionó';
  }

  @override
  String get chatToolRoutineSaveFailed => 'No se pudo guardar la rutina';

  @override
  String get chatToolRoutineSaved => 'Guardado en tu biblioteca';

  @override
  String get chatToolMealLogged => 'Añadido al registro de hoy';

  @override
  String get chatToolRoutineAdded => 'Añadido a tu biblioteca';

  @override
  String get activityCheckingProgress => 'Revisando tu progreso';

  @override
  String get activityCheckingNutrition => 'Revisando lo que has comido hoy';

  @override
  String get activityReviewingMeals => 'Revisando tus comidas recientes';

  @override
  String get activityLookingAtRoutines => 'Consultando tus rutinas';

  @override
  String get activityReadingRoutine => 'Leyendo esa rutina';

  @override
  String get activitySearchingLibrary =>
      'Buscando en la biblioteca de ejercicios';

  @override
  String get activityBuildingRoutine => 'Creando tu rutina';

  @override
  String get activityLoggingMeal => 'Registrando tu comida';

  @override
  String get activitySavingToLibrary => 'Guardando en tu biblioteca';

  @override
  String get activityWorking => 'Trabajando en ello';

  @override
  String get specialistPatriciaHelping => 'Patricia te ayuda con la nutrición';

  @override
  String get specialistCarlosHelping => 'Carlos te ayuda con el entrenamiento';

  @override
  String approvalSaveRoutineWithCount(String name, int count) {
    return '¿Guardar «$name» con $count ejercicios en tu biblioteca?';
  }

  @override
  String approvalSaveRoutine(String name) {
    return '¿Guardar «$name» en tu biblioteca?';
  }

  @override
  String approvalLogMealWithCalories(String name, int calories) {
    return '¿Registrar «$name» con $calories kcal?';
  }

  @override
  String approvalLogMeal(String name) {
    return '¿Registrar «$name»?';
  }

  @override
  String get approvalAddRoutine => '¿Añadir esta rutina a tu biblioteca?';

  @override
  String get approvalGeneric => '¿Permitir que Celia haga esto?';

  @override
  String get libraryTitle => 'Biblioteca de rutinas';

  @override
  String librarySteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '$count ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmpty => 'Aún no hay rutinas';

  @override
  String get libraryEmptyBody =>
      'Crea y publica rutinas desde el panel de administración.';

  @override
  String get libraryLoadFailed => 'No se pudieron cargar las rutinas';

  @override
  String get routineStartWorkout => 'Empezar entrenamiento';

  @override
  String get routineNoSteps => 'No hay ejercicios disponibles';

  @override
  String get routineNoVideoForStep =>
      'No hay vídeo disponible para este ejercicio';

  @override
  String get routineVideoProcessing =>
      'El vídeo se está procesando. Inténtalo de nuevo más tarde.';

  @override
  String get routineMissingPlaybackUrl =>
      'Falta la URL de reproducción de este vídeo';

  @override
  String get routinePreviewBanner => 'VISTA PREVIA — vídeo completo muy pronto';

  @override
  String get routinePreview => 'VISTA PREVIA';

  @override
  String get routineDetails => 'Detalles';

  @override
  String get routineNotFound => 'Rutina no encontrada';

  @override
  String routineCompletedTimes(int count) {
    return 'Completada $count veces';
  }

  @override
  String get playerVideoUnavailable =>
      'Este vídeo no está disponible en este momento.';

  @override
  String get playerSteps => 'Ejercicios';

  @override
  String playerStepCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get playerNoPlayableVideos => 'No hay vídeos reproducibles';

  @override
  String get playerWorkoutComplete => '¡Entrenamiento completado!';

  @override
  String get playerSavingStreak => 'Guardando en tu racha…';

  @override
  String get playerSavedStreak => 'Guardado en tu racha';

  @override
  String get playerRetrySave => 'Reintentar guardado';

  @override
  String get playerReplay => 'Repetir';

  @override
  String get playerNotReady => 'El reproductor no está listo';

  @override
  String get playerPreviewUnavailable =>
      'La vista previa no está disponible ahora mismo.';

  @override
  String playerClipCounter(int current, int total, String duration) {
    return 'Clip $current de $total · $duration';
  }

  @override
  String get playerErrorLoadingVideo => 'Error al cargar el vídeo';

  @override
  String get playerLoadingVideo => 'Cargando vídeo...';

  @override
  String get playerFailedToLoadVideo => 'No se pudo cargar el vídeo';

  @override
  String get playerNotInitialized =>
      'El reproductor de vídeo no se ha inicializado';

  @override
  String guidedExerciseCounter(int current, int total) {
    return 'Ejercicio $current/$total';
  }

  @override
  String get guidedGetReady => 'PREPÁRATE';

  @override
  String guidedSetOf(int current, int total) {
    return 'Serie $current de $total';
  }

  @override
  String get guidedRest => 'DESCANSO';

  @override
  String get guidedSkipRest => 'Saltar descanso';

  @override
  String get guidedPaused => 'En pausa';

  @override
  String get guidedResume => 'Reanudar';

  @override
  String get guidedWorkoutComplete => 'Entrenamiento completado';

  @override
  String get guidedEndTitle => '¿Terminar el entrenamiento?';

  @override
  String get guidedEndBody => 'No se guardará tu progreso de esta sesión.';

  @override
  String get guidedKeepGoing => 'Seguir';

  @override
  String get guidedEnd => 'Terminar';

  @override
  String guidedReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repeticiones',
      one: '$count repetición',
    );
    return '$_temp0';
  }

  @override
  String get generateSheetTitle => 'Crear rutina con IA';

  @override
  String get generateSheetPrompt => '¿Qué tipo de entrenamiento quieres?';

  @override
  String get generateSheetHint =>
      'Por ejemplo: «Estiramientos rápidos para despertarme» o «Fuerza de cuerpo completo para principiantes»';

  @override
  String get generateSheetDuration => 'Duración';

  @override
  String generateSheetMinutes(int count) {
    return '$count min';
  }

  @override
  String get generateSheetDifficulty => 'Dificultad';

  @override
  String get generateSheetEquipment => 'Material disponible';

  @override
  String get generateSheetGenerating => 'Creando...';

  @override
  String get generateSheetSubmit => 'Crear rutina';

  @override
  String get generateSheetDescribeFirst =>
      'Describe el entrenamiento que quieres';

  @override
  String generateSheetAlreadyExists(String title) {
    return 'Ya tienes esta: $title';
  }

  @override
  String generateSheetCreated(String title) {
    return 'Creada: $title';
  }

  @override
  String get generateSheetFailed => 'No se pudo generar la rutina';

  @override
  String get guidedNoExercises => 'Esta rutina aún no tiene ejercicios.';

  @override
  String get guidedStartFailed =>
      'No se puede iniciar este entrenamiento ahora mismo. Inténtalo de nuevo.';

  @override
  String get guidedSaveFailed =>
      'No se pudo guardar este entrenamiento. Toca reintentar para actualizar tu racha.';

  @override
  String guidedOfReps(int count) {
    return 'de $count repeticiones';
  }

  @override
  String get guidedHold => 'mantén';

  @override
  String get guidedNextSet => 'Siguiente serie';

  @override
  String get guidedUpNext => 'A continuación';

  @override
  String guidedSetsHold(int sets, int seconds) {
    return '$sets × ${seconds}s de mantenimiento';
  }

  @override
  String coachGetReady(String exercise) {
    return 'Prepárate. $exercise';
  }

  @override
  String coachStartReps(int count) {
    return 'Vamos. $count repeticiones.';
  }

  @override
  String coachStartHold(int seconds) {
    return 'Mantén durante $seconds segundos.';
  }

  @override
  String coachRest(String exercise) {
    return 'Descanso. Siguiente: $exercise';
  }

  @override
  String get coachRestShort => 'Descanso.';

  @override
  String get coachComplete => 'Buen trabajo. Entrenamiento terminado.';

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
      'No se encontraron vídeos reproducibles en esta rutina.';

  @override
  String get playerLoadRoutineFailed =>
      'No se puede cargar esta rutina ahora mismo. Inténtalo de nuevo.';

  @override
  String playerStepLoadFailedSkipping(String title) {
    return 'No se pudo cargar «$title». Saltando…';
  }

  @override
  String playerStepLoadFailed(String title) {
    return 'No se pudo cargar «$title».';
  }

  @override
  String get playerSaveCompletionFailed =>
      'No se pudo guardar la finalización. Toca reintentar para actualizar tu racha.';

  @override
  String playerStepPreviewSubtitle(String duration) {
    return '$duration • Vista previa';
  }

  @override
  String get playerNoVideosReady =>
      'Esta rutina todavía no tiene vídeos listos para reproducir.';

  @override
  String get playerPlaybackFailed =>
      'No se puede reproducir este vídeo ahora mismo. Inténtalo de nuevo.';

  @override
  String get libraryTabCurated => 'Seleccionadas';

  @override
  String get libraryTabAiGenerated => 'Generadas con IA';

  @override
  String get profileClub => 'The Fit Club';

  @override
  String get clubSheetTitle => 'Únete a The Fit Club';

  @override
  String get clubSheetBody =>
      'El club tiene su propia app, donde los miembros se reúnen y siguen a la comunidad.';

  @override
  String get clubSheetNote =>
      'Esta es una versión inicial y pronto será reemplazada por la app completa del club. Se abre en tu navegador.';

  @override
  String get clubOpenButton => 'Abrir el club';

  @override
  String get clubOpenFailed => 'No se pudo abrir el club. Inténtalo de nuevo.';

  @override
  String get updateAvailableTitle => 'Actualización disponible';

  @override
  String get updateAvailableBody =>
      'Hay una versión más nueva de Celia. Actualiza para obtener las últimas mejoras.';

  @override
  String get updateRequiredTitle => 'Actualización necesaria';

  @override
  String get updateRequiredBody =>
      'Esta versión de Celia ya no es compatible. Actualiza para continuar.';

  @override
  String get updateNow => 'Actualizar';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get updateOpenFailed =>
      'No se pudo iniciar la actualización. Inténtalo de nuevo.';

  @override
  String get libraryTabHowTo => 'Cómo hacerlo';

  @override
  String get libraryHowToIntro =>
      'Escribe un ejercicio, o una serie como \"pecho y tríceps con mancuernas\", para ver cómo hacerlo correctamente con demostraciones completas.';

  @override
  String get libraryHowToSearchHint =>
      'p. ej. remo con mancuerna, o espalda y bíceps';

  @override
  String howToPlaySeries(int count) {
    return 'Reproducir serie ($count)';
  }

  @override
  String get howToSeriesTitle => 'Serie de técnica';

  @override
  String get howToNext => 'Siguiente';

  @override
  String get howToRest => 'Descanso';

  @override
  String howToUpNext(String name) {
    return 'A continuación: $name';
  }

  @override
  String get howToUpNextBadge => 'Siguiente';

  @override
  String get howToChooseNextHint => 'Toca un ejercicio para elegir cuál sigue.';

  @override
  String get howToSeriesDone => 'Serie completada';

  @override
  String get howToPlayAgain => 'Repetir';

  @override
  String get howToDone => 'Listo';

  @override
  String libraryHowToNoMatch(String query) {
    return 'Aún no hay demostración para \"$query\". Prueba con otro nombre de ejercicio.';
  }

  @override
  String get profileSavedRoutines => 'Rutinas guardadas';

  @override
  String get savedRoutinesNoFavorites => 'Aún no tienes rutinas favoritas.';

  @override
  String get savedRoutinesEmpty => 'Aún no tienes rutinas guardadas.';

  @override
  String get actionFavorite => 'Añadir a favoritos';

  @override
  String get actionUnfavorite => 'Quitar de favoritos';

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
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Media';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String get categoryStrength => 'Fuerza';

  @override
  String get categoryCardio => 'Cardio';

  @override
  String get categoryFlexibility => 'Flexibilidad';

  @override
  String get categoryMindfulness => 'Mindfulness';

  @override
  String get categoryDance => 'Baile';

  @override
  String get categoryHiit => 'HIIT';

  @override
  String get categoryYoga => 'Yoga';

  @override
  String get categoryCustom => 'Personalizada';

  @override
  String get navHome => 'Inicio';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Perfil';

  @override
  String get equipmentNone => 'Ninguno';

  @override
  String get equipmentDumbbells => 'Mancuernas';

  @override
  String get equipmentResistanceBands => 'Bandas elásticas';

  @override
  String get equipmentYogaMat => 'Esterilla';

  @override
  String get equipmentKettlebell => 'Pesa rusa';

  @override
  String get equipmentPullUpBar => 'Barra de dominadas';

  @override
  String get equipmentJumpRope => 'Comba';

  @override
  String get nutritionTitle => 'Nutrición';

  @override
  String get nutritionSubtitle => 'Calorías, macros e historial de comidas';

  @override
  String get nutritionSetGoalsTitle => 'Define tus objetivos diarios';

  @override
  String get nutritionSetGoalsBody =>
      'Añade tu peso, altura, edad y sexo para que Celia calcule cuántas calorías y nutrientes necesitas cada día.';

  @override
  String get nutritionSetUpGoals => 'Definir objetivos';

  @override
  String get nutritionDailyTarget => 'Objetivo diario';

  @override
  String get nutritionDailyGoals => 'Objetivos diarios';

  @override
  String nutritionKcal(int calories) {
    return '$calories kcal';
  }

  @override
  String nutritionMacroSummary(int protein, int carbs, int fat) {
    return 'P $protein g · C $carbs g · G $fat g';
  }

  @override
  String get nutritionToday => 'Hoy';

  @override
  String get nutritionMealHistory => 'Historial de comidas';

  @override
  String get nutritionCeliaInsights => 'Consejos de Celia';

  @override
  String get nutritionWeeklyTrend => 'Tendencia semanal';

  @override
  String nutritionTodayMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '$count comida',
    );
    return 'kcal · $_temp0';
  }

  @override
  String nutritionTodayOfTargetMeals(int target, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '$count comida',
    );
    return 'de $target kcal · $_temp0';
  }

  @override
  String get nutritionWeekdayInitials => 'L,M,X,J,V,S,D';

  @override
  String get nutritionFieldFoodName => 'Nombre del alimento';

  @override
  String get nutritionFieldGrams => 'Gramos';

  @override
  String get nutritionFieldCalories => 'Calorías';

  @override
  String get scannerStatusAnalyzing => 'ANALIZANDO...';

  @override
  String get scannerStatusIdle => 'ESCÁNER CELIA';

  @override
  String get scannerFieldFoodName => 'Nombre del alimento';

  @override
  String get scannerFieldGrams => 'Gramos';

  @override
  String get scannerFieldCalories => 'Calorías';

  @override
  String get scannerFieldPro => 'Pro';

  @override
  String get scannerMacroPro => 'PRO';

  @override
  String get scannerMacroCarb => 'CARB';

  @override
  String get scannerMacroFat => 'GRASA';

  @override
  String scannerRemainingAfterLogging(int calories, int grams) {
    return 'Te quedan $calories kcal y $grams g de proteína hoy';
  }

  @override
  String scannerOverTargetAfterLogging(int calories) {
    return '$calories kcal por encima de tu objetivo diario';
  }

  @override
  String get scannerButtonAnalyzing => 'Analizando';

  @override
  String get scannerButtonQuotaNeeded => 'Falta cuota';

  @override
  String get scannerButtonScanNow => 'Escanear ahora';

  @override
  String get scannerButtonLogging => 'Guardando';

  @override
  String get scannerButtonLogMeal => 'Registrar comida';

  @override
  String get scannerNoClearFood =>
      'Aún no se detecta comida con claridad. Prueba con más luz o acércate.';

  @override
  String get scannerReviewLowConfidence =>
      'Poca confianza — revisa los alimentos y las porciones antes de registrar.';

  @override
  String get scannerErrorCameraPermission =>
      'Se necesita permiso de cámara para escanear comidas.';

  @override
  String get scannerErrorBackendMissing =>
      'El servidor del escáner de calorías aún no está configurado.';

  @override
  String get scannerErrorApiKeyInvalid =>
      'La clave de API de OpenAI para el escaneo de calorías no es válida. Reemplázala en el entorno del servidor, vuelve a desplegar e inténtalo de nuevo.';

  @override
  String get scannerErrorApiKeyMissing =>
      'Se requiere una clave de API de OpenAI para el escaneo de calorías. Añádela en Vercel, vuelve a desplegar e inténtalo de nuevo.';

  @override
  String get scannerErrorQuotaExhausted =>
      'Se han agotado los créditos de OpenAI para el escaneo de calorías. Añade créditos o sube el límite de facturación e inténtalo de nuevo.';

  @override
  String get scannerErrorTimeout =>
      'Celia necesitaba más tiempo para analizar esta comida. Mantén la cámara firme y escanea de nuevo.';

  @override
  String get scannerErrorNotSignedIn =>
      'Inicia sesión antes de escanear comidas.';

  @override
  String get scannerErrorMealTableMissing =>
      'La tabla de registro de comidas aún no está lista. El resultado del escaneo sigue disponible.';

  @override
  String get scannerErrorGeneric =>
      'Celia aún no ha podido analizar esta comida. Mantén la cámara firme, centra la comida y escanea de nuevo.';

  @override
  String nutritionGrams(String grams) {
    return '$grams g';
  }

  @override
  String nutritionMealSubtitle(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos',
      one: '$count alimento',
    );
    return '$time · $_temp0';
  }

  @override
  String get nutritionMealDetails => 'Detalles de la comida';

  @override
  String get nutritionFoodItems => 'Alimentos';

  @override
  String nutritionItemSubtitle(int grams, int calories) {
    return '$grams g · $calories kcal';
  }

  @override
  String get nutritionNeedsOneItem =>
      'Una comida necesita al menos un alimento.';

  @override
  String get nutritionMealUpdated => 'Comida actualizada';

  @override
  String nutritionUpdateFailed(String error) {
    return 'No se pudo actualizar la comida: $error';
  }

  @override
  String get nutritionDeleteMealTitle => '¿Eliminar la comida?';

  @override
  String get nutritionDeleteMealBody =>
      'Esto la quitará de tu historial de nutrición.';

  @override
  String get nutritionDeleteMeal => 'Eliminar comida';

  @override
  String nutritionDeleteFailed(String error) {
    return 'No se pudo eliminar la comida: $error';
  }

  @override
  String get nutritionEditFood => 'Editar alimento';

  @override
  String get nutritionSaveFood => 'Guardar alimento';

  @override
  String get nutritionLoadFailed => 'No se pudieron cargar las comidas';

  @override
  String get nutritionLoadFailedBody =>
      'Desliza para actualizar o comprueba la conexión con el servidor.';

  @override
  String get nutritionNoMeals => 'Aún no has registrado comidas';

  @override
  String get nutritionNoMealsBody =>
      'Escanea tu primera comida y Celia empezará tu historial de nutrición.';

  @override
  String get progressToday => 'Hoy';

  @override
  String get progressSetGoals =>
      'Define tus objetivos de nutrición para activar el seguimiento de calorías y macros.';

  @override
  String progressOfTarget(int target) {
    return 'de $target kcal';
  }

  @override
  String progressMacroAmount(int consumed, int target) {
    return '$consumed / $target g';
  }

  @override
  String progressKcalOver(int calories) {
    return '$calories kcal de más';
  }

  @override
  String progressKcalLeft(int calories) {
    return '$calories kcal restantes';
  }

  @override
  String get progressProtein => 'Proteína';

  @override
  String get progressCarbs => 'Carbohidratos';

  @override
  String get progressFat => 'Grasa';

  @override
  String get scannerEditItem => 'Editar alimento';

  @override
  String get scannerSaveChanges => 'Guardar cambios';

  @override
  String scannerItemCalories(String name, int calories) {
    return '$name · $calories kcal';
  }

  @override
  String scannerConfidence(int percent, String provider) {
    return 'Confianza $percent % · $provider';
  }

  @override
  String scannerMoreItems(int count) {
    return '+ $count alimentos más incluidos en este registro';
  }

  @override
  String get scannerIfYouLog => 'Si registras esta comida';

  @override
  String scannerAfterLogging(int after, int target) {
    return '$after / $target kcal hoy';
  }

  @override
  String scannerGramsDecimal(String grams) {
    return '$grams g';
  }

  @override
  String scannerItemServing(String name, int grams) {
    return '$name · $grams g';
  }

  @override
  String get scannerNoMealDetected => 'No se detectó ninguna comida';

  @override
  String onboardingWelcome(String name) {
    return 'Bienvenido, $name';
  }

  @override
  String get onboardingGender => 'Sexo';

  @override
  String get onboardingCalculateGoals => 'Calcular mis objetivos';

  @override
  String get onboardingScanFirstMeal => 'Escanear mi primera comida';

  @override
  String get onboardingExploreRoutines => 'Explorar rutinas';

  @override
  String get onboardingGoHome => 'Ir al inicio';

  @override
  String get onboardingDailyTargets => 'Tus objetivos diarios';

  @override
  String onboardingProtein(int grams) {
    return 'Proteína $grams g ·';
  }

  @override
  String onboardingMacroTargets(int protein, int carbs, int fat) {
    return 'Proteínas $protein g • Carbohidratos $carbs g • Grasas $fat g';
  }

  @override
  String get onboardingTargetsReady =>
      'Tus objetivos nutricionales diarios están listos. Elige cómo quieres empezar.';

  @override
  String get onboardingWeightKg => 'Peso (kg)';

  @override
  String get onboardingHeightCm => 'Altura (cm)';

  @override
  String get onboardingAge => 'Edad';

  @override
  String get onboardingInvalidWeight => 'Introduce un peso válido en kg.';

  @override
  String get onboardingInvalidHeight => 'Introduce una altura válida en cm.';

  @override
  String get onboardingInvalidAge =>
      'Introduce una edad válida entre 13 y 100.';

  @override
  String get onboardingSaveFailed =>
      'No se pudo guardar tu perfil nutricional.';

  @override
  String get genderMale => 'Hombre';

  @override
  String get genderFemale => 'Mujer';

  @override
  String get genderOther => 'Otro';

  @override
  String get nutritionSetupTitle => 'Objetivos diarios de nutrición';

  @override
  String get nutritionSetupBody =>
      'Cuéntale a Celia cómo es tu cuerpo para que calcule tus calorías y macros diarios.';

  @override
  String get nutritionSetupGender => 'Sexo';

  @override
  String get nutritionSetupFootnote =>
      'Celia usa tu peso, altura, edad y sexo para estimar tus objetivos diarios de calorías y macros con un nivel de actividad moderado.';

  @override
  String get nutritionSourcesTitle => 'Cómo se calculan estos objetivos';

  @override
  String get nutritionSourcesBody =>
      'Las calorías diarias usan la ecuación de energía en reposo de Mifflin–St Jeor con un factor de actividad física moderada (aprox. 1,55). La proteína se estima cerca de 1,8 g por kg de peso corporal para adultos activos. La grasa se sitúa cerca del 25 % de las calorías, y los carbohidratos completan el resto — dentro de rangos habituales de orientación dietética.';

  @override
  String get nutritionSourcesDisclaimer =>
      'Estas cifras son solo estimaciones generales de bienestar. No son un diagnóstico, una prescripción ni un sustituto del consejo de un profesional sanitario o un dietista-nutricionista cualificado.';

  @override
  String get nutritionSetupSave => 'Guardar objetivos';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileCeliaAi => 'Celia IA';

  @override
  String get profileEliteMember => 'Miembro';

  @override
  String get profileAccount => 'Cuenta';

  @override
  String profileSignedInAs(String email) {
    return 'Sesión iniciada como:\n$email';
  }

  @override
  String get profileUnknownEmail => 'Desconocido';

  @override
  String get profileDarkMode => 'Modo oscuro';

  @override
  String get profileAvatarMode => 'Modo avatar';

  @override
  String get profileAvatarModeSubtitle => 'Habla con Celia a pantalla completa';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileLogOutTitle => '¿Cerrar sesión?';

  @override
  String get profileLogOutBody => '¿Seguro que quieres cerrar sesión?';

  @override
  String get profileLogOut => 'Cerrar sesión';

  @override
  String get profileLogOutButton => 'Cerrar sesión';

  @override
  String get profileDeleteAccount => 'Eliminar cuenta';

  @override
  String get profileDeleteAccountConfirmTitle => '¿Eliminar tu cuenta?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'Esto elimina permanentemente tu cuenta y todos tus datos, incluidas las rutinas guardadas, el registro de comidas y el historial de chat. No se puede deshacer.';

  @override
  String get profileDeleteAccountPasswordPrompt =>
      'Introduce tu contraseña para confirmar.';

  @override
  String get profileDeleteAccountPasswordLabel => 'Contraseña';

  @override
  String get profileDeleteAccountButton => 'Eliminar mi cuenta';

  @override
  String get profileFavoriteRoutines => 'Rutinas favoritas';

  @override
  String get profileSubscription => 'Suscripción';

  @override
  String get profileNutrition => 'Nutrición';

  @override
  String get profileHelpSupport => 'Ayuda y soporte';

  @override
  String get profileFriend => 'Amigo';

  @override
  String get profileStatSaved => 'Guardadas';

  @override
  String get profileStatStreak => 'Racha';

  @override
  String get profileStatWorkouts => 'Entrenos';

  @override
  String get streakDayOneStarted =>
      'Día 1 empezado — vuelve mañana para construir tu racha.';

  @override
  String get streakRebuild =>
      'Ayer estuviste activo — registra una comida o completa un entrenamiento hoy para recuperar tu racha.';

  @override
  String get streakStart =>
      'Registra una comida o completa un entrenamiento para empezar tu racha.';

  @override
  String streakLongRun(int days) {
    return '¡Racha de $days días! Sigue así — Celia está siguiendo tu constancia.';
  }

  @override
  String streakBothLogged(int days) {
    return 'Racha de $days días — hoy has registrado entrenamiento y nutrición.';
  }

  @override
  String streakNeedWorkout(int days) {
    return 'Racha de $days días. Un entrenamiento corto redondearía el día.';
  }

  @override
  String streakNeedMeal(int days) {
    return 'Racha de $days días. Registra una comida para seguir tu alimentación.';
  }

  @override
  String streakStayActive(int days) {
    return 'Racha de $days días — mantente activo hoy.';
  }

  @override
  String get editProfileTitle => 'Editar perfil';

  @override
  String get editProfileName => 'Nombre';

  @override
  String get editProfileFootnote =>
      'Los cambios se guardan en tu cuenta y aparecerán en Inicio y Perfil.';

  @override
  String get editProfileSaveFailed =>
      'No se pudo actualizar el perfil. Inténtalo de nuevo.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSystem => 'Idioma del dispositivo';

  @override
  String get languageSystemSubtitle =>
      'Usar el idioma configurado en tu teléfono';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageSpanish => 'Español';

  @override
  String get insightStartFuelingTitle => 'Empieza a alimentarte hoy';

  @override
  String get insightStartFuelingBody =>
      'Tienes todo tu presupuesto de calorías disponible. Escanea o registra tu primera comida para no perder el ritmo.';

  @override
  String get insightAboveTargetTitle => 'Por encima del objetivo';

  @override
  String insightAboveTargetBody(int calories) {
    return 'Estás $calories kcal por encima de tu objetivo diario. Cena algo más ligero o añade un entrenamiento corto.';
  }

  @override
  String get insightLowProteinTitle => 'Te falta proteína';

  @override
  String insightLowProteinBody(int grams) {
    return 'Aún necesitas unos $grams g de proteína hoy para llegar a tu objetivo.';
  }

  @override
  String get insightAlmostThereTitle => 'Casi en tu objetivo';

  @override
  String insightAlmostThereBody(int calories) {
    return 'Te quedan $calories kcal hoy. Un tentempié equilibrado encaja perfectamente.';
  }

  @override
  String get insightOnTrackTitle => 'Vas bien hoy';

  @override
  String insightOnTrackBody(int calories, int grams) {
    return 'Te quedan $calories kcal y $grams g de proteína para alcanzar tus objetivos diarios.';
  }

  @override
  String get insightWeeklyRhythmTitle => 'Crea tu rutina semanal';

  @override
  String get insightWeeklyRhythmBody =>
      'Registra tus comidas durante la semana para que Celia detecte patrones y te entrene mejor.';

  @override
  String get insightWeeklyTrendTitle => 'Tendencia semanal';

  @override
  String insightWeeklyTrendBody(int days, int average, String direction) {
    return 'Registraste comidas $days de los últimos 7 días, con una media de $average kcal — $direction.';
  }

  @override
  String get insightTrendOnTarget => 'justo en tu objetivo diario';

  @override
  String insightTrendAbove(int delta) {
    return '$delta kcal por encima de tu objetivo de media';
  }

  @override
  String insightTrendBelow(int delta) {
    return '$delta kcal por debajo de tu objetivo de media';
  }

  @override
  String get insightsSectionTitle => 'Consejos de Celia';

  @override
  String get bodyScanTitle => 'Escaneo corporal';

  @override
  String get bodyScanContinue => 'Continuar';

  @override
  String get bodyScanDone => 'Listo';

  @override
  String get bodyScanConsentTitle => 'Antes de escanearte';

  @override
  String get bodyScanConsentBody =>
      'Un escaneo corporal estima tu composición corporal a partir de dos fotos. Esto es exactamente lo que ocurre con ellas.';

  @override
  String get bodyScanConsentPhotosTitle => 'Dos fotos, tomadas por ti';

  @override
  String get bodyScanConsentPhotosBody =>
      'Una de frente a la cámara y otra desde tu lado derecho. Usa ropa ajustada para que tu contorno se vea con claridad.';

  @override
  String get bodyScanConsentProcessingTitle => 'Analizadas por Bodygram';

  @override
  String get bodyScanConsentProcessingBody =>
      'Tus fotos se envían a nuestro proveedor de escaneo, Bodygram, para estimar tus medidas. No se utilizan para nada más.';

  @override
  String get bodyScanConsentStorageTitle => 'Tus fotos nunca se almacenan';

  @override
  String get bodyScanConsentStorageBody =>
      'Celia no las guarda. Solo se guardan en tu cuenta las medidas del escaneo, y al eliminar tu cuenta también se eliminan.';

  @override
  String get bodyScanConsentAgeTitle => 'Debes tener 18 años o más';

  @override
  String get bodyScanConsentAgeBody =>
      'El escaneo corporal no está disponible para menores de 18 años.';

  @override
  String get bodyScanConsentAgree =>
      'Entiendo y acepto que se analicen mis fotos';

  @override
  String get bodyScanStatsTitle => 'Confirma tus datos';

  @override
  String get bodyScanStatsBody =>
      'Estos datos se incorporan directamente a la estimación, por lo que un peso desactualizado sesgará tus resultados.';

  @override
  String get bodyScanStatsHeight => 'Altura';

  @override
  String get bodyScanStatsWeight => 'Peso';

  @override
  String get bodyScanStatsAge => 'Edad';

  @override
  String get bodyScanStatsSex => 'Sexo';

  @override
  String get bodyScanStatsSexNote =>
      'El modelo de escaneo se basa únicamente en dos grupos de referencia. Elige el que más se aproxime a tu cuerpo; esto afecta a la estimación, no a la forma en que Celia te trata.';

  @override
  String get bodyScanStatsFemale => 'Mujer';

  @override
  String get bodyScanStatsMale => 'Hombre';

  @override
  String get bodyScanStatsInvalid =>
      'Introduce una altura, un peso y una edad válidos. Debes tener 18 años o más para escanearte.';

  @override
  String get bodyScanCaptureFrontTitle => 'Ponte de frente a la cámara selfie';

  @override
  String get bodyScanCaptureRightTitle =>
      'Gira a tu izquierda, lado derecho hacia la cámara';

  @override
  String get bodyScanCaptureHowTo =>
      'Coloca el teléfono en el suelo o en una superficie baja, inclínalo un poco hacia atrás (contra una pared sirve), y aléjate 2–3 m hasta que todo tu cuerpo quepa en el contorno de la pantalla. Debes verte en vivo: así sabes que estás bien encuadrado.';

  @override
  String get bodyScanCaptureTips =>
      'Ropa ajustada, fondo liso, buena iluminación uniforme y brazos ligeramente separados del cuerpo.';

  @override
  String get bodyScanLevelOk => 'El teléfono está derecho — quédate quieto';

  @override
  String get bodyScanLevelTilt =>
      'Endereza el teléfono para que quede vertical';

  @override
  String get bodyScanSavingPhoto => 'Guardando foto…';

  @override
  String get bodyScanPoseFront => 'Frente';

  @override
  String get bodyScanPoseRight => 'Lado derecho';

  @override
  String get bodyScanStartTimer => 'Iniciar temporizador';

  @override
  String get bodyScanCancelTimer => 'Cancelar temporizador';

  @override
  String get bodyScanRetake => 'Repetir foto';

  @override
  String get bodyScanNextPose => 'Siguiente foto';

  @override
  String get bodyScanGetResults => 'Ver mis resultados';

  @override
  String get bodyScanProcessingTitle => 'Analizando tu escaneo';

  @override
  String get bodyScanProcessingBody =>
      'Estamos estimando tus medidas. Tardará hasta un minuto.';

  @override
  String get bodyScanResultTitle => 'Tu escaneo corporal';

  @override
  String get bodyScanResultSubtitle =>
      'Estimado a partir de tus fotos. Es mejor usarlo para seguir una tendencia a lo largo del tiempo.';

  @override
  String get bodyScanBodyFat => 'Grasa corporal';

  @override
  String get bodyScanLeanMass => 'Masa magra';

  @override
  String get bodyScanFatMass => 'Masa grasa';

  @override
  String get bodyScanWaist => 'Cintura';

  @override
  String get bodyScanHip => 'Caderas';

  @override
  String get bodyScanChest => 'Pecho';

  @override
  String get bodyScanWaistToHip => 'Relación cintura-cadera';

  @override
  String get bodyScanMoreMeasurements => 'Más medidas';

  @override
  String get bodyScanNeck => 'Cuello';

  @override
  String get bodyScanUnderBust => 'Bajo pecho';

  @override
  String get bodyScanBelly => 'Abdomen';

  @override
  String get bodyScanUpperArm => 'Brazo';

  @override
  String get bodyScanForearm => 'Antebrazo';

  @override
  String get bodyScanWrist => 'Muñeca';

  @override
  String get bodyScanThigh => 'Muslo';

  @override
  String get bodyScanMidThigh => 'Muslo medio';

  @override
  String get bodyScanKnee => 'Rodilla';

  @override
  String get bodyScanCalf => 'Pantorrilla';

  @override
  String bodyScanQuotaRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count escaneos en este periodo',
      one: 'Queda 1 escaneo en este periodo',
      zero: 'No quedan escaneos en este periodo',
    );
    return '$_temp0';
  }

  @override
  String get bodyScanEmptyTitle => 'Descubre cómo cambia tu cuerpo';

  @override
  String get bodyScanEmptyBody =>
      'Dos fotos te ofrecen una estimación de tu grasa corporal, masa magra y medidas clave, sobre un dibujo del cuerpo que puedes comparar con el tiempo.';

  @override
  String get bodyScanLatestTitle => 'Último escaneo';

  @override
  String get bodyScanHistoryTitle => 'Escaneos anteriores';

  @override
  String get bodyScanStartCta => 'Iniciar un escaneo corporal';

  @override
  String get bodyScanRescanCta => 'Escanear de nuevo';

  @override
  String get bodyScanRescanHint =>
      'La composición corporal cambia lentamente. Escanear aproximadamente una vez al mes ofrece la comparación más significativa.';

  @override
  String bodyScanDeltaSinceLast(String value) {
    return '$value% de cambio desde tu último escaneo';
  }

  @override
  String get bodyScanNoComposition => 'Sin estimación';

  @override
  String get bodyScanSourcesTitle => 'Cómo se calcula';

  @override
  String get bodyScanSourcesBody =>
      'Tus fotos se usan para estimar la forma de tu cuerpo, y la grasa corporal y la masa magra se estiman a partir de esa forma junto con tu altura, peso, edad y sexo. La masa magra incluye músculos, agua, huesos y órganos en conjunto, no solo proteínas.';

  @override
  String get bodyScanDisclaimer =>
      'Estas son estimaciones, no mediciones médicas. Los estudios de este método informan de un error medio de aproximadamente un 3,5 % de grasa corporal frente a un escaneo clínico DXA, y la concordancia es menor al seguir los cambios que en una medición individual. No sirve para diagnosticar. Habla con un profesional de la salud sobre las decisiones relacionadas con tu salud.';

  @override
  String get bodyScanErrorCameraPermission =>
      'Celia necesita acceso a la cámara para escanear tu cuerpo.';

  @override
  String get bodyScanErrorNoCamera =>
      'No hay ninguna cámara disponible en este dispositivo.';

  @override
  String get bodyScanErrorFraming =>
      'Todo tu cuerpo debe estar dentro del encuadre. Aleja el teléfono y asegúrate de que se vean la cabeza y los pies.';

  @override
  String get bodyScanErrorQuality =>
      'Las fotos estaban demasiado oscuras o borrosas. Busca una iluminación más brillante y uniforme, y quédate quieto mientras transcurre el temporizador.';

  @override
  String get bodyScanErrorPose =>
      'Tu postura no era del todo correcta. Ponte erguido frente a la cámara, con los brazos ligeramente separados del cuerpo, y luego gira completamente hacia la derecha para la segunda foto.';

  @override
  String get bodyScanErrorClothing =>
      'La ropa holgada oculta tu contorno. La ropa ajustada permite obtener un escaneo utilizable.';

  @override
  String get bodyScanErrorPhotoUnknown =>
      'No se pudieron usar esas fotos. Asegúrate de que todo tu cuerpo esté dentro del contorno, con buena luz, e inténtalo de nuevo.';

  @override
  String get bodyScanErrorCaptureFailed =>
      'No se pudo guardar esa foto. Inicia el temporizador e inténtalo de nuevo.';

  @override
  String get bodyScanErrorPhotosTooLarge =>
      'Esas fotos eran demasiado grandes para subirlas. Inténtalo de nuevo.';

  @override
  String get bodyScanErrorQuota =>
      'No te quedan escaneos corporales. Compra uno o introduce un código gratuito para continuar.';

  @override
  String get bodyScanPaywallTitle => 'Acceso al escaneo corporal';

  @override
  String get bodyScanPaywallHeadline => 'Compra un escaneo corporal';

  @override
  String get bodyScanPaywallBody =>
      'Cada escaneo es una compra en la tienda. La membresía Premium no incluye escaneos corporales: cualquiera puede comprarlos por separado.';

  @override
  String bodyScanPaywallRemaining(int count) {
    return 'Escaneos disponibles: $count';
  }

  @override
  String bodyScanPaywallBuy(String price) {
    return 'Comprar 1 escaneo · $price';
  }

  @override
  String get bodyScanPaywallPriceFallback => '€7.99';

  @override
  String get bodyScanPaywallStoreUnavailable =>
      'El producto de la tienda aún no está disponible en este dispositivo. Aún puedes canjear un código abajo.';

  @override
  String get bodyScanPaywallCodeTitle => '¿Tienes un código gratuito?';

  @override
  String get bodyScanPaywallCodeBody =>
      'Entrenadores y pruebas pueden desbloquear escaneos con un código. Introdúcelo aquí.';

  @override
  String get bodyScanPaywallCodeHint => 'CÓDIGO';

  @override
  String get bodyScanPaywallRedeem => 'Canjear código';

  @override
  String get bodyScanPaywallLoadFailed =>
      'No se pudo cargar el acceso al escaneo. Inténtalo de nuevo.';

  @override
  String get bodyScanPaywallPurchaseFailed =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String bodyScanPaywallPurchaseOk(int count) {
    return 'Escaneo desbloqueado. Ahora tienes $count disponible(s).';
  }

  @override
  String bodyScanPaywallRedeemOk(int granted, int remaining) {
    return 'Código aceptado. Se añadieron $granted escaneo(s). Ahora tienes $remaining disponible(s).';
  }

  @override
  String get bodyScanPaywallRedeemFailed => 'Ese código no se pudo canjear.';

  @override
  String get bodyScanPaywallOpen => 'Comprar o canjear un escaneo';

  @override
  String get bodyScanErrorAge =>
      'El escaneo corporal solo está disponible para usuarios de 18 años o más.';

  @override
  String get bodyScanErrorStats =>
      'Comprueba tu altura, peso, edad y sexo, y vuelve a intentarlo.';

  @override
  String get bodyScanErrorSignedIn => 'Inicia sesión de nuevo para escanear.';

  @override
  String get bodyScanErrorUnavailable =>
      'El escaneo corporal no está disponible en este momento.';

  @override
  String get bodyScanErrorNetwork =>
      'No se pudo conectar con Celia. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get bodyScanErrorServer =>
      'Algo salió mal con tu escaneo. Inténtalo de nuevo.';

  @override
  String get bodyScanErrorLoadHistory =>
      'No se pudieron cargar tus escaneos anteriores.';

  @override
  String get profileBodyScan => 'Escaneo corporal';

  @override
  String get homeBodyScan => 'Escaneo corporal';

  @override
  String get homeBodyScanSubtitle =>
      'Estima la grasa corporal a partir de dos fotos';

  @override
  String obStepOf(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get obBack => 'Atrás';

  @override
  String get obSkip => 'Omitir';

  @override
  String get obYes => 'Sí';

  @override
  String get obNo => 'No';

  @override
  String get obOptional => 'Opcional';

  @override
  String get obAddHint => 'Escribe y pulsa enter para añadir';

  @override
  String get obFinish => 'Empezar a usar Celia';

  @override
  String get obAnswerRequired => 'Responde esto para continuar';

  @override
  String get obConsentTitle => 'Antes de empezar';

  @override
  String get obConsentBody =>
      'Celia crea tus planes de nutrición, entrenamiento y coaching con lo que nos cuentes aquí. Podrás cambiar cualquier respuesta después en tu perfil.';

  @override
  String get obDisclaimerTitle => 'No es consejo médico';

  @override
  String get obDisclaimerBody =>
      'Celia es un coach de bienestar, no un médico. No diagnostica, ni trata, ni prescribe. Consulta a un profesional de la salud antes de cambiar tu alimentación o tu entrenamiento si estás embarazada, lesionada o con alguna condición médica.';

  @override
  String get obAcceptTerms =>
      'Acepto los Términos y Condiciones y la Política de Privacidad';

  @override
  String get obAcceptDisclaimer => 'Entiendo que Celia no da consejo médico';

  @override
  String get obConsentRequired => 'Acepta ambas para continuar';

  @override
  String get obPhysicalTitle => 'Tu cuerpo';

  @override
  String get obPhysicalBody =>
      'Lo usamos para estimar la energía que gastas en reposo.';

  @override
  String get obBmrTitle => 'Metabolismo basal estimado';

  @override
  String obBmrValue(int kcal) {
    return '$kcal kcal al día en reposo';
  }

  @override
  String get obBmrExplainer =>
      'Fórmula de Mifflin–St Jeor. Tu objetivo diario suma además tu actividad y tu meta.';

  @override
  String get obGoalTitle => 'Tu objetivo principal';

  @override
  String get obGoalBody =>
      'Esto decide si tu plan va en déficit, en mantenimiento o en superávit.';

  @override
  String get obGoalLoseWeight => 'Perder peso';

  @override
  String get obGoalGainWeight => 'Ganar peso';

  @override
  String get obGoalBuildMuscle => 'Ganar músculo';

  @override
  String get obNutritionTitle => 'Nutrición';

  @override
  String get obDietPattern => '¿Cómo comes?';

  @override
  String get obDietOmnivore => 'Sin restricciones';

  @override
  String get obDietVegetarian => 'Vegetariana';

  @override
  String get obDietVegan => 'Vegana';

  @override
  String get obDietPescatarian => 'Pescetariana';

  @override
  String get obIntolerances => 'Intolerancias';

  @override
  String get obIntoleranceGluten => 'Gluten / celiaquía';

  @override
  String get obIntoleranceLactose => 'Lactosa';

  @override
  String get obIntoleranceFructose => 'Fructosa';

  @override
  String get obAllergiesLabel => 'Alergias alimentarias';

  @override
  String get obEatingDisorderQuestion =>
      '¿Has recibido tratamiento por un trastorno alimentario?';

  @override
  String get obEatingDisorderWhy =>
      'Si es sí, Celia mantiene tus calorías en mantenimiento en lugar de proponer un déficit, y evita el lenguaje centrado en el peso.';

  @override
  String get obNutritionMode => '¿Quién planifica tus comidas?';

  @override
  String get obModeAutomatic => 'Celia lo planifica por mí';

  @override
  String get obModeManual => 'Lo planifico yo';

  @override
  String get obWaterTarget => 'Objetivo diario de agua (ml)';

  @override
  String get obTrainingTitle => 'Entrenamiento';

  @override
  String get obTrainingLocation => '¿Dónde vas a entrenar?';

  @override
  String get obLocationHome => 'En casa';

  @override
  String get obLocationGym => 'En el gimnasio';

  @override
  String get obLocationBoth => 'Ambos';

  @override
  String get obInjuriesLabel => 'Lesiones o zonas a evitar';

  @override
  String get obInjuryKnee => 'Rodilla';

  @override
  String get obInjuryLowerBack => 'Lumbares';

  @override
  String get obInjuryShoulder => 'Hombro';

  @override
  String get obInjuryNeck => 'Cuello';

  @override
  String get obInjuryAnkle => 'Tobillo';

  @override
  String get obInjuryWrist => 'Muñeca';

  @override
  String get obConditionsLabel => 'Condiciones médicas';

  @override
  String get obConditionHypertension => 'Hipertensión';

  @override
  String get obConditionDiabetes => 'Diabetes';

  @override
  String get obConditionAsthma => 'Asma';

  @override
  String get obConditionHeart => 'Problema cardíaco';

  @override
  String get obConditionPregnancy => 'Embarazo o posparto';

  @override
  String get obFitnessGoalLabel => '¿Qué buscas en el entrenamiento?';

  @override
  String get obFitnessLoseFat => 'Perder grasa';

  @override
  String get obFitnessStrength => 'Más fuerza';

  @override
  String get obFitnessTone => 'Tonificar';

  @override
  String get obFitnessHealth => 'Salud general';

  @override
  String get obFitnessTactical => 'Rendimiento';

  @override
  String get obFitnessCustom => 'Otra cosa';

  @override
  String get obOutcomesLabel => '¿En qué más debe trabajar Celia?';

  @override
  String get obOutcomeStress => 'Estrés';

  @override
  String get obOutcomeSleep => 'Sueño';

  @override
  String get obOutcomeEnergy => 'Energía';

  @override
  String get obOutcomeHabits => 'Hábitos';

  @override
  String get obOutcomeConfidence => 'Confianza';

  @override
  String get obIntensityLabel => '¿Con qué intensidad quieres ir?';

  @override
  String get obIntensityEasy => 'Suave';

  @override
  String get obIntensityModerate => 'Moderada';

  @override
  String get obIntensityIntense => 'Intensa';

  @override
  String get obExperienceLabel => '¿Cuánto has entrenado antes?';

  @override
  String get obExperienceBeginner => 'Empiezo ahora';

  @override
  String get obExperienceRegular => 'Entreno con regularidad';

  @override
  String get obPlanningMode => '¿Quién planifica tus entrenamientos?';

  @override
  String get obMinutesPerDay => 'Minutos por sesión';

  @override
  String obMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get obPreferredTime => 'Hora preferida del día';

  @override
  String get obPickTime => 'Elegir una hora';

  @override
  String get obCoachingTitle => 'Coaching de vida';

  @override
  String get obMoodQuestion => '¿Cómo te has sentido últimamente?';

  @override
  String get obMoodGreat => 'Genial';

  @override
  String get obMoodOkay => 'Normal';

  @override
  String get obMoodTired => 'Cansado/a';

  @override
  String get obMoodStressed => 'Estresado/a';

  @override
  String get obMoodLow => 'Bajo/a de ánimo';

  @override
  String get obCoachingFocusLabel => '¿Algo en lo que quieras trabajar?';

  @override
  String get obCoachingFocusHint => 'Con una frase basta';

  @override
  String get obNotificationsTitle => 'Notificaciones';

  @override
  String get obNotificationsBody =>
      'Elige de qué quieres recibir avisos. Puedes cambiarlo cuando quieras.';

  @override
  String get obNotifyMeals => 'Recordatorios de comidas';

  @override
  String get obNotifyWorkouts => 'Recordatorios de entrenamiento';

  @override
  String get obNotifyWater => 'Recordatorios de agua';

  @override
  String get obNotifyProgress => 'Progreso semanal';

  @override
  String get obNotifyCoach => 'Mensajes de Celia';

  @override
  String get obNotificationsPending =>
      'Guardamos tus preferencias ahora. Los recordatorios llegarán cuando se active el envío en una próxima actualización.';

  @override
  String get obWearablesTitle => 'Conectar un dispositivo';

  @override
  String get obWearablesBody =>
      'Opcional. Dinos qué usas y lo conectaremos en cuanto esté disponible.';

  @override
  String get obWearableNone => 'Ahora no';

  @override
  String obSummaryTitle(String name) {
    return 'Todo listo, $name';
  }

  @override
  String get obSummaryBody =>
      'Esto es lo que Celia usará para planificar por ti.';

  @override
  String get obSummaryGoal => 'Objetivo';

  @override
  String get obSummaryNutrition => 'Nutrición';

  @override
  String get obSummaryTraining => 'Entrenamiento';

  @override
  String get obSummaryCoaching => 'Coaching';

  @override
  String get obSummaryEditLater =>
      'Puedes cambiar todo esto después en tu perfil.';

  @override
  String get obFirstRecommendation => 'Tu primer paso de hoy';

  @override
  String obRecoCalories(int kcal, int protein) {
    return 'Apunta a unas $kcal kcal hoy, con $protein g de proteína.';
  }

  @override
  String obRecoTraining(int minutes) {
    return 'Haz una sesión de $minutes minutos: Celia elige los ejercicios.';
  }

  @override
  String obRecoWater(int ml) {
    return 'Bebe $ml ml de agua.';
  }

  @override
  String get obRecoCheckIn => 'Dedica cinco minutos a revisar cómo te sientes.';

  @override
  String get obEquipmentMode => '¿Entrenarás con material?';

  @override
  String get obEquipmentBodyweight => 'Solo peso corporal';

  @override
  String get obEquipmentWith => 'Con material';

  @override
  String get obEquipmentWhich => '¿Qué tienes?';

  @override
  String get obEquipmentRequired =>
      'Elige peso corporal o al menos un material';

  @override
  String get obEquipDumbbell => 'Mancuernas';

  @override
  String get obEquipBarbell => 'Barra';

  @override
  String get obEquipKettlebell => 'Pesa rusa';

  @override
  String get obEquipBand => 'Bandas elásticas';

  @override
  String get obEquipCable => 'Polea / cable';

  @override
  String get obEquipMachine => 'Máquinas del gym';

  @override
  String get obEquipPullUpBar => 'Barra de dominadas';

  @override
  String get obEquipJumpRope => 'Comba';

  @override
  String get obEquipMat => 'Esterilla';

  @override
  String get genEquipmentMode => 'Material';

  @override
  String get genEquipmentBodyweight => 'Solo peso corporal';

  @override
  String get genEquipmentWith => 'Con material';

  @override
  String get profileMemory => 'Lo que Celia recuerda';

  @override
  String get memoryTitle => 'Lo que Celia recuerda';

  @override
  String get memoryIntro =>
      'Celia te recuerda automáticamente en el chat y en el modo Avatar: quién eres, lo que haces y de lo que hablaron. Puedes borrar cualquier cosa aquí.';

  @override
  String get memoryFactsHeading => 'Datos recordados';

  @override
  String get memorySavedExplicit => 'Recordado';

  @override
  String memoryLearnedFact(String category) {
    return 'Recordado · $category';
  }

  @override
  String get memoryEpisodesHeading => 'Conversaciones recientes';

  @override
  String get memoryEmpty => 'Celia aún no ha guardado recuerdos.';

  @override
  String get memoryLoadError => 'No se pudo cargar lo que Celia recuerda.';

  @override
  String get memoryDeleteError => 'No se pudo borrar ese recuerdo.';

  @override
  String get memoryClearAll => 'Borrar toda la memoria';

  @override
  String get memoryClearConfirmTitle => '¿Borrar todo lo que Celia recuerda?';

  @override
  String get memoryClearConfirmBody =>
      'Esto elimina los datos y resúmenes. El historial de chat se queda. No se puede deshacer.';

  @override
  String get memoryClearConfirmButton => 'Borrar memoria';

  @override
  String get memoryCleared => 'Memoria borrada.';

  @override
  String get memoryFromChat => 'Del chat';

  @override
  String get memoryFromAvatar => 'Del modo Avatar';

  @override
  String get memoryDeleteFact => 'Borrar este dato';

  @override
  String get memoryDeleteEpisode => 'Borrar este resumen';
}
