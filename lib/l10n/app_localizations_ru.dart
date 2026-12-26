// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Celia — ваш фитнес-тренер';

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionSave => 'Сохранить';

  @override
  String get actionDelete => 'Удалить';

  @override
  String get actionEdit => 'Изменить';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get actionDone => 'Готово';

  @override
  String get actionClose => 'Закрыть';

  @override
  String get actionContinue => 'Продолжить';

  @override
  String get actionSeeAll => 'Посмотреть все';

  @override
  String get actionYesDoIt => 'Да, сделать';

  @override
  String get actionNotNow => 'Не сейчас';

  @override
  String get loadingPreparing => 'Celia готовится...';

  @override
  String get loadingGeneric => 'Загрузка...';

  @override
  String get errorGeneric => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get errorCanceled => 'Действие отменено.';

  @override
  String get errorTooManyRequests =>
      'Слишком много попыток. Подождите минуту и попробуйте ещё раз.';

  @override
  String get errorNetwork =>
      'Проверьте подключение к интернету и попробуйте ещё раз.';

  @override
  String get errorBadCredentials =>
      'Неверный адрес электронной почты или пароль.';

  @override
  String get errorEmailInUse =>
      'Этот адрес электронной почты уже используется. Попробуйте войти.';

  @override
  String get errorWeakPassword =>
      'Используйте более надёжный пароль и попробуйте ещё раз.';

  @override
  String get errorInvalidEmail =>
      'Введите действительный адрес электронной почты.';

  @override
  String get errorNoPermission => 'У вас нет разрешения на это действие.';

  @override
  String get errorNotSignedIn => 'Войдите в аккаунт и попробуйте ещё раз.';

  @override
  String get errorDeleteAccount =>
      'Не удалось удалить ваш аккаунт. Попробуйте ещё раз.';

  @override
  String get errorNoConversation => 'Начните новый чат, чтобы продолжить.';

  @override
  String get errorNoPlayableVideos =>
      'Для этой тренировки пока нет доступных видео для воспроизведения.';

  @override
  String get errorLoadRoutines =>
      'Не удалось загрузить тренировки. Попробуйте ещё раз.';

  @override
  String get errorLoadSavedRoutines =>
      'Не удалось загрузить сохранённые тренировки. Попробуйте ещё раз.';

  @override
  String get errorGenerateRoutine =>
      'Не удалось создать тренировку. Попробуйте ещё раз.';

  @override
  String get errorLoadChats => 'Не удалось загрузить сохранённые чаты.';

  @override
  String get errorCeliaUnavailable =>
      'Celia сейчас недоступна. Попробуйте ещё раз.';

  @override
  String get errorOpenConversation => 'Не удалось открыть этот разговор.';

  @override
  String get errorDeleteConversation =>
      'Не удалось удалить этот разговор. Попробуйте ещё раз.';

  @override
  String get errorSignIn => 'Не удалось войти. Попробуйте ещё раз.';

  @override
  String get errorCreateAccount =>
      'Не удалось создать аккаунт. Попробуйте ещё раз.';

  @override
  String get errorSendResetEmail =>
      'Не удалось отправить письмо для сброса пароля. Попробуйте ещё раз.';

  @override
  String get errorSendVerificationEmail =>
      'Не удалось отправить письмо с подтверждением. Попробуйте ещё раз.';

  @override
  String get errorGoogleSignIn =>
      'Не удалось войти через Google. Попробуйте ещё раз.';

  @override
  String get errorAppleSignIn =>
      'Не удалось войти через Apple. Попробуйте ещё раз.';

  @override
  String get errorRefreshNutrition => 'Не удалось обновить данные о питании.';

  @override
  String get errorLoadNutritionProfile =>
      'Не удалось загрузить ваш профиль питания.';

  @override
  String get startupErrorTitle => 'Не удалось запустить приложение';

  @override
  String get startupErrorBody =>
      'Закройте и снова откройте приложение. Если проблема не исчезнет, обратитесь в службу поддержки.';

  @override
  String get authTagline => 'Ваш фитнес-помощник';

  @override
  String get authSignUp => 'Зарегистрироваться';

  @override
  String get authLogIn => 'Войти';

  @override
  String authVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get authForgotPassword => 'Забыли пароль?';

  @override
  String get authOr => 'ИЛИ';

  @override
  String get authContinueWithGoogle => 'Продолжить через Google';

  @override
  String get authContinueWithApple => 'Продолжить через Apple';

  @override
  String get authAuthenticating => 'Выполняется вход...';

  @override
  String get authEnterYourName => 'Введите своё имя.';

  @override
  String get authNeedAccount => 'Нет аккаунта? Зарегистрироваться';

  @override
  String get authHaveAccount => 'Уже есть аккаунт? Войти';

  @override
  String get authFieldName => 'Ваше имя';

  @override
  String get authFieldEmail => 'Электронная почта';

  @override
  String get authFieldPassword => 'Пароль';

  @override
  String get verifyEmailTitle => 'Подтвердите адрес электронной почты';

  @override
  String get verifyEmailHeading => 'Проверьте входящие сообщения';

  @override
  String get verifyEmailBody =>
      'Ссылка для подтверждения отправлена на вашу электронную почту.';

  @override
  String get verifyEmailSent => 'Письмо с подтверждением отправлено!';

  @override
  String get verifyEmailContinue => 'Я подтвердил(а), продолжить';

  @override
  String get verifyEmailSignOut => 'Выйти';

  @override
  String get verifyEmailSending => 'Отправка...';

  @override
  String get verifyEmailResend => 'Отправить письмо с подтверждением повторно';

  @override
  String verifyEmailResendIn(int seconds) {
    return 'Повторная отправка через $seconds с';
  }

  @override
  String verifyEmailAddress(String email) {
    return 'Электронная почта: $email';
  }

  @override
  String get forgotPasswordTitle => 'Забыли пароль';

  @override
  String get forgotPasswordBody =>
      'Введите электронную почту, чтобы получить ссылку для сброса пароля.';

  @override
  String get forgotPasswordEmptyEmail => 'Введите электронную почту';

  @override
  String get forgotPasswordSent => 'Письмо для сброса пароля отправлено.';

  @override
  String get forgotPasswordSend => 'Отправить ссылку для сброса';

  @override
  String get forgotPasswordSending => 'Отправка...';

  @override
  String get nameSetupTitle => 'Как Celia должна к вам обращаться?';

  @override
  String get nameSetupBody =>
      'Мы используем ваше имя в приложении, чтобы тренировки были более персональными.';

  @override
  String get nameSetupSaveFailed =>
      'Не удалось сохранить имя. Попробуйте ещё раз.';

  @override
  String get homeGoodMorning => 'Доброе утро,';

  @override
  String get homeCeliaActive => 'CELIA АКТИВНА';

  @override
  String get homeGenerateRoutine =>
      'Создайте свою\nперсональную\nпрограмму с ИИ';

  @override
  String get homeCreateRoutine => 'Создать программу';

  @override
  String get homeQuickActions => 'Быстрые действия';

  @override
  String get homeUpNext => 'Далее';

  @override
  String get homeNoUpcoming =>
      'Предстоящих программ пока нет.\nСоздайте программу или откройте библиотеку.';

  @override
  String get homeChatWithCelia => 'Чат с Celia';

  @override
  String get homeChatSubtitle => 'Спросите о технике или питании';

  @override
  String get homeScanMeal => 'Сканировать блюдо';

  @override
  String get homeScanMealSubtitle => 'Определить продукты и калории';

  @override
  String get homeNutrition => 'Питание';

  @override
  String get homeNutritionSubtitle =>
      'Просмотр калорий, макронутриентов и блюд';

  @override
  String get homeBrowseLibrary => 'Открыть\nбиблиотеку';

  @override
  String get homeTrackProgress => 'Отслеживать\nпрогресс';

  @override
  String get chatTitle => 'Тренер Celia';

  @override
  String get chatEmptyPrompt =>
      'Как я могу помочь вам\nсегодня прийти в форму?';

  @override
  String get chatYourChats => 'Ваши чаты';

  @override
  String get chatNoSavedChats => 'Сохранённых чатов пока нет.';

  @override
  String get chatHistory => 'История чатов';

  @override
  String get chatNew => 'Новый чат';

  @override
  String get chatOpening => 'Открытие чата...';

  @override
  String get chatScanAMeal => 'Сканировать блюдо';

  @override
  String get chatInputHint => 'Спросите Celia о своих тренировках...';

  @override
  String get chatMicTooltip => 'Удерживайте, чтобы говорить';

  @override
  String get chatListening => 'Слушаю…';

  @override
  String get chatMicDenied => 'Для разговора с Celia нужен доступ к микрофону.';

  @override
  String get chatSpeechUnavailable =>
      'Распознавание речи недоступно на этом устройстве.';

  @override
  String get chatVoiceEmpty =>
      'Couldn\'t catch that. Hold the mic a bit longer and speak clearly.';

  @override
  String get chatVoiceFailed =>
      'Voice failed. Check your connection and try again.';

  @override
  String get avatarModeReady => 'Готова';

  @override
  String get avatarModeGreeting =>
      'Привет! Я Селия. Готовы потренироваться, записать приём пищи или спланировать день?';

  @override
  String avatarModeGreetingNamed(String name) {
    return 'Привет, $name! Я Селия. Готовы потренироваться, записать приём пищи или спланировать день?';
  }

  @override
  String get avatarModeThinking => 'Думает…';

  @override
  String get avatarModeSpeaking => 'Говорит…';

  @override
  String get avatarModeHoldToTalk => 'Удерживайте, чтобы говорить';

  @override
  String get avatarModeExit => 'Обычный режим';

  @override
  String get avatarModeConfirmTitle => 'Подтвердить с Celia?';

  @override
  String get avatarModeConfirmBody =>
      'Celia хочет что-то сохранить. Разрешить?';

  @override
  String get avatarModeConfirmYes => 'Разрешить';

  @override
  String get chatCouldNotOpenRoutine => 'Не удалось открыть эту программу';

  @override
  String get chatThisRoutine => 'эту программу';

  @override
  String get chatThisMeal => 'это блюдо';

  @override
  String get chatYourRoutine => 'Ваша программа';

  @override
  String chatMoreExercises(int count) {
    return '+ $count ещё';
  }

  @override
  String get chatEmptySubtitle =>
      'Спросите о тренировках, питании или прогрессе.';

  @override
  String chatLoggedToday(int calories) {
    return 'Сегодня вы записали $calories kcal.';
  }

  @override
  String get chatSuggestionHiit =>
      'Составь для меня 20-минутную HIIT-тренировку';

  @override
  String get chatSuggestionDinner => 'Что мне съесть сегодня вечером?';

  @override
  String get chatSuggestionProgress => 'Каковы мои результаты на этой неделе?';

  @override
  String get chatSuggestionIngredients => 'У меня есть курица, рис и шпинат';

  @override
  String get chatJustNow => 'Только что';

  @override
  String chatMinutesAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String chatHoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String chatDaysAgo(int days) {
    return '$days д назад';
  }

  @override
  String get chatRoutineAlreadySaved =>
      'Уже в вашей библиотеке — нажмите, чтобы открыть';

  @override
  String get chatRoutineTapToOpen => 'Нажмите, чтобы открыть';

  @override
  String get chatToolCancelled => 'Отменено';

  @override
  String chatToolFailed(String label) {
    return '$label — не удалось выполнить';
  }

  @override
  String get chatToolRoutineSaveFailed => 'Не удалось сохранить программу';

  @override
  String get chatToolRoutineSaved => 'Сохранено в вашей библиотеке';

  @override
  String get chatToolMealLogged => 'Добавлено в сегодняшний журнал';

  @override
  String get chatToolRoutineAdded => 'Добавлено в вашу библиотеку';

  @override
  String get activityCheckingProgress => 'Проверяем ваш прогресс';

  @override
  String get activityCheckingNutrition => 'Проверяем, что вы сегодня съели';

  @override
  String get activityReviewingMeals =>
      'Просматриваем ваши недавние приёмы пищи';

  @override
  String get activityLookingAtRoutines => 'Просматриваем ваши программы';

  @override
  String get activityReadingRoutine => 'Изучаем эту программу';

  @override
  String get activitySearchingLibrary => 'Ищем в библиотеке упражнений';

  @override
  String get activityBuildingRoutine => 'Составляем вашу программу';

  @override
  String get activityLoggingMeal => 'Добавляем приём пищи в журнал';

  @override
  String get activitySavingToLibrary => 'Сохраняем в библиотеку';

  @override
  String get activityWorking => 'Работаем над этим';

  @override
  String get specialistPatriciaHelping => 'Patricia is helping with nutrition';

  @override
  String get specialistCarlosHelping => 'Carlos is helping with training';

  @override
  String approvalSaveRoutineWithCount(String name, int count) {
    return 'Сохранить «$name» с $count упражнениями в библиотеку?';
  }

  @override
  String approvalSaveRoutine(String name) {
    return 'Сохранить «$name» в библиотеку?';
  }

  @override
  String approvalLogMealWithCalories(String name, int calories) {
    return 'Добавить «$name» — $calories kcal?';
  }

  @override
  String approvalLogMeal(String name) {
    return 'Добавить «$name»?';
  }

  @override
  String get approvalAddRoutine => 'Добавить эту программу в библиотеку?';

  @override
  String get approvalGeneric => 'Разрешить Celia это сделать?';

  @override
  String get libraryTitle => 'Библиотека программ';

  @override
  String librarySteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шагов',
      one: '$count шаг',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmpty => 'Программ пока нет';

  @override
  String get libraryEmptyBody =>
      'Создавайте и публикуйте программы в панели администратора.';

  @override
  String get libraryLoadFailed => 'Не удалось загрузить программы';

  @override
  String get routineStartWorkout => 'Начать тренировку';

  @override
  String get routineNoSteps => 'Нет доступных шагов';

  @override
  String get routineNoVideoForStep => 'Для этого шага нет видео';

  @override
  String get routineVideoProcessing =>
      'Видео ещё обрабатывается. Повторите попытку позже.';

  @override
  String get routineMissingPlaybackUrl =>
      'Для этого видео отсутствует URL воспроизведения';

  @override
  String get routinePreviewBanner =>
      'ПРЕДПРОСМОТР — полное видео скоро будет доступно';

  @override
  String get routinePreview => 'ПРЕДПРОСМОТР';

  @override
  String get routineDetails => 'Подробнее';

  @override
  String get routineNotFound => 'Программа не найдена';

  @override
  String routineCompletedTimes(int count) {
    return 'Выполнено: $count раз';
  }

  @override
  String get playerVideoUnavailable => 'Это видео сейчас недоступно.';

  @override
  String get playerSteps => 'Шаги';

  @override
  String playerStepCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get playerNoPlayableVideos =>
      'Нет доступных для воспроизведения видео';

  @override
  String get playerWorkoutComplete => 'Тренировка завершена!';

  @override
  String get playerSavingStreak => 'Сохраняем в вашу серию…';

  @override
  String get playerSavedStreak => 'Сохранено в вашу серию';

  @override
  String get playerRetrySave => 'Повторить сохранение';

  @override
  String get playerReplay => 'Воспроизвести снова';

  @override
  String get playerNotReady => 'Плеер не готов';

  @override
  String get playerPreviewUnavailable => 'Предпросмотр сейчас недоступен.';

  @override
  String playerClipCounter(int current, int total, String duration) {
    return 'Клип $current из $total · $duration';
  }

  @override
  String get playerErrorLoadingVideo => 'Ошибка загрузки видео';

  @override
  String get playerLoadingVideo => 'Загрузка видео...';

  @override
  String get playerFailedToLoadVideo => 'Не удалось загрузить видео';

  @override
  String get playerNotInitialized => 'Видеоплеер не инициализирован';

  @override
  String guidedExerciseCounter(int current, int total) {
    return 'Упражнение $current/$total';
  }

  @override
  String get guidedGetReady => 'ПРИГОТОВЬТЕСЬ';

  @override
  String guidedSetOf(int current, int total) {
    return 'Подход $current из $total';
  }

  @override
  String get guidedRest => 'ОТДЫХ';

  @override
  String get guidedSkipRest => 'Пропустить отдых';

  @override
  String get guidedPaused => 'Пауза';

  @override
  String get guidedResume => 'Продолжить';

  @override
  String get guidedWorkoutComplete => 'Тренировка завершена';

  @override
  String get guidedEndTitle => 'Завершить тренировку?';

  @override
  String get guidedEndBody =>
      'Ваш прогресс за эту тренировку не будет сохранён.';

  @override
  String get guidedKeepGoing => 'Продолжить';

  @override
  String get guidedEnd => 'Завершить';

  @override
  String guidedReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повторов',
      one: '$count повтор',
    );
    return '$_temp0';
  }

  @override
  String get generateSheetTitle => 'Создать план с помощью ИИ';

  @override
  String get generateSheetPrompt => 'Какую тренировку вы хотите?';

  @override
  String get generateSheetHint =>
      'например, «Короткая утренняя растяжка, чтобы проснуться» или «Силовая тренировка для всего тела для начинающих»';

  @override
  String get generateSheetDuration => 'Продолжительность';

  @override
  String generateSheetMinutes(int count) {
    return '$count мин';
  }

  @override
  String get generateSheetDifficulty => 'Сложность';

  @override
  String get generateSheetEquipment => 'Доступное оборудование';

  @override
  String get generateSheetGenerating => 'Создание…';

  @override
  String get generateSheetSubmit => 'Создать план';

  @override
  String get generateSheetDescribeFirst => 'Опишите желаемую тренировку';

  @override
  String generateSheetAlreadyExists(String title) {
    return 'У вас уже есть такая: $title';
  }

  @override
  String generateSheetCreated(String title) {
    return 'Создано: $title';
  }

  @override
  String get generateSheetFailed => 'Не удалось создать план';

  @override
  String get guidedNoExercises => 'В этом плане пока нет упражнений.';

  @override
  String get guidedStartFailed =>
      'Не удалось начать тренировку. Попробуйте ещё раз.';

  @override
  String get guidedSaveFailed =>
      'Не удалось сохранить тренировку. Нажмите «Повторить», чтобы обновить серию.';

  @override
  String guidedOfReps(int count) {
    return 'из $count повторов';
  }

  @override
  String get guidedHold => 'удержание';

  @override
  String get guidedNextSet => 'Следующий подход';

  @override
  String get guidedUpNext => 'Далее';

  @override
  String guidedSetsHold(int sets, int seconds) {
    return '$sets × $seconds с удержания';
  }

  @override
  String coachGetReady(String exercise) {
    return 'Приготовьтесь. $exercise';
  }

  @override
  String coachStartReps(int count) {
    return 'Начали. $count повторов.';
  }

  @override
  String coachStartHold(int seconds) {
    return 'Удерживайте $seconds секунд.';
  }

  @override
  String coachRest(String exercise) {
    return 'Отдых. Далее: $exercise';
  }

  @override
  String get coachRestShort => 'Отдых.';

  @override
  String get coachComplete => 'Отличная работа. Тренировка завершена.';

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
      'В этом плане нет доступных для воспроизведения видео.';

  @override
  String get playerLoadRoutineFailed =>
      'Не удалось загрузить план. Попробуйте ещё раз.';

  @override
  String playerStepLoadFailedSkipping(String title) {
    return 'Не удалось загрузить «$title». Пропускаем…';
  }

  @override
  String playerStepLoadFailed(String title) {
    return 'Не удалось загрузить «$title».';
  }

  @override
  String get playerSaveCompletionFailed =>
      'Не удалось сохранить завершение тренировки. Нажмите «Повторить», чтобы обновить серию.';

  @override
  String playerStepPreviewSubtitle(String duration) {
    return '$duration • Предпросмотр';
  }

  @override
  String get playerNoVideosReady =>
      'В этом плане пока нет готовых к воспроизведению видео.';

  @override
  String get playerPlaybackFailed =>
      'Не удалось воспроизвести видео. Попробуйте ещё раз.';

  @override
  String get libraryTabCurated => 'Подборки';

  @override
  String get libraryTabAiGenerated => 'Создано ИИ';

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
  String get profileSavedRoutines => 'Сохранённые планы';

  @override
  String get savedRoutinesNoFavorites => 'Избранных планов пока нет.';

  @override
  String get savedRoutinesEmpty => 'Сохранённых планов пока нет.';

  @override
  String get actionFavorite => 'В избранное';

  @override
  String get actionUnfavorite => 'Убрать из избранного';

  @override
  String routineDurationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String routineDurationHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String routineDurationHours(int hours) {
    return '$hours ч';
  }

  @override
  String get difficultyEasy => 'Лёгкая';

  @override
  String get difficultyMedium => 'Средняя';

  @override
  String get difficultyHard => 'Сложная';

  @override
  String get categoryStrength => 'Сила';

  @override
  String get categoryCardio => 'Кардио';

  @override
  String get categoryFlexibility => 'Гибкость';

  @override
  String get categoryMindfulness => 'Осознанность';

  @override
  String get categoryDance => 'Танцы';

  @override
  String get categoryHiit => 'HIIT';

  @override
  String get categoryYoga => 'Йога';

  @override
  String get categoryCustom => 'Пользовательская';

  @override
  String get navHome => 'Главная';

  @override
  String get navLibrary => 'Библиотека';

  @override
  String get navChat => 'Чат';

  @override
  String get navProfile => 'Профиль';

  @override
  String get equipmentNone => 'Нет';

  @override
  String get equipmentDumbbells => 'Гантели';

  @override
  String get equipmentResistanceBands => 'Эспандеры';

  @override
  String get equipmentYogaMat => 'Коврик для йоги';

  @override
  String get equipmentKettlebell => 'Гиря';

  @override
  String get equipmentPullUpBar => 'Турник';

  @override
  String get equipmentJumpRope => 'Скакалка';

  @override
  String get nutritionTitle => 'Питание';

  @override
  String get nutritionSubtitle =>
      'Калории, макронутриенты и история приёмов пищи';

  @override
  String get nutritionSetGoalsTitle => 'Установите ежедневные цели питания';

  @override
  String get nutritionSetGoalsBody =>
      'Укажите вес, рост, возраст и пол, чтобы Celia могла рассчитать, сколько калорий и питательных веществ вам нужно потреблять каждый день.';

  @override
  String get nutritionSetUpGoals => 'Настроить цели';

  @override
  String get nutritionDailyTarget => 'Дневная норма';

  @override
  String get nutritionDailyGoals => 'Дневные цели';

  @override
  String nutritionKcal(int calories) {
    return '$calories kcal';
  }

  @override
  String nutritionMacroSummary(int protein, int carbs, int fat) {
    return 'Б $protein г · У $carbs г · Ж $fat г';
  }

  @override
  String get nutritionToday => 'Сегодня';

  @override
  String get nutritionMealHistory => 'История приёмов пищи';

  @override
  String get nutritionCeliaInsights => 'Аналитика Celia';

  @override
  String get nutritionWeeklyTrend => 'Недельная динамика';

  @override
  String nutritionTodayMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приёма пищи',
      one: '$count приём пищи',
    );
    return 'kcal • $_temp0';
  }

  @override
  String nutritionTodayOfTargetMeals(int target, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приёма пищи',
      one: '$count приём пищи',
    );
    return 'из $target kcal • $_temp0';
  }

  @override
  String get nutritionWeekdayInitials => 'П,В,С,Ч,П,С,В';

  @override
  String get nutritionFieldFoodName => 'Название продукта';

  @override
  String get nutritionFieldGrams => 'Граммы';

  @override
  String get nutritionFieldCalories => 'Калории';

  @override
  String get scannerStatusAnalyzing => 'АНАЛИЗ...';

  @override
  String get scannerStatusIdle => 'СКАНЕР CELIA';

  @override
  String get scannerFieldFoodName => 'Название продукта';

  @override
  String get scannerFieldGrams => 'Граммы';

  @override
  String get scannerFieldCalories => 'Калории';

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
    return 'Сегодня осталось $calories kcal и $grams г белка';
  }

  @override
  String scannerOverTargetAfterLogging(int calories) {
    return 'Превышение дневной нормы на $calories kcal';
  }

  @override
  String get scannerButtonAnalyzing => 'Анализ';

  @override
  String get scannerButtonQuotaNeeded => 'Нужна квота';

  @override
  String get scannerButtonScanNow => 'Сканировать';

  @override
  String get scannerButtonLogging => 'Запись';

  @override
  String get scannerButtonLogMeal => 'Записать приём пищи';

  @override
  String get scannerNoClearFood =>
      'Продукт пока не распознан. Попробуйте улучшить освещение или поднесите камеру ближе.';

  @override
  String get scannerReviewLowConfidence =>
      'Низкая уверенность — проверьте продукты и порции перед записью.';

  @override
  String get scannerErrorCameraPermission =>
      'Для сканирования приёмов пищи нужен доступ к камере.';

  @override
  String get scannerErrorBackendMissing =>
      'Серверная часть сканера калорий ещё не настроена.';

  @override
  String get scannerErrorApiKeyInvalid =>
      'Ключ OpenAI API для сканирования калорий недействителен. Замените его в окружении серверной части, разверните приложение заново и повторите попытку.';

  @override
  String get scannerErrorApiKeyMissing =>
      'Для сканирования калорий требуется ключ OpenAI API. Добавьте его в Vercel, разверните приложение заново и повторите попытку.';

  @override
  String get scannerErrorQuotaExhausted =>
      'Кредиты OpenAI для сканирования калорий исчерпаны. Пополните кредиты API или увеличьте лимит оплаты, затем повторите попытку.';

  @override
  String get scannerErrorTimeout =>
      'Celia потребовалось больше времени для анализа этого блюда. Держите камеру неподвижно и отсканируйте его снова.';

  @override
  String get scannerErrorNotSignedIn =>
      'Перед сканированием приёмов пищи войдите в аккаунт.';

  @override
  String get scannerErrorMealTableMissing =>
      'Таблица для записи приёмов пищи ещё не готова. Результат сканирования всё ещё доступен.';

  @override
  String get scannerErrorGeneric =>
      'Celia пока не смогла проанализировать это блюдо. Держите камеру неподвижно, расположите еду по центру и отсканируйте снова.';

  @override
  String nutritionGrams(String grams) {
    return '$grams г';
  }

  @override
  String nutritionMealSubtitle(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта',
      one: '$count продукт',
    );
    return '$time · $_temp0';
  }

  @override
  String get nutritionMealDetails => 'Детали приёма пищи';

  @override
  String get nutritionFoodItems => 'Продукты';

  @override
  String nutritionItemSubtitle(int grams, int calories) {
    return '${grams}g · $calories kcal';
  }

  @override
  String get nutritionNeedsOneItem =>
      'Приём пищи должен содержать хотя бы один продукт.';

  @override
  String get nutritionMealUpdated => 'Приём пищи обновлён';

  @override
  String nutritionUpdateFailed(String error) {
    return 'Не удалось обновить приём пищи: $error';
  }

  @override
  String get nutritionDeleteMealTitle => 'Удалить приём пищи?';

  @override
  String get nutritionDeleteMealBody =>
      'Приём пищи будет удалён из истории питания.';

  @override
  String get nutritionDeleteMeal => 'Удалить приём пищи';

  @override
  String nutritionDeleteFailed(String error) {
    return 'Не удалось удалить приём пищи: $error';
  }

  @override
  String get nutritionEditFood => 'Редактировать продукт';

  @override
  String get nutritionSaveFood => 'Сохранить продукт';

  @override
  String get nutritionLoadFailed => 'Не удалось загрузить приёмы пищи';

  @override
  String get nutritionLoadFailedBody =>
      'Потяните вниз, чтобы обновить, или проверьте подключение к серверу.';

  @override
  String get nutritionNoMeals => 'Приёмы пищи ещё не добавлены';

  @override
  String get nutritionNoMealsBody =>
      'Отсканируйте свой первый приём пищи, и Celia начнёт вести историю питания.';

  @override
  String get progressToday => 'Сегодня';

  @override
  String get progressSetGoals =>
      'Установите цели питания, чтобы отслеживать калории и макронутриенты.';

  @override
  String progressOfTarget(int target) {
    return 'из $target kcal';
  }

  @override
  String progressMacroAmount(int consumed, int target) {
    return '$consumed / ${target}g';
  }

  @override
  String progressKcalOver(int calories) {
    return 'Превышение на $calories kcal';
  }

  @override
  String progressKcalLeft(int calories) {
    return 'Осталось $calories kcal';
  }

  @override
  String get progressProtein => 'Белки';

  @override
  String get progressCarbs => 'Углеводы';

  @override
  String get progressFat => 'Жиры';

  @override
  String get scannerEditItem => 'Редактировать продукт';

  @override
  String get scannerSaveChanges => 'Сохранить изменения';

  @override
  String scannerItemCalories(String name, int calories) {
    return '$name · $calories kcal';
  }

  @override
  String scannerConfidence(int percent, String provider) {
    return 'Уверенность $percent% · $provider';
  }

  @override
  String scannerMoreItems(int count) {
    return '+ $count дополнительных продуктов включено в этот приём пищи';
  }

  @override
  String get scannerIfYouLog => 'Если добавить этот приём пищи';

  @override
  String scannerAfterLogging(int after, int target) {
    return 'Сегодня: $after / $target kcal';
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
  String get scannerNoMealDetected => 'Приём пищи не обнаружен';

  @override
  String onboardingWelcome(String name) {
    return 'Добро пожаловать, $name';
  }

  @override
  String get onboardingGender => 'Пол';

  @override
  String get onboardingCalculateGoals => 'Рассчитать мои цели';

  @override
  String get onboardingScanFirstMeal => 'Отсканировать первый приём пищи';

  @override
  String get onboardingExploreRoutines => 'Посмотреть тренировки';

  @override
  String get onboardingGoHome => 'На главную';

  @override
  String get onboardingDailyTargets => 'Ваши ежедневные цели';

  @override
  String onboardingProtein(int grams) {
    return 'Белки ${grams}g ·';
  }

  @override
  String onboardingMacroTargets(int protein, int carbs, int fat) {
    return 'Белки ${protein}g • Углеводы ${carbs}g • Жиры ${fat}g';
  }

  @override
  String get onboardingTargetsReady =>
      'Ваши ежедневные цели по питанию готовы. Выберите, с чего хотите начать.';

  @override
  String get onboardingWeightKg => 'Вес (кг)';

  @override
  String get onboardingHeightCm => 'Рост (см)';

  @override
  String get onboardingAge => 'Возраст';

  @override
  String get onboardingInvalidWeight => 'Введите корректный вес в кг.';

  @override
  String get onboardingInvalidHeight => 'Введите корректный рост в см.';

  @override
  String get onboardingInvalidAge =>
      'Введите корректный возраст от 13 до 100 лет.';

  @override
  String get onboardingSaveFailed => 'Не удалось сохранить профиль питания.';

  @override
  String get genderMale => 'Мужской';

  @override
  String get genderFemale => 'Женский';

  @override
  String get genderOther => 'Другой';

  @override
  String get nutritionSetupTitle => 'Ежедневные цели питания';

  @override
  String get nutritionSetupBody =>
      'Расскажите Celia о своём теле, чтобы она могла рассчитать вашу ежедневную норму калорий и макронутриентов.';

  @override
  String get nutritionSetupGender => 'Пол';

  @override
  String get nutritionSetupFootnote =>
      'Celia использует ваш вес, рост, возраст и пол, чтобы оценить ежедневные цели по калориям и макронутриентам при умеренном уровне активности.';

  @override
  String get nutritionSourcesTitle => 'Как рассчитываются эти цели';

  @override
  String get nutritionSourcesBody =>
      'Суточные калории основаны на уравнении Mifflin–St Jeor для энергии покоя с умеренным коэффициентом физической активности (около 1,55). Белок оценивается примерно в 1,8 г на кг массы тела для активных взрослых. Жиры — около 25% калорий, остальное заполняют углеводы — в пределах распространённых диетических рекомендаций.';

  @override
  String get nutritionSourcesDisclaimer =>
      'Эти цифры — лишь общие оценки для велнеса. Они не являются диагнозом, назначением или заменой совета квалифицированного врача или диетолога.';

  @override
  String get nutritionSetupSave => 'Сохранить цели';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get profileCeliaAi => 'Celia AI';

  @override
  String get profileEliteMember => 'Участник';

  @override
  String get profileAccount => 'Аккаунт';

  @override
  String profileSignedInAs(String email) {
    return 'Выполнен вход как:\n$email';
  }

  @override
  String get profileUnknownEmail => 'Неизвестно';

  @override
  String get profileDarkMode => 'Тёмная тема';

  @override
  String get profileAvatarMode => 'Режим аватара';

  @override
  String get profileAvatarModeSubtitle => 'Говорите с Celia на весь экран';

  @override
  String get profileLanguage => 'Язык';

  @override
  String get profileLogOutTitle => 'Выйти?';

  @override
  String get profileLogOutBody => 'Вы уверены, что хотите выйти?';

  @override
  String get profileLogOut => 'Выйти';

  @override
  String get profileLogOutButton => 'Выйти';

  @override
  String get profileDeleteAccount => 'Удалить аккаунт';

  @override
  String get profileDeleteAccountConfirmTitle => 'Удалить ваш аккаунт?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'Это навсегда удалит ваш аккаунт и все данные, включая сохранённые программы, дневники питания и историю чата. Отменить это нельзя.';

  @override
  String get profileDeleteAccountPasswordPrompt =>
      'Введите пароль для подтверждения.';

  @override
  String get profileDeleteAccountPasswordLabel => 'Пароль';

  @override
  String get profileDeleteAccountButton => 'Удалить мой аккаунт';

  @override
  String get profileFavoriteRoutines => 'Избранные тренировки';

  @override
  String get profileSubscription => 'Подписка';

  @override
  String get profileNutrition => 'Питание';

  @override
  String get profileHelpSupport => 'Помощь и поддержка';

  @override
  String get profileFriend => 'Друг';

  @override
  String get profileStatSaved => 'Сохранено';

  @override
  String get profileStatStreak => 'Серия';

  @override
  String get profileStatWorkouts => 'Тренировки';

  @override
  String get streakDayOneStarted =>
      'День 1 начался — возвращайтесь завтра, чтобы продолжить серию.';

  @override
  String get streakRebuild =>
      'Вчера вы были активны — сегодня запишите приём пищи или завершите тренировку, чтобы восстановить серию.';

  @override
  String get streakStart =>
      'Запишите приём пищи или завершите тренировку, чтобы начать серию активности.';

  @override
  String streakLongRun(int days) {
    return 'Серия из $days дней! Продолжайте в том же духе — Celia отслеживает вашу регулярность.';
  }

  @override
  String streakBothLogged(int days) {
    return 'Серия из $days дней — сегодня отмечены и тренировка, и питание.';
  }

  @override
  String streakNeedWorkout(int days) {
    return 'Серия из $days дней. Короткая тренировка поможет завершить сегодняшний день.';
  }

  @override
  String streakNeedMeal(int days) {
    return 'Серия из $days дней. Запишите приём пищи, чтобы отслеживать питание.';
  }

  @override
  String streakStayActive(int days) {
    return 'Серия из $days дней — оставайтесь активными сегодня.';
  }

  @override
  String get editProfileTitle => 'Редактировать профиль';

  @override
  String get editProfileName => 'Имя';

  @override
  String get editProfileFootnote =>
      'Изменения сохраняются в вашем аккаунте и отображаются на главном экране и в профиле.';

  @override
  String get editProfileSaveFailed =>
      'Не удалось обновить профиль. Попробуйте ещё раз.';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageSystem => 'Язык устройства';

  @override
  String get languageSystemSubtitle =>
      'Использовать язык, установленный на телефоне';

  @override
  String get languageEnglish => 'Английский';

  @override
  String get languageSpanish => 'Испанский';

  @override
  String get insightStartFuelingTitle => 'Начните питаться уже сегодня';

  @override
  String get insightStartFuelingBody =>
      'Ваш дневной лимит калорий ещё полностью доступен. Отсканируйте или запишите первый приём пищи, чтобы не сбиться с цели.';

  @override
  String get insightAboveTargetTitle => 'Сегодня вы превысили цель';

  @override
  String insightAboveTargetBody(int calories) {
    return 'Сегодня вы превысили дневную цель на $calories kcal. Сделайте ужин легче или добавьте короткую тренировку.';
  }

  @override
  String get insightLowProteinTitle => 'Белка пока недостаточно';

  @override
  String insightLowProteinBody(int grams) {
    return 'Сегодня вам нужно ещё около $grams г белка, чтобы достичь цели.';
  }

  @override
  String get insightAlmostThereTitle => 'Вы почти у цели';

  @override
  String insightAlmostThereBody(int calories) {
    return 'Сегодня осталось $calories kcal. Сбалансированный перекус отлично впишется в ваш план.';
  }

  @override
  String get insightOnTrackTitle => 'Сегодня всё по плану';

  @override
  String insightOnTrackBody(int calories, int grams) {
    return 'До дневных целей осталось $calories kcal и $grams г белка.';
  }

  @override
  String get insightWeeklyRhythmTitle => 'Выработайте ритм на неделю';

  @override
  String get insightWeeklyRhythmBody =>
      'Записывайте приёмы пищи в течение недели, чтобы Celia могла выявлять закономерности и лучше вас консультировать.';

  @override
  String get insightWeeklyTrendTitle => 'Тенденция за неделю';

  @override
  String insightWeeklyTrendBody(int days, int average, String direction) {
    return 'Вы записывали приёмы пищи $days из последних 7 дней, в среднем по $average kcal — $direction.';
  }

  @override
  String get insightTrendOnTarget =>
      'примерно соответствует вашей дневной цели';

  @override
  String insightTrendAbove(int delta) {
    return 'в среднем на $delta kcal выше вашей цели';
  }

  @override
  String insightTrendBelow(int delta) {
    return 'в среднем на $delta kcal ниже вашей цели';
  }

  @override
  String get insightsSectionTitle => 'Советы Celia';

  @override
  String get bodyScanTitle => 'Сканирование тела';

  @override
  String get bodyScanContinue => 'Продолжить';

  @override
  String get bodyScanDone => 'Готово';

  @override
  String get bodyScanConsentTitle => 'Перед сканированием';

  @override
  String get bodyScanConsentBody =>
      'Сканирование тела оценивает состав вашего тела по двум фотографиям. Вот что именно с ними происходит.';

  @override
  String get bodyScanConsentPhotosTitle => 'Две фотографии, сделанные вами';

  @override
  String get bodyScanConsentPhotosBody =>
      'На одной вы стоите лицом к камере, на другой — правым боком. Наденьте облегающую одежду, чтобы контуры тела были хорошо видны.';

  @override
  String get bodyScanConsentProcessingTitle => 'Анализ выполняет Bodygram';

  @override
  String get bodyScanConsentProcessingBody =>
      'Ваши фотографии отправляются нашему провайдеру сканирования Bodygram для оценки параметров тела. Они не используются ни для чего другого.';

  @override
  String get bodyScanConsentStorageTitle =>
      'Ваши фотографии никогда не сохраняются';

  @override
  String get bodyScanConsentStorageBody =>
      'Celia не хранит их. В вашем аккаунте сохраняются только измерения сканирования, а при удалении аккаунта они удаляются.';

  @override
  String get bodyScanConsentAgeTitle => 'Вам должно быть не менее 18 лет';

  @override
  String get bodyScanConsentAgeBody =>
      'Сканирование тела недоступно лицам младше 18 лет.';

  @override
  String get bodyScanConsentAgree =>
      'Я понимаю и соглашаюсь на анализ моих фотографий';

  @override
  String get bodyScanStatsTitle => 'Подтвердите свои данные';

  @override
  String get bodyScanStatsBody =>
      'Эти данные напрямую влияют на оценку, поэтому неактуальный вес исказит результаты.';

  @override
  String get bodyScanStatsHeight => 'Рост';

  @override
  String get bodyScanStatsWeight => 'Вес';

  @override
  String get bodyScanStatsAge => 'Возраст';

  @override
  String get bodyScanStatsSex => 'Пол';

  @override
  String get bodyScanStatsSexNote =>
      'Модель сканирования создана только на основе двух референсных групп. Выберите ту, которая ближе к вашему телосложению; это влияет на оценку, но не на отношение Celia к вам.';

  @override
  String get bodyScanStatsFemale => 'Женский';

  @override
  String get bodyScanStatsMale => 'Мужской';

  @override
  String get bodyScanStatsInvalid =>
      'Введите корректные рост, вес и возраст. Для сканирования вам должно быть не менее 18 лет.';

  @override
  String get bodyScanCaptureFrontTitle => 'Встаньте лицом к камере';

  @override
  String get bodyScanCaptureRightTitle => 'Повернитесь правым боком';

  @override
  String get bodyScanCaptureHowTo =>
      'Установите телефон примерно в 3 м от себя, отойдите так, чтобы всё тело поместилось в контур, затем запустите таймер.';

  @override
  String get bodyScanCaptureTips =>
      'Облегающая одежда, однотонный фон, хорошее равномерное освещение, руки слегка отведены от тела.';

  @override
  String get bodyScanLevelOk => 'Phone is upright — hold still';

  @override
  String get bodyScanLevelTilt => 'Straighten the phone so it is upright';

  @override
  String get bodyScanSavingPhoto => 'Saving photo…';

  @override
  String get bodyScanPoseFront => 'Спереди';

  @override
  String get bodyScanPoseRight => 'Правый бок';

  @override
  String get bodyScanStartTimer => 'Запустить таймер';

  @override
  String get bodyScanCancelTimer => 'Отменить таймер';

  @override
  String get bodyScanRetake => 'Сделать заново';

  @override
  String get bodyScanNextPose => 'Следующая фотография';

  @override
  String get bodyScanGetResults => 'Получить результаты';

  @override
  String get bodyScanProcessingTitle => 'Анализируем ваше сканирование';

  @override
  String get bodyScanProcessingBody =>
      'Оцениваем параметры вашего тела. Это займёт до минуты.';

  @override
  String get bodyScanResultTitle => 'Сканирование вашего тела';

  @override
  String get bodyScanResultSubtitle =>
      'Оценка по вашим фотографиям. Лучше всего использовать для отслеживания динамики во времени.';

  @override
  String get bodyScanBodyFat => 'Жировая масса';

  @override
  String get bodyScanLeanMass => 'Безжировая масса';

  @override
  String get bodyScanFatMass => 'Жировая масса';

  @override
  String get bodyScanWaist => 'Талия';

  @override
  String get bodyScanHip => 'Бёдра';

  @override
  String get bodyScanChest => 'Грудь';

  @override
  String get bodyScanWaistToHip => 'Соотношение талии и бёдер';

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
      other: '$count сканирований осталось на этот период',
      one: 'Осталось 1 сканирование на этот период',
      zero: 'Не осталось сканирований на этот период',
    );
    return '$_temp0';
  }

  @override
  String get bodyScanEmptyTitle => 'Следите за изменениями тела';

  @override
  String get bodyScanEmptyBody =>
      'Две фотографии дают оценку жировой и безжировой массы тела, а также основных измерений, показанных на рисунке тела, который можно сравнивать с течением времени.';

  @override
  String get bodyScanLatestTitle => 'Последнее сканирование';

  @override
  String get bodyScanHistoryTitle => 'Предыдущие сканирования';

  @override
  String get bodyScanStartCta => 'Начать сканирование тела';

  @override
  String get bodyScanRescanCta => 'Сканировать снова';

  @override
  String get bodyScanRescanHint =>
      'Состав тела меняется медленно. Сканирование примерно раз в месяц позволяет получить наиболее информативное сравнение.';

  @override
  String bodyScanDeltaSinceLast(String value) {
    return 'Изменение на $value% с момента последнего сканирования';
  }

  @override
  String get bodyScanNoComposition => 'Нет оценки';

  @override
  String get bodyScanSourcesTitle => 'Как это рассчитывается';

  @override
  String get bodyScanSourcesBody =>
      'Ваши фотографии используются для оценки формы тела, а жировая и безжировая масса оцениваются по этой форме с учётом роста, веса, возраста и пола. Безжировая масса включает мышцы, воду, кости и органы вместе, а не только белок.';

  @override
  String get bodyScanDisclaimer =>
      'Это оценки, а не медицинские измерения. Согласно исследованиям этого метода, средняя погрешность по сравнению с клиническим сканированием DXA составляет около 3,5% жировой массы тела, а согласованность при отслеживании изменений ниже, чем при одном измерении. Не предназначено для диагностики. Обсуждайте решения, связанные со здоровьем, с медицинским специалистом.';

  @override
  String get bodyScanErrorCameraPermission =>
      'Celia нужен доступ к камере, чтобы сканировать ваше тело.';

  @override
  String get bodyScanErrorNoCamera =>
      'На этом устройстве нет доступной камеры.';

  @override
  String get bodyScanErrorFraming =>
      'В кадре должно быть видно всё тело. Отодвиньте телефон подальше и убедитесь, что видны голова и ступни.';

  @override
  String get bodyScanErrorQuality =>
      'Фотографии получились слишком тёмными или размытыми. Найдите более яркое равномерное освещение и не двигайтесь, пока идёт отсчёт таймера.';

  @override
  String get bodyScanErrorPose =>
      'Поза была выбрана не совсем правильно. Встаньте прямо лицом к камере, слегка отведите руки от тела, затем полностью повернитесь направо для второго фото.';

  @override
  String get bodyScanErrorClothing =>
      'Свободная одежда скрывает контуры тела. Обтягивающая одежда позволяет получить пригодное для использования сканирование.';

  @override
  String get bodyScanErrorPhotoUnknown =>
      'Эти фотографии не удалось использовать. Попробуйте снова на однотонном фоне при хорошем освещении.';

  @override
  String get bodyScanErrorCaptureFailed =>
      'Could not save that photo. Start the timer and try again.';

  @override
  String get bodyScanErrorPhotosTooLarge =>
      'Эти фотографии слишком велики для загрузки. Попробуйте снова.';

  @override
  String get bodyScanErrorQuota =>
      'Вы использовали все сканирования на этот период. Вы сможете сканировать снова после сброса лимита.';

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
      'Сканирование тела доступно только пользователям от 18 лет.';

  @override
  String get bodyScanErrorStats =>
      'Проверьте рост, вес, возраст и пол, затем попробуйте снова.';

  @override
  String get bodyScanErrorSignedIn =>
      'Войдите снова, чтобы выполнить сканирование.';

  @override
  String get bodyScanErrorUnavailable => 'Сканирование тела сейчас недоступно.';

  @override
  String get bodyScanErrorNetwork =>
      'Не удалось связаться с Celia. Проверьте подключение и попробуйте снова.';

  @override
  String get bodyScanErrorServer =>
      'При сканировании что-то пошло не так. Попробуйте снова.';

  @override
  String get bodyScanErrorLoadHistory =>
      'Не удалось загрузить предыдущие сканирования.';

  @override
  String get profileBodyScan => 'Сканирование тела';

  @override
  String get homeBodyScan => 'Сканирование тела';

  @override
  String get homeBodyScanSubtitle =>
      'Оценка жировой массы тела по двум фотографиям';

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
