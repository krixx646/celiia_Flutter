// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Celia Integral Coach';

  @override
  String get actionCancel => 'İptal';

  @override
  String get actionSave => 'Kaydet';

  @override
  String get actionDelete => 'Sil';

  @override
  String get actionEdit => 'Düzenle';

  @override
  String get actionRetry => 'Tekrar Dene';

  @override
  String get actionDone => 'Bitti';

  @override
  String get actionClose => 'Kapat';

  @override
  String get actionContinue => 'Devam Et';

  @override
  String get actionSeeAll => 'Tümünü Gör';

  @override
  String get actionYesDoIt => 'Evet, yap';

  @override
  String get actionNotNow => 'Şimdi değil';

  @override
  String get loadingPreparing => 'Celia hazırlanıyor...';

  @override
  String get loadingGeneric => 'Yükleniyor...';

  @override
  String get errorGeneric => 'Bir şeyler ters gitti. Lütfen tekrar deneyin.';

  @override
  String get errorCanceled => 'İşlem iptal edildi.';

  @override
  String get errorTooManyRequests =>
      'Çok fazla deneme yapıldı. Lütfen bir dakika bekleyip tekrar deneyin.';

  @override
  String get errorNetwork =>
      'Lütfen internet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get errorBadCredentials => 'E-posta veya şifre yanlış.';

  @override
  String get errorEmailInUse =>
      'Bu e-posta zaten kullanılıyor. Bunun yerine giriş yapmayı deneyin.';

  @override
  String get errorWeakPassword =>
      'Daha güçlü bir şifre kullanıp tekrar deneyin.';

  @override
  String get errorInvalidEmail => 'Lütfen geçerli bir e-posta adresi girin.';

  @override
  String get errorNoPermission => 'Bunu yapma izniniz yok.';

  @override
  String get errorNotSignedIn => 'Lütfen giriş yapıp tekrar deneyin.';

  @override
  String get errorDeleteAccount =>
      'Hesabınız silinemedi. Lütfen tekrar deneyin.';

  @override
  String get errorNoConversation =>
      'Devam etmek için yeni bir sohbet başlatın.';

  @override
  String get errorNoPlayableVideos =>
      'Bu rutin için henüz oynatılabilir video yok.';

  @override
  String get errorLoadRoutines =>
      'Rutinler şu anda yüklenemedi. Lütfen tekrar deneyin.';

  @override
  String get errorLoadSavedRoutines =>
      'Kayıtlı rutinler şu anda yüklenemedi. Lütfen tekrar deneyin.';

  @override
  String get errorGenerateRoutine =>
      'Şu anda rutin oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get errorLoadChats => 'Kayıtlı sohbetler şu anda yüklenemiyor.';

  @override
  String get errorCeliaUnavailable =>
      'Celia şu anda kullanılamıyor. Lütfen tekrar deneyin.';

  @override
  String get errorOpenConversation => 'Bu konuşma açılamadı.';

  @override
  String get errorDeleteConversation =>
      'Bu konuşma silinemedi. Lütfen tekrar deneyin.';

  @override
  String get errorSignIn => 'Giriş yapılamadı. Lütfen tekrar deneyin.';

  @override
  String get errorCreateAccount =>
      'Hesabınız oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get errorSendResetEmail =>
      'Şifre sıfırlama e-postası gönderilemedi. Lütfen tekrar deneyin.';

  @override
  String get errorSendVerificationEmail =>
      'Doğrulama e-postası gönderilemedi. Lütfen tekrar deneyin.';

  @override
  String get errorGoogleSignIn =>
      'Google ile giriş başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get errorAppleSignIn =>
      'Apple ile giriş başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get errorRefreshNutrition => 'Beslenme verileri yenilenemedi.';

  @override
  String get errorLoadNutritionProfile => 'Beslenme profiliniz yüklenemedi.';

  @override
  String get startupErrorTitle => 'Uygulama başlatılamıyor';

  @override
  String get startupErrorBody =>
      'Lütfen uygulamayı kapatıp yeniden açın. Sorun devam ederse destek ekibiyle iletişime geçin.';

  @override
  String get authTagline => 'Fitness arkadaşınız';

  @override
  String get authSignUp => 'Kayıt Ol';

  @override
  String get authLogIn => 'Giriş Yap';

  @override
  String authVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get authForgotPassword => 'Şifrenizi mi unuttunuz?';

  @override
  String get authOr => 'VEYA';

  @override
  String get authContinueWithGoogle => 'Google ile devam et';

  @override
  String get authContinueWithApple => 'Apple ile devam et';

  @override
  String get authAuthenticating => 'Kimlik doğrulanıyor...';

  @override
  String get authEnterYourName => 'Lütfen adınızı girin.';

  @override
  String get authNeedAccount => 'Hesabınız yok mu? Kayıt Ol';

  @override
  String get authHaveAccount => 'Zaten hesabınız var mı? Giriş Yap';

  @override
  String get authFieldName => 'Adınız';

  @override
  String get authFieldEmail => 'E-posta';

  @override
  String get authFieldPassword => 'Şifre';

  @override
  String get verifyEmailTitle => 'E-postanızı doğrulayın';

  @override
  String get verifyEmailHeading => 'Gelen kutunuzu kontrol edin';

  @override
  String get verifyEmailBody =>
      'E-postanıza bir doğrulama bağlantısı gönderildi.';

  @override
  String get verifyEmailSent => 'Doğrulama e-postası gönderildi!';

  @override
  String get verifyEmailContinue => 'Doğruladım, devam et';

  @override
  String get verifyEmailSignOut => 'Çıkış yap';

  @override
  String get verifyEmailSending => 'Gönderiliyor...';

  @override
  String get verifyEmailResend => 'Doğrulama e-postasını yeniden gönder';

  @override
  String verifyEmailResendIn(int seconds) {
    return '${seconds}s sonra yeniden gönder';
  }

  @override
  String verifyEmailAddress(String email) {
    return 'E-posta: $email';
  }

  @override
  String get forgotPasswordTitle => 'Şifremi Unuttum';

  @override
  String get forgotPasswordBody =>
      'Şifre sıfırlama bağlantısı almak için e-postanızı girin.';

  @override
  String get forgotPasswordEmptyEmail => 'Lütfen bir e-posta girin';

  @override
  String get forgotPasswordSent => 'Şifre sıfırlama e-postası gönderildi.';

  @override
  String get forgotPasswordSend => 'Sıfırlama bağlantısı gönder';

  @override
  String get forgotPasswordSending => 'Gönderiliyor...';

  @override
  String get nameSetupTitle => 'Celia sana nasıl hitap etsin?';

  @override
  String get nameSetupBody =>
      'Koçluk deneyimini kişiselleştirmek için adınızı uygulama genelinde kullanırız.';

  @override
  String get nameSetupSaveFailed =>
      'Adınız kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get homeGoodMorning => 'Günaydın,';

  @override
  String get homeCeliaActive => 'CELIA AKTİF';

  @override
  String get homeGenerateRoutine =>
      'Yapay zekâyla\nkişiselleştirilmiş\nrutinini oluştur';

  @override
  String get homeCreateRoutine => 'Rutin Oluştur';

  @override
  String get homeQuickActions => 'Hızlı İşlemler';

  @override
  String get homeUpNext => 'Sırada';

  @override
  String get homeNoUpcoming =>
      'Henüz yaklaşan bir rutin yok.\nBir rutin oluşturun veya kütüphaneye göz atın.';

  @override
  String get homeChatWithCelia => 'Celia ile Sohbet Et';

  @override
  String get homeChatSubtitle => 'Formun veya beslenmen hakkında sor';

  @override
  String get homeScanMeal => 'Öğün Tara';

  @override
  String get homeScanMealSubtitle => 'Yiyecekleri ve kalorileri tanımla';

  @override
  String get homeNutrition => 'Beslenme';

  @override
  String get homeNutritionSubtitle =>
      'Kalorileri, makroları ve öğünleri görüntüle';

  @override
  String get homeBrowseLibrary => 'Kütüphaneye\nGöz At';

  @override
  String get homeTrackProgress => 'İlerlemeni\nTakip Et';

  @override
  String get chatTitle => 'Koç Celia';

  @override
  String get chatEmptyPrompt =>
      'Bugün forma girmen için\nnasıl yardımcı olabilirim?';

  @override
  String get chatYourChats => 'Sohbetlerin';

  @override
  String get chatNoSavedChats => 'Henüz kayıtlı sohbet yok.';

  @override
  String get chatHistory => 'Sohbet geçmişi';

  @override
  String get chatNew => 'Yeni sohbet';

  @override
  String get chatOpening => 'Sohbet açılıyor...';

  @override
  String get chatScanAMeal => 'Bir öğün tara';

  @override
  String get chatInputHint => 'Antrenmanın hakkında Celia\'ya her şeyi sor...';

  @override
  String get chatMicTooltip => 'Konuşmak için basılı tutun';

  @override
  String get chatListening => 'Dinliyor…';

  @override
  String get chatMicDenied =>
      'Celia ile konuşmak için mikrofon erişimi gerekir.';

  @override
  String get chatSpeechUnavailable =>
      'Bu cihazda konuşma tanıma kullanılamıyor.';

  @override
  String get chatVoiceEmpty =>
      'Couldn\'t catch that. Hold the mic a bit longer and speak clearly.';

  @override
  String get chatVoiceFailed =>
      'Voice failed. Check your connection and try again.';

  @override
  String get avatarModeReady => 'Hazır';

  @override
  String get avatarModeGreeting =>
      'Selam! Ben Celia. Antrenman yapmaya, öğün kaydetmeye veya gününü planlamaya hazır mısın?';

  @override
  String avatarModeGreetingNamed(String name) {
    return 'Selam $name! Ben Celia. Antrenman yapmaya, öğün kaydetmeye veya gününü planlamaya hazır mısın?';
  }

  @override
  String get avatarModeThinking => 'Düşünüyor…';

  @override
  String get avatarModeSpeaking => 'Konuşuyor…';

  @override
  String get avatarModeHoldToTalk => 'Konuşmak için basılı tut';

  @override
  String get avatarModeExit => 'Manuel mod';

  @override
  String get avatarModeConfirmTitle => 'Celia ile onayla?';

  @override
  String get avatarModeConfirmBody =>
      'Celia bir şey kaydetmek istiyor. İzin ver?';

  @override
  String get avatarModeConfirmYes => 'İzin ver';

  @override
  String get chatCouldNotOpenRoutine => 'Bu rutin açılamadı';

  @override
  String get chatThisRoutine => 'bu rutin';

  @override
  String get chatThisMeal => 'bu öğün';

  @override
  String get chatYourRoutine => 'Rutinin';

  @override
  String chatMoreExercises(int count) {
    return '+ $count egzersiz daha';
  }

  @override
  String get chatEmptySubtitle =>
      'Antrenmanın, beslenmen veya ilerlemen hakkında soru sor.';

  @override
  String chatLoggedToday(int calories) {
    return 'Bugün $calories kcal kaydettin.';
  }

  @override
  String get chatSuggestionHiit => 'Bana 20 dakikalık bir HIIT rutini oluştur';

  @override
  String get chatSuggestionDinner => 'Bu akşam ne yemeliyim?';

  @override
  String get chatSuggestionProgress => 'Bu hafta nasıl gidiyorum?';

  @override
  String get chatSuggestionIngredients => 'Tavuk, pirinç ve ıspanağım var';

  @override
  String get chatJustNow => 'Az önce';

  @override
  String chatMinutesAgo(int minutes) {
    return '$minutes dk önce';
  }

  @override
  String chatHoursAgo(int hours) {
    return '$hours sa önce';
  }

  @override
  String chatDaysAgo(int days) {
    return '$days gün önce';
  }

  @override
  String get chatRoutineAlreadySaved =>
      'Kütüphanende zaten kayıtlı — açmak için dokun';

  @override
  String get chatRoutineTapToOpen => 'Açmak için dokun';

  @override
  String get chatToolCancelled => 'İptal edildi';

  @override
  String chatToolFailed(String label) {
    return '$label — işlem başarısız oldu';
  }

  @override
  String get chatToolRoutineSaveFailed => 'Rutin kaydedilemedi';

  @override
  String get chatToolRoutineSaved => 'Kütüphanenize kaydedildi';

  @override
  String get chatToolMealLogged => 'Bugünkü günlüğe eklendi';

  @override
  String get chatToolRoutineAdded => 'Kütüphanenize eklendi';

  @override
  String get activityCheckingProgress => 'İlerlemeniz kontrol ediliyor';

  @override
  String get activityCheckingNutrition => 'Bugün ne yediğiniz kontrol ediliyor';

  @override
  String get activityReviewingMeals => 'Son öğünleriniz inceleniyor';

  @override
  String get activityLookingAtRoutines => 'Rutinleriniz görüntüleniyor';

  @override
  String get activityReadingRoutine => 'Bu rutin okunuyor';

  @override
  String get activitySearchingLibrary => 'Egzersiz kütüphanesinde aranıyor';

  @override
  String get activityBuildingRoutine => 'Rutin oluşturuluyor';

  @override
  String get activityLoggingMeal => 'Öğününüz günlüğe ekleniyor';

  @override
  String get activitySavingToLibrary => 'Kütüphanenize kaydediliyor';

  @override
  String get activityWorking => 'Üzerinde çalışılıyor';

  @override
  String get specialistPatriciaHelping => 'Patricia is helping with nutrition';

  @override
  String get specialistCarlosHelping => 'Carlos is helping with training';

  @override
  String approvalSaveRoutineWithCount(String name, int count) {
    return '\"$name\" rutini $count egzersizle kütüphanenize kaydedilsin mi?';
  }

  @override
  String approvalSaveRoutine(String name) {
    return '\"$name\" rutini kütüphanenize kaydedilsin mi?';
  }

  @override
  String approvalLogMealWithCalories(String name, int calories) {
    return '\"$name\" öğünü $calories kcal olarak günlüğe eklensin mi?';
  }

  @override
  String approvalLogMeal(String name) {
    return '\"$name\" günlüğe eklensin mi?';
  }

  @override
  String get approvalAddRoutine => 'Bu rutin kütüphanenize eklensin mi?';

  @override
  String get approvalGeneric => 'Celia\'nın bunu yapmasına izin verilsin mi?';

  @override
  String get libraryTitle => 'Rutin Kütüphanesi';

  @override
  String librarySteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adım',
      one: '$count adım',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmpty => 'Henüz rutin yok';

  @override
  String get libraryEmptyBody =>
      'Yönetici panelinde rutinler oluşturup yayınlayın.';

  @override
  String get libraryLoadFailed => 'Rutinler yüklenemedi';

  @override
  String get routineStartWorkout => 'Antrenmanı Başlat';

  @override
  String get routineNoSteps => 'Kullanılabilir adım yok';

  @override
  String get routineNoVideoForStep => 'Bu adım için kullanılabilir video yok';

  @override
  String get routineVideoProcessing =>
      'Video hâlâ işleniyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get routineMissingPlaybackUrl => 'Bu video için oynatma URL\'si eksik';

  @override
  String get routinePreviewBanner => 'ÖNİZLEME — tam video yakında';

  @override
  String get routinePreview => 'ÖNİZLEME';

  @override
  String get routineDetails => 'Ayrıntılar';

  @override
  String get routineNotFound => 'Rutin bulunamadı';

  @override
  String routineCompletedTimes(int count) {
    return '$count kez tamamlandı';
  }

  @override
  String get playerVideoUnavailable => 'Bu video şu anda kullanılamıyor.';

  @override
  String get playerSteps => 'Adımlar';

  @override
  String playerStepCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get playerNoPlayableVideos => 'Oynatılabilir video yok';

  @override
  String get playerWorkoutComplete => 'Antrenman tamamlandı!';

  @override
  String get playerSavingStreak => 'Serinize kaydediliyor…';

  @override
  String get playerSavedStreak => 'Serinize kaydedildi';

  @override
  String get playerRetrySave => 'Kaydetmeyi tekrar dene';

  @override
  String get playerReplay => 'Tekrar oynat';

  @override
  String get playerNotReady => 'Oynatıcı hazır değil';

  @override
  String get playerPreviewUnavailable => 'Önizleme şu anda kullanılamıyor.';

  @override
  String playerClipCounter(int current, int total, String duration) {
    return 'Klip $current/$total · $duration';
  }

  @override
  String get playerErrorLoadingVideo => 'Video yüklenirken hata oluştu';

  @override
  String get playerLoadingVideo => 'Video yükleniyor...';

  @override
  String get playerFailedToLoadVideo => 'Video yüklenemedi';

  @override
  String get playerNotInitialized => 'Video oynatıcı başlatılmadı';

  @override
  String guidedExerciseCounter(int current, int total) {
    return 'Egzersiz $current/$total';
  }

  @override
  String get guidedGetReady => 'HAZIR OL';

  @override
  String guidedSetOf(int current, int total) {
    return 'Set $current/$total';
  }

  @override
  String get guidedRest => 'DİNLEN';

  @override
  String get guidedSkipRest => 'Dinlenmeyi atla';

  @override
  String get guidedPaused => 'Duraklatıldı';

  @override
  String get guidedResume => 'Devam et';

  @override
  String get guidedWorkoutComplete => 'Antrenman tamamlandı';

  @override
  String get guidedEndTitle => 'Antrenman bitirilsin mi?';

  @override
  String get guidedEndBody => 'Bu oturumdaki ilerlemeniz kaydedilmeyecek.';

  @override
  String get guidedKeepGoing => 'Devam et';

  @override
  String get guidedEnd => 'Bitir';

  @override
  String guidedReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekrar',
      one: '$count tekrar',
    );
    return '$_temp0';
  }

  @override
  String get generateSheetTitle => 'Yapay Zekâyla Rutin Oluştur';

  @override
  String get generateSheetPrompt => 'Ne tür bir antrenman yapmak istiyorsunuz?';

  @override
  String get generateSheetHint =>
      'ör. \"Uyanmak için hızlı bir sabah esnemesi\" veya \"Yeni başlayanlar için tüm vücut kuvvet antrenmanı\"';

  @override
  String get generateSheetDuration => 'Süre';

  @override
  String generateSheetMinutes(int count) {
    return '$count dk';
  }

  @override
  String get generateSheetDifficulty => 'Zorluk';

  @override
  String get generateSheetEquipment => 'Mevcut Ekipman';

  @override
  String get generateSheetGenerating => 'Oluşturuluyor...';

  @override
  String get generateSheetSubmit => 'Rutin Oluştur';

  @override
  String get generateSheetDescribeFirst =>
      'Lütfen istediğiniz antrenmanı açıklayın';

  @override
  String generateSheetAlreadyExists(String title) {
    return 'Buna zaten sahipsiniz: $title';
  }

  @override
  String generateSheetCreated(String title) {
    return 'Oluşturuldu: $title';
  }

  @override
  String get generateSheetFailed => 'Rutin oluşturulamadı';

  @override
  String get guidedNoExercises => 'Bu rutinde henüz egzersiz yok.';

  @override
  String get guidedStartFailed =>
      'Bu antrenman şu anda başlatılamıyor. Lütfen tekrar deneyin.';

  @override
  String get guidedSaveFailed =>
      'Bu antrenman kaydedilemedi. Serinizi güncellemek için yeniden dene\'ye dokunun.';

  @override
  String guidedOfReps(int count) {
    return '$count tekrardan';
  }

  @override
  String get guidedHold => 'tut';

  @override
  String get guidedNextSet => 'Sonraki set';

  @override
  String get guidedUpNext => 'Sırada';

  @override
  String guidedSetsHold(int sets, int seconds) {
    return '$sets × $seconds sn tut';
  }

  @override
  String coachGetReady(String exercise) {
    return 'Hazır olun. $exercise';
  }

  @override
  String coachStartReps(int count) {
    return 'Başla. $count tekrar.';
  }

  @override
  String coachStartHold(int seconds) {
    return '$seconds saniye tutun.';
  }

  @override
  String coachRest(String exercise) {
    return 'Dinlenin. Sırada: $exercise';
  }

  @override
  String get coachRestShort => 'Dinlenin.';

  @override
  String get coachComplete => 'Harika iş. Antrenman tamamlandı.';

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
      'Bu rutinde oynatılabilir video bulunamadı.';

  @override
  String get playerLoadRoutineFailed =>
      'Bu rutin şu anda yüklenemiyor. Lütfen tekrar deneyin.';

  @override
  String playerStepLoadFailedSkipping(String title) {
    return '\"$title\" yüklenemedi. Atlanıyor…';
  }

  @override
  String playerStepLoadFailed(String title) {
    return '\"$title\" yüklenemedi.';
  }

  @override
  String get playerSaveCompletionFailed =>
      'Tamamlanma kaydedilemedi. Serinizi güncellemek için yeniden dene\'ye dokunun.';

  @override
  String playerStepPreviewSubtitle(String duration) {
    return '$duration • Önizleme';
  }

  @override
  String get playerNoVideosReady =>
      'Bu rutinde henüz oynatılmaya hazır video yok.';

  @override
  String get playerPlaybackFailed =>
      'Bu video şu anda oynatılamıyor. Lütfen tekrar deneyin.';

  @override
  String get libraryTabCurated => 'Seçkiler';

  @override
  String get libraryTabAiGenerated => 'Yapay zekâ tarafından oluşturulan';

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
  String get profileSavedRoutines => 'Kayıtlı Rutinler';

  @override
  String get savedRoutinesNoFavorites => 'Henüz favori rutin yok.';

  @override
  String get savedRoutinesEmpty => 'Henüz kayıtlı rutin yok.';

  @override
  String get actionFavorite => 'Favorilere ekle';

  @override
  String get actionUnfavorite => 'Favorilerden kaldır';

  @override
  String routineDurationMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String routineDurationHoursMinutes(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String routineDurationHours(int hours) {
    return '$hours sa';
  }

  @override
  String get difficultyEasy => 'Kolay';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Zor';

  @override
  String get categoryStrength => 'Kuvvet';

  @override
  String get categoryCardio => 'Kardiyo';

  @override
  String get categoryFlexibility => 'Esneklik';

  @override
  String get categoryMindfulness => 'Farkındalık';

  @override
  String get categoryDance => 'Dans';

  @override
  String get categoryHiit => 'HIIT';

  @override
  String get categoryYoga => 'Yoga';

  @override
  String get categoryCustom => 'Özel';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navLibrary => 'Kütüphane';

  @override
  String get navChat => 'Sohbet';

  @override
  String get navProfile => 'Profil';

  @override
  String get equipmentNone => 'Yok';

  @override
  String get equipmentDumbbells => 'Dambıllar';

  @override
  String get equipmentResistanceBands => 'Direnç Bantları';

  @override
  String get equipmentYogaMat => 'Yoga Matı';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get equipmentPullUpBar => 'Barfiks Barı';

  @override
  String get equipmentJumpRope => 'İp Atlama İpi';

  @override
  String get nutritionTitle => 'Beslenme';

  @override
  String get nutritionSubtitle => 'Kaloriler, makrolar ve öğün geçmişi';

  @override
  String get nutritionSetGoalsTitle => 'Günlük beslenme hedeflerini belirle';

  @override
  String get nutritionSetGoalsBody =>
      'Celia\'nın günlük tüketmen gereken kalori ve besin miktarını hesaplayabilmesi için kilonu, boyunu, yaşını ve cinsiyetini ekle.';

  @override
  String get nutritionSetUpGoals => 'Hedefleri Belirle';

  @override
  String get nutritionDailyTarget => 'Günlük hedef';

  @override
  String get nutritionDailyGoals => 'Günlük hedefler';

  @override
  String nutritionKcal(int calories) {
    return '$calories kcal';
  }

  @override
  String nutritionMacroSummary(int protein, int carbs, int fat) {
    return 'P ${protein}g · C ${carbs}g · F ${fat}g';
  }

  @override
  String get nutritionToday => 'Bugün';

  @override
  String get nutritionMealHistory => 'Öğün Geçmişi';

  @override
  String get nutritionCeliaInsights => 'Celia İçgörüleri';

  @override
  String get nutritionWeeklyTrend => 'Haftalık Trend';

  @override
  String nutritionTodayMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğün',
      one: '$count öğün',
    );
    return 'kcal • $_temp0';
  }

  @override
  String nutritionTodayOfTargetMeals(int target, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğün',
      one: '$count öğün',
    );
    return '$target kcal hedefine göre • $_temp0';
  }

  @override
  String get nutritionWeekdayInitials => 'P,S,Ç,P,C,C,P';

  @override
  String get nutritionFieldFoodName => 'Yiyecek adı';

  @override
  String get nutritionFieldGrams => 'Gram';

  @override
  String get nutritionFieldCalories => 'Kalori';

  @override
  String get scannerStatusAnalyzing => 'ANALİZ EDİLİYOR...';

  @override
  String get scannerStatusIdle => 'CELIA SCANNER';

  @override
  String get scannerFieldFoodName => 'Yiyecek adı';

  @override
  String get scannerFieldGrams => 'Gram';

  @override
  String get scannerFieldCalories => 'Kalori';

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
    return 'Bugün $calories kcal ve ${grams}g protein kaldı';
  }

  @override
  String scannerOverTargetAfterLogging(int calories) {
    return 'Günlük hedefini $calories kcal aştın';
  }

  @override
  String get scannerButtonAnalyzing => 'Analiz Ediliyor';

  @override
  String get scannerButtonQuotaNeeded => 'Kota Gerekli';

  @override
  String get scannerButtonScanNow => 'Şimdi Tara';

  @override
  String get scannerButtonLogging => 'Kaydediliyor';

  @override
  String get scannerButtonLogMeal => 'Öğünü Kaydet';

  @override
  String get scannerNoClearFood =>
      'Henüz net bir yiyecek algılanmadı. Daha iyi aydınlatmayı dene veya biraz yaklaş.';

  @override
  String get scannerReviewLowConfidence =>
      'Düşük güven — kaydetmeden önce öğeleri ve porsiyonları gözden geçirin.';

  @override
  String get scannerErrorCameraPermission =>
      'Öğünleri taramak için kamera izni gerekiyor.';

  @override
  String get scannerErrorBackendMissing =>
      'Kalori tarayıcısının arka ucu henüz yapılandırılmadı.';

  @override
  String get scannerErrorApiKeyInvalid =>
      'Kalori taraması için kullanılan OpenAI API anahtarı geçersiz. Arka uç ortamında değiştir, yeniden dağıt ve tekrar dene.';

  @override
  String get scannerErrorApiKeyMissing =>
      'Kalori taraması için OpenAI API anahtarı gerekiyor. Anahtarı Vercel\'e ekle, yeniden dağıt ve tekrar dene.';

  @override
  String get scannerErrorQuotaExhausted =>
      'Kalori taraması için OpenAI kredileri tükendi. API kredisi ekle veya faturalandırma limitini yükselt, ardından tekrar dene.';

  @override
  String get scannerErrorTimeout =>
      'Celia bu öğünü analiz etmek için daha fazla zamana ihtiyaç duydu. Kamerayı sabit tut ve tekrar tara.';

  @override
  String get scannerErrorNotSignedIn =>
      'Öğünleri taramadan önce lütfen giriş yap.';

  @override
  String get scannerErrorMealTableMissing =>
      'Öğün kayıt tablosu henüz hazır değil. Tarama sonucu hâlâ kullanılabilir.';

  @override
  String get scannerErrorGeneric =>
      'Celia bu öğünü henüz analiz edemedi. Kamerayı sabit tut, yiyeceği ortada tut ve tekrar tara.';

  @override
  String nutritionGrams(String grams) {
    return '${grams}g';
  }

  @override
  String nutritionMealSubtitle(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe',
      one: '$count öğe',
    );
    return '$time · $_temp0';
  }

  @override
  String get nutritionMealDetails => 'Öğün Ayrıntıları';

  @override
  String get nutritionFoodItems => 'Yiyecekler';

  @override
  String nutritionItemSubtitle(int grams, int calories) {
    return '${grams}g · $calories kcal';
  }

  @override
  String get nutritionNeedsOneItem =>
      'Bir öğünde en az bir yiyecek bulunmalıdır.';

  @override
  String get nutritionMealUpdated => 'Öğün güncellendi';

  @override
  String nutritionUpdateFailed(String error) {
    return 'Öğün güncellenemedi: $error';
  }

  @override
  String get nutritionDeleteMealTitle => 'Öğün silinsin mi?';

  @override
  String get nutritionDeleteMealBody =>
      'Bu işlem öğünü beslenme geçmişinizden kaldırır.';

  @override
  String get nutritionDeleteMeal => 'Öğünü sil';

  @override
  String nutritionDeleteFailed(String error) {
    return 'Öğün silinemedi: $error';
  }

  @override
  String get nutritionEditFood => 'Yiyeceği Düzenle';

  @override
  String get nutritionSaveFood => 'Yiyeceği Kaydet';

  @override
  String get nutritionLoadFailed => 'Öğünler yüklenemedi';

  @override
  String get nutritionLoadFailedBody =>
      'Yenilemek için aşağı çekin veya backend bağlantısını kontrol edin.';

  @override
  String get nutritionNoMeals => 'Henüz kaydedilmiş öğün yok';

  @override
  String get nutritionNoMealsBody =>
      'İlk öğününüzü tarayın, Celia beslenme geçmişinizi oluştursun.';

  @override
  String get progressToday => 'Bugün';

  @override
  String get progressSetGoals =>
      'Kalori ve makro takibini etkinleştirmek için beslenme hedeflerinizi belirleyin.';

  @override
  String progressOfTarget(int target) {
    return '$target kcal değerinin';
  }

  @override
  String progressMacroAmount(int consumed, int target) {
    return '$consumed / ${target}g';
  }

  @override
  String progressKcalOver(int calories) {
    return '$calories kcal fazla';
  }

  @override
  String progressKcalLeft(int calories) {
    return '$calories kcal kaldı';
  }

  @override
  String get progressProtein => 'Protein';

  @override
  String get progressCarbs => 'Karbonhidrat';

  @override
  String get progressFat => 'Yağ';

  @override
  String get scannerEditItem => 'Yiyecek Öğesini Düzenle';

  @override
  String get scannerSaveChanges => 'Değişiklikleri Kaydet';

  @override
  String scannerItemCalories(String name, int calories) {
    return '$name · $calories kcal';
  }

  @override
  String scannerConfidence(int percent, String provider) {
    return 'Güven %$percent · $provider';
  }

  @override
  String scannerMoreItems(int count) {
    return '+ $count öğe daha bu öğün kaydına dahil edildi';
  }

  @override
  String get scannerIfYouLog => 'Bu öğünü kaydederseniz';

  @override
  String scannerAfterLogging(int after, int target) {
    return 'Bugün $after / $target kcal';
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
  String get scannerNoMealDetected => 'Öğün algılanmadı';

  @override
  String onboardingWelcome(String name) {
    return 'Hoş geldin, $name';
  }

  @override
  String get onboardingGender => 'Cinsiyet';

  @override
  String get onboardingCalculateGoals => 'Hedeflerimi Hesapla';

  @override
  String get onboardingScanFirstMeal => 'İlk Öğünümü Tara';

  @override
  String get onboardingExploreRoutines => 'Rutinleri Keşfet';

  @override
  String get onboardingGoHome => 'Ana Sayfaya Git';

  @override
  String get onboardingDailyTargets => 'Günlük hedefleriniz';

  @override
  String onboardingProtein(int grams) {
    return 'Protein ${grams}g ·';
  }

  @override
  String onboardingMacroTargets(int protein, int carbs, int fat) {
    return 'Protein ${protein}g • Karbonhidrat ${carbs}g • Yağ ${fat}g';
  }

  @override
  String get onboardingTargetsReady =>
      'Günlük beslenme hedefleriniz hazır. Nasıl başlamak istediğinizi seçin.';

  @override
  String get onboardingWeightKg => 'Kilo (kg)';

  @override
  String get onboardingHeightCm => 'Boy (cm)';

  @override
  String get onboardingAge => 'Yaş';

  @override
  String get onboardingInvalidWeight => 'kg cinsinden geçerli bir kilo girin.';

  @override
  String get onboardingInvalidHeight => 'cm cinsinden geçerli bir boy girin.';

  @override
  String get onboardingInvalidAge =>
      '13 ile 100 arasında geçerli bir yaş girin.';

  @override
  String get onboardingSaveFailed => 'Beslenme profiliniz kaydedilemedi.';

  @override
  String get genderMale => 'Erkek';

  @override
  String get genderFemale => 'Kadın';

  @override
  String get genderOther => 'Diğer';

  @override
  String get nutritionSetupTitle => 'Günlük Beslenme Hedefleri';

  @override
  String get nutritionSetupBody =>
      'Günlük kalori ve makrolarınızı hesaplayabilmesi için Celia\'ya vücudunuz hakkında bilgi verin.';

  @override
  String get nutritionSetupGender => 'Cinsiyet';

  @override
  String get nutritionSetupFootnote =>
      'Celia, orta düzeyde aktivite seviyesine göre günlük kalori ve makro hedeflerinizi tahmin etmek için kilonuzu, boyunuzu, yaşınızı ve cinsiyetinizi kullanır.';

  @override
  String get nutritionSourcesTitle => 'Bu hedefler nasıl hesaplanır';

  @override
  String get nutritionSourcesBody =>
      'Günlük kaloriler, orta düzey fiziksel aktivite faktörü (yaklaşık 1,55) ile Mifflin–St Jeor dinlenme enerjisi denklemini kullanır. Protein, aktif yetişkinler için vücut ağırlığının kg\'ı başına yaklaşık 1,8 g olarak tahmin edilir. Yağ kalorilerin yaklaşık %25\'ine ayarlanır, kalanını karbonhidratlar doldurur — yaygın beslenme rehberliği aralıkları içinde.';

  @override
  String get nutritionSourcesDisclaimer =>
      'Bu rakamlar yalnızca genel sağlıklı yaşam tahminleridir. Teşhis, reçete veya nitelikli bir klinisyen ya da diyetisyenin tavsiyesinin yerine geçmez.';

  @override
  String get nutritionSetupSave => 'Hedefleri Kaydet';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileCeliaAi => 'Celia AI';

  @override
  String get profileEliteMember => 'Üye';

  @override
  String get profileAccount => 'Hesap';

  @override
  String profileSignedInAs(String email) {
    return 'Şu hesapla giriş yapıldı:\n$email';
  }

  @override
  String get profileUnknownEmail => 'Bilinmiyor';

  @override
  String get profileDarkMode => 'Koyu Mod';

  @override
  String get profileAvatarMode => 'Avatar modu';

  @override
  String get profileAvatarModeSubtitle => 'Celia ile tam ekran konuş';

  @override
  String get profileLanguage => 'Dil';

  @override
  String get profileLogOutTitle => 'Çıkış yapılsın mı?';

  @override
  String get profileLogOutBody => 'Çıkış yapmak istediğinizden emin misiniz?';

  @override
  String get profileLogOut => 'Çıkış yap';

  @override
  String get profileLogOutButton => 'Çıkış Yap';

  @override
  String get profileDeleteAccount => 'Hesabı sil';

  @override
  String get profileDeleteAccountConfirmTitle => 'Hesabınız silinsin mi?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'Bu işlem hesabınızı ve kayıtlı rutinler, öğün kayıtları ve sohbet geçmişi dahil tüm verilerinizi kalıcı olarak siler. Geri alınamaz.';

  @override
  String get profileDeleteAccountPasswordPrompt =>
      'Onaylamak için şifrenizi girin.';

  @override
  String get profileDeleteAccountPasswordLabel => 'Şifre';

  @override
  String get profileDeleteAccountButton => 'Hesabımı sil';

  @override
  String get profileFavoriteRoutines => 'Favori Rutinler';

  @override
  String get profileSubscription => 'Abonelik';

  @override
  String get profileNutrition => 'Beslenme';

  @override
  String get profileHelpSupport => 'Yardım ve Destek';

  @override
  String get profileFriend => 'Arkadaş';

  @override
  String get profileStatSaved => 'Kaydedilenler';

  @override
  String get profileStatStreak => 'Seri';

  @override
  String get profileStatWorkouts => 'Antrenmanlar';

  @override
  String get streakDayOneStarted =>
      '1. gün başladı — serinizi oluşturmak için yarın tekrar gelin.';

  @override
  String get streakRebuild =>
      'Dün aktiftiniz — serinizi yeniden oluşturmak için bugün bir öğün kaydedin veya antrenmanı tamamlayın.';

  @override
  String get streakStart =>
      'Aktif serinizi başlatmak için bir öğün kaydedin veya antrenmanı tamamlayın.';

  @override
  String streakLongRun(int days) {
    return '$days günlük seri! Devam edin — Celia istikrarınızı takip ediyor.';
  }

  @override
  String streakBothLogged(int days) {
    return '$days günlük seri — bugün hem antrenman hem de beslenme kaydedildi.';
  }

  @override
  String streakNeedWorkout(int days) {
    return '$days günlük seri. Kısa bir antrenman bugününü tamamlar.';
  }

  @override
  String streakNeedMeal(int days) {
    return '$days günlük seri. Beslenmenizi takip etmek için bir öğün kaydedin.';
  }

  @override
  String streakStayActive(int days) {
    return '$days günlük seri — bugün aktif kalın.';
  }

  @override
  String get editProfileTitle => 'Profili Düzenle';

  @override
  String get editProfileName => 'Ad';

  @override
  String get editProfileFootnote =>
      'Değişiklikler hesabınıza kaydedilir ve Ana Sayfa/Profil bölümlerinde görünür.';

  @override
  String get editProfileSaveFailed =>
      'Profil güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageSystem => 'Cihaz dili';

  @override
  String get languageSystemSubtitle => 'Telefonunuzda ayarlanan dili kullanın';

  @override
  String get languageEnglish => 'İngilizce';

  @override
  String get languageSpanish => 'İspanyolca';

  @override
  String get insightStartFuelingTitle => 'Bugün beslenmeye başlayın';

  @override
  String get insightStartFuelingBody =>
      'Günlük kalori bütçenizin tamamı duruyor. Yolunda kalmak için ilk öğününüzü tarayın veya kaydedin.';

  @override
  String get insightAboveTargetTitle => 'Bugün hedefin üzerinde';

  @override
  String insightAboveTargetBody(int calories) {
    return 'Günlük hedefinizin $calories kcal üzerindesiniz. Akşam yemeğini daha hafif tutun veya kısa bir antrenman ekleyin.';
  }

  @override
  String get insightLowProteinTitle => 'Protein hâlâ düşük';

  @override
  String insightLowProteinBody(int grams) {
    return 'Hedefinize ulaşmak için bugün yaklaşık ${grams}g daha protein almanız gerekiyor.';
  }

  @override
  String get insightAlmostThereTitle => 'Hedefinize neredeyse ulaştınız';

  @override
  String insightAlmostThereBody(int calories) {
    return 'Bugün $calories kcal hakkınız kaldı. Dengeli bir atıştırmalık iyi uyacaktır.';
  }

  @override
  String get insightOnTrackTitle => 'Bugün yolundasınız';

  @override
  String insightOnTrackBody(int calories, int grams) {
    return 'Günlük hedeflerinize ulaşmak için $calories kcal ve ${grams}g protein hakkınız kaldı.';
  }

  @override
  String get insightWeeklyRhythmTitle => 'Haftalık ritminizi oluşturun';

  @override
  String get insightWeeklyRhythmBody =>
      'Celia\'nın alışkanlıkları fark edip size daha iyi rehberlik edebilmesi için hafta boyunca öğünlerinizi kaydedin.';

  @override
  String get insightWeeklyTrendTitle => 'Haftalık trend';

  @override
  String insightWeeklyTrendBody(int days, int average, String direction) {
    return 'Son 7 günün $days gününde öğün kaydettiniz; ortalama $average kcal — $direction.';
  }

  @override
  String get insightTrendOnTarget =>
      'günlük hedefinizin hemen hemen çevresinde';

  @override
  String insightTrendAbove(int delta) {
    return 'ortalama olarak hedefinizin $delta kcal üzerinde';
  }

  @override
  String insightTrendBelow(int delta) {
    return 'ortalama olarak hedefinizin $delta kcal altında';
  }

  @override
  String get insightsSectionTitle => 'Celia İçgörüleri';

  @override
  String get bodyScanTitle => 'Vücut taraması';

  @override
  String get bodyScanContinue => 'Devam';

  @override
  String get bodyScanDone => 'Bitti';

  @override
  String get bodyScanConsentTitle => 'Taramadan önce';

  @override
  String get bodyScanConsentBody =>
      'Vücut taraması, iki fotoğraftan vücut kompozisyonunuzu tahmin eder. Fotoğraflara tam olarak ne olduğunu burada görebilirsiniz.';

  @override
  String get bodyScanConsentPhotosTitle => 'Sizin çektiğiniz iki fotoğraf';

  @override
  String get bodyScanConsentPhotosBody =>
      'Biri kameraya dönük, diğeri sağ tarafınızdan. Vücut hatlarınızın net görünmesi için üzerinize oturan kıyafetler giyin.';

  @override
  String get bodyScanConsentProcessingTitle =>
      'Bodygram tarafından analiz edilir';

  @override
  String get bodyScanConsentProcessingBody =>
      'Fotoğraflarınız, ölçümlerinizi tahmin etmesi için tarama sağlayıcımız Bodygram\'a gönderilir. Başka hiçbir amaçla kullanılmaz.';

  @override
  String get bodyScanConsentStorageTitle => 'Fotoğraflarınız asla saklanmaz';

  @override
  String get bodyScanConsentStorageBody =>
      'Celia fotoğraflarınızı saklamaz. Yalnızca tarama ölçümleri hesabınıza kaydedilir; hesabınızı silmeniz bunları da siler.';

  @override
  String get bodyScanConsentAgeTitle =>
      '18 yaşında veya daha büyük olmalısınız';

  @override
  String get bodyScanConsentAgeBody =>
      'Vücut taraması 18 yaşından küçüklere sunulmaz.';

  @override
  String get bodyScanConsentAgree =>
      'Fotoğraflarımın analiz edilmesini anlıyor ve kabul ediyorum';

  @override
  String get bodyScanStatsTitle => 'Bilgilerinizi doğrulayın';

  @override
  String get bodyScanStatsBody =>
      'Bunlar doğrudan tahminin bir parçası olarak kullanılır; bu nedenle güncel olmayan bir kilo sonuçlarınızı çarpıtır.';

  @override
  String get bodyScanStatsHeight => 'Boy';

  @override
  String get bodyScanStatsWeight => 'Kilo';

  @override
  String get bodyScanStatsAge => 'Yaş';

  @override
  String get bodyScanStatsSex => 'Cinsiyet';

  @override
  String get bodyScanStatsSexNote =>
      'Tarama modeli yalnızca iki referans grubuna dayanır. Vücudunuza daha yakın olanı seçin; bu, tahmini etkiler, Celia\'nın size yaklaşımını değil.';

  @override
  String get bodyScanStatsFemale => 'Kadın';

  @override
  String get bodyScanStatsMale => 'Erkek';

  @override
  String get bodyScanStatsInvalid =>
      'Geçerli bir boy, kilo ve yaş girin. Taramayı kullanmak için 18 yaşında veya daha büyük olmalısınız.';

  @override
  String get bodyScanCaptureFrontTitle => 'Kameraya dönün';

  @override
  String get bodyScanCaptureRightTitle =>
      'Sola dönün, sağ yanınız kameraya baksın';

  @override
  String get bodyScanCaptureHowTo =>
      'Telefonunuzu yaklaşık 3 m uzağa yerleştirin, tüm vücudunuz hatlara sığana kadar geriye çekilin ve ardından zamanlayıcıyı başlatın.';

  @override
  String get bodyScanCaptureTips =>
      'Üzerinize oturan kıyafetler, sade bir arka plan, iyi ve eşit aydınlatma, kollar yanlardan hafifçe açık.';

  @override
  String get bodyScanLevelOk => 'Phone is upright — hold still';

  @override
  String get bodyScanLevelTilt => 'Straighten the phone so it is upright';

  @override
  String get bodyScanSavingPhoto => 'Saving photo…';

  @override
  String get bodyScanPoseFront => 'Ön';

  @override
  String get bodyScanPoseRight => 'Sağ taraf';

  @override
  String get bodyScanStartTimer => 'Zamanlayıcıyı başlat';

  @override
  String get bodyScanCancelTimer => 'Zamanlayıcıyı iptal et';

  @override
  String get bodyScanRetake => 'Yeniden çek';

  @override
  String get bodyScanNextPose => 'Sonraki fotoğraf';

  @override
  String get bodyScanGetResults => 'Sonuçlarımı al';

  @override
  String get bodyScanProcessingTitle => 'Taramınız analiz ediliyor';

  @override
  String get bodyScanProcessingBody =>
      'Ölçümleriniz tahmin ediliyor. Bu işlem bir dakikaya kadar sürebilir.';

  @override
  String get bodyScanResultTitle => 'Vücut taramanız';

  @override
  String get bodyScanResultSubtitle =>
      'Fotoğraflarınızdan tahmin edilmiştir. Zaman içindeki değişimi takip etmek için en iyi şekilde kullanılır.';

  @override
  String get bodyScanBodyFat => 'Vücut yağı';

  @override
  String get bodyScanLeanMass => 'Yağsız kütle';

  @override
  String get bodyScanFatMass => 'Yağ kütlesi';

  @override
  String get bodyScanWaist => 'Bel';

  @override
  String get bodyScanHip => 'Kalça';

  @override
  String get bodyScanChest => 'Göğüs';

  @override
  String get bodyScanWaistToHip => 'Bel-kalça';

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
      other: '$count tarama hakkınız kaldı',
      one: 'Bu dönem için 1 tarama hakkınız kaldı',
      zero: 'Bu dönem için tarama hakkınız kalmadı',
    );
    return '$_temp0';
  }

  @override
  String get bodyScanEmptyTitle => 'Vücudunuzun nasıl değiştiğini görün';

  @override
  String get bodyScanEmptyBody =>
      'İki fotoğraf, vücut yağınız, yağsız kütleniz ve temel ölçümleriniz için bir tahmin sunar; bunlar zaman içinde karşılaştırabileceğiniz bir vücut çiziminde gösterilir.';

  @override
  String get bodyScanLatestTitle => 'Son tarama';

  @override
  String get bodyScanHistoryTitle => 'Önceki taramalar';

  @override
  String get bodyScanStartCta => 'Vücut taraması başlat';

  @override
  String get bodyScanRescanCta => 'Tekrar tara';

  @override
  String get bodyScanRescanHint =>
      'Vücut kompozisyonu yavaş değişir. Ayda yaklaşık bir kez tarama yapmak en anlamlı karşılaştırmayı sağlar.';

  @override
  String bodyScanDeltaSinceLast(String value) {
    return 'Son taramanızdan bu yana %$value değişim';
  }

  @override
  String get bodyScanNoComposition => 'Tahmin yok';

  @override
  String get bodyScanSourcesTitle => 'Bu nasıl hesaplanıyor';

  @override
  String get bodyScanSourcesBody =>
      'Fotoğraflarınız vücut şeklini tahmin etmek için kullanılır. Vücut yağı ile yağsız kütle; bu şekil, boyunuz, kilonuz, yaşınız ve cinsiyetiniz birlikte değerlendirilerek tahmin edilir. Yağsız kütle; kas, su, kemik ve organları birlikte kapsar, yalnızca proteini değil.';

  @override
  String get bodyScanDisclaimer =>
      'Bunlar tıbbi ölçümler değil, tahminlerdir. Bu yöntemle ilgili çalışmalar, klinik bir DXA taramasına kıyasla vücut yağında yaklaşık %3,5\'lik ortalama hata bildirmektedir; değişimi takip etmedeki uyum, tek bir ölçümdeki uyumdan daha zayıftır. Tanı amacıyla kullanılmamalıdır. Sağlıkla ilgili kararlarınız için bir sağlık uzmanına danışın.';

  @override
  String get bodyScanErrorCameraPermission =>
      'Celia\'nın vücudunuzu taramak için kamera erişimine ihtiyacı var.';

  @override
  String get bodyScanErrorNoCamera => 'Bu cihazda kullanılabilir kamera yok.';

  @override
  String get bodyScanErrorFraming =>
      'Vücudunuzun tamamı kadrajda olmalı. Telefonu biraz daha uzaklaştırın ve başınızla ayaklarınızın ikisinin de göründüğünden emin olun.';

  @override
  String get bodyScanErrorQuality =>
      'Fotoğraflar çok karanlık veya bulanıktı. Daha aydınlık ve dengeli bir ışık bulun; zamanlayıcı çalışırken hareketsiz durun.';

  @override
  String get bodyScanErrorPose =>
      'Pozunuz tam olarak doğru değildi. Kameraya dönük, dik durun ve kollarınızı yanlarınızdan biraz uzaklaştırın; ardından ikinci fotoğraf için tamamen sağınıza dönün.';

  @override
  String get bodyScanErrorClothing =>
      'Bol kıyafetler vücut hatlarınızı gizler. Vücuda oturan kıyafetler kullanılabilir bir tarama sağlar.';

  @override
  String get bodyScanErrorPhotoUnknown =>
      'Bu fotoğraflar kullanılamadı. İyi aydınlatılmış, sade bir arka planın önünde tekrar deneyin.';

  @override
  String get bodyScanErrorCaptureFailed =>
      'Could not save that photo. Start the timer and try again.';

  @override
  String get bodyScanErrorPhotosTooLarge =>
      'Bu fotoğraflar yüklenemeyecek kadar büyüktü. Tekrar deneyin.';

  @override
  String get bodyScanErrorQuota =>
      'Bu dönem için tarama haklarınızı kullandınız. Sıfırlandığında tekrar tarama yapabilirsiniz.';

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
      'Vücut taraması yalnızca 18 yaş ve üzeri kullanıcılar tarafından kullanılabilir.';

  @override
  String get bodyScanErrorStats =>
      'Boyunuzu, kilonuzu, yaşınızı ve cinsiyetinizi kontrol edip tekrar deneyin.';

  @override
  String get bodyScanErrorSignedIn =>
      'Tarama yapmak için lütfen tekrar giriş yapın.';

  @override
  String get bodyScanErrorUnavailable =>
      'Vücut taraması şu anda kullanılamıyor.';

  @override
  String get bodyScanErrorNetwork =>
      'Celia\'ya ulaşılamadı. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get bodyScanErrorServer =>
      'Taramanız sırasında bir sorun oluştu. Lütfen tekrar deneyin.';

  @override
  String get bodyScanErrorLoadHistory => 'Önceki taramalarınız yüklenemedi.';

  @override
  String get profileBodyScan => 'Vücut taraması';

  @override
  String get homeBodyScan => 'Vücut taraması';

  @override
  String get homeBodyScanSubtitle => 'İki fotoğraftan vücut yağını tahmin edin';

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
