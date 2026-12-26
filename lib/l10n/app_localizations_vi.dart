// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Celia - Huấn luyện viên toàn diện';

  @override
  String get actionCancel => 'Hủy';

  @override
  String get actionSave => 'Lưu';

  @override
  String get actionDelete => 'Xóa';

  @override
  String get actionEdit => 'Chỉnh sửa';

  @override
  String get actionRetry => 'Thử lại';

  @override
  String get actionDone => 'Xong';

  @override
  String get actionClose => 'Đóng';

  @override
  String get actionContinue => 'Tiếp tục';

  @override
  String get actionSeeAll => 'Xem tất cả';

  @override
  String get actionYesDoIt => 'Có, thực hiện';

  @override
  String get actionNotNow => 'Để sau';

  @override
  String get loadingPreparing => 'Đang chuẩn bị Celia...';

  @override
  String get loadingGeneric => 'Đang tải...';

  @override
  String get errorGeneric => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get errorCanceled => 'Đã hủy thao tác.';

  @override
  String get errorTooManyRequests =>
      'Quá nhiều lần thử. Vui lòng đợi một phút rồi thử lại.';

  @override
  String get errorNetwork => 'Vui lòng kiểm tra kết nối internet và thử lại.';

  @override
  String get errorBadCredentials => 'Email hoặc mật khẩu không đúng.';

  @override
  String get errorEmailInUse => 'Email này đã được sử dụng. Hãy thử đăng nhập.';

  @override
  String get errorWeakPassword => 'Hãy dùng mật khẩu mạnh hơn rồi thử lại.';

  @override
  String get errorInvalidEmail => 'Vui lòng nhập địa chỉ email hợp lệ.';

  @override
  String get errorNoPermission => 'Bạn không có quyền thực hiện việc này.';

  @override
  String get errorNotSignedIn => 'Vui lòng đăng nhập rồi thử lại.';

  @override
  String get errorDeleteAccount =>
      'Chúng tôi không thể xóa tài khoản của bạn. Vui lòng thử lại.';

  @override
  String get errorNoConversation => 'Bắt đầu cuộc trò chuyện mới để tiếp tục.';

  @override
  String get errorNoPlayableVideos =>
      'Hiện chưa có video nào có thể phát cho bài tập này.';

  @override
  String get errorLoadRoutines =>
      'Không thể tải bài tập lúc này. Vui lòng thử lại.';

  @override
  String get errorLoadSavedRoutines =>
      'Không thể tải các bài tập đã lưu lúc này. Vui lòng thử lại.';

  @override
  String get errorGenerateRoutine =>
      'Không thể tạo bài tập lúc này. Vui lòng thử lại.';

  @override
  String get errorLoadChats => 'Hiện không thể tải các cuộc trò chuyện đã lưu.';

  @override
  String get errorCeliaUnavailable =>
      'Celia hiện không khả dụng. Vui lòng thử lại.';

  @override
  String get errorOpenConversation => 'Không thể mở cuộc trò chuyện đó.';

  @override
  String get errorDeleteConversation =>
      'Không thể xóa cuộc trò chuyện này. Vui lòng thử lại.';

  @override
  String get errorSignIn => 'Không thể đăng nhập. Vui lòng thử lại.';

  @override
  String get errorCreateAccount => 'Không thể tạo tài khoản. Vui lòng thử lại.';

  @override
  String get errorSendResetEmail =>
      'Không thể gửi email đặt lại mật khẩu. Vui lòng thử lại.';

  @override
  String get errorSendVerificationEmail =>
      'Không thể gửi email xác minh. Vui lòng thử lại.';

  @override
  String get errorGoogleSignIn =>
      'Đăng nhập bằng Google không thành công. Vui lòng thử lại.';

  @override
  String get errorAppleSignIn =>
      'Đăng nhập bằng Apple không thành công. Vui lòng thử lại.';

  @override
  String get errorRefreshNutrition => 'Không thể làm mới dữ liệu dinh dưỡng.';

  @override
  String get errorLoadNutritionProfile =>
      'Không thể tải hồ sơ dinh dưỡng của bạn.';

  @override
  String get startupErrorTitle => 'Không thể khởi động ứng dụng';

  @override
  String get startupErrorBody =>
      'Vui lòng đóng rồi mở lại ứng dụng. Nếu sự cố vẫn tiếp diễn, hãy liên hệ bộ phận hỗ trợ.';

  @override
  String get authTagline => 'Người bạn đồng hành thể hình của bạn';

  @override
  String get authSignUp => 'Đăng ký';

  @override
  String get authLogIn => 'Đăng nhập';

  @override
  String authVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get authForgotPassword => 'Quên mật khẩu?';

  @override
  String get authOr => 'HOẶC';

  @override
  String get authContinueWithGoogle => 'Tiếp tục với Google';

  @override
  String get authContinueWithApple => 'Tiếp tục với Apple';

  @override
  String get authAuthenticating => 'Đang xác thực...';

  @override
  String get authEnterYourName => 'Vui lòng nhập tên của bạn.';

  @override
  String get authNeedAccount => 'Chưa có tài khoản? Đăng ký';

  @override
  String get authHaveAccount => 'Đã có tài khoản? Đăng nhập';

  @override
  String get authFieldName => 'Tên của bạn';

  @override
  String get authFieldEmail => 'Email';

  @override
  String get authFieldPassword => 'Mật khẩu';

  @override
  String get verifyEmailTitle => 'Xác minh email của bạn';

  @override
  String get verifyEmailHeading => 'Kiểm tra hộp thư đến';

  @override
  String get verifyEmailBody =>
      'Một liên kết xác minh đã được gửi đến email của bạn.';

  @override
  String get verifyEmailSent => 'Đã gửi email xác minh!';

  @override
  String get verifyEmailContinue => 'Tôi đã xác minh, tiếp tục';

  @override
  String get verifyEmailSignOut => 'Đăng xuất';

  @override
  String get verifyEmailSending => 'Đang gửi...';

  @override
  String get verifyEmailResend => 'Gửi lại email xác minh';

  @override
  String verifyEmailResendIn(int seconds) {
    return 'Gửi lại sau $seconds giây';
  }

  @override
  String verifyEmailAddress(String email) {
    return 'Email: $email';
  }

  @override
  String get forgotPasswordTitle => 'Quên mật khẩu';

  @override
  String get forgotPasswordBody =>
      'Nhập email của bạn để nhận liên kết đặt lại mật khẩu.';

  @override
  String get forgotPasswordEmptyEmail => 'Vui lòng nhập email';

  @override
  String get forgotPasswordSent => 'Đã gửi email đặt lại mật khẩu.';

  @override
  String get forgotPasswordSend => 'Gửi liên kết đặt lại';

  @override
  String get forgotPasswordSending => 'Đang gửi...';

  @override
  String get nameSetupTitle => 'Bạn muốn Celia gọi bạn là gì?';

  @override
  String get nameSetupBody =>
      'Chúng tôi sử dụng tên của bạn trong ứng dụng để việc huấn luyện trở nên thân thiện hơn.';

  @override
  String get nameSetupSaveFailed =>
      'Không thể lưu tên của bạn. Vui lòng thử lại.';

  @override
  String get homeGoodMorning => 'Chào buổi sáng,';

  @override
  String get homeCeliaActive => 'CELIA ACTIVE';

  @override
  String get homeGenerateRoutine => 'Tạo\nlịch tập\ncá nhân hóa bằng AI';

  @override
  String get homeCreateRoutine => 'Tạo lịch tập';

  @override
  String get homeQuickActions => 'Tác vụ nhanh';

  @override
  String get homeUpNext => 'Sắp tới';

  @override
  String get homeNoUpcoming =>
      'Chưa có lịch tập nào sắp tới.\nHãy tạo một lịch tập hoặc duyệt thư viện.';

  @override
  String get homeChatWithCelia => 'Trò chuyện với Celia';

  @override
  String get homeChatSubtitle => 'Hỏi về kỹ thuật hoặc chế độ ăn';

  @override
  String get homeScanMeal => 'Quét món ăn';

  @override
  String get homeScanMealSubtitle => 'Nhận diện thực phẩm & calo';

  @override
  String get homeNutrition => 'Dinh dưỡng';

  @override
  String get homeNutritionSubtitle => 'Xem calo, macro & bữa ăn';

  @override
  String get homeBrowseLibrary => 'Duyệt\nthư viện';

  @override
  String get homeTrackProgress => 'Theo dõi\ntiến độ';

  @override
  String get chatTitle => 'Huấn luyện viên Celia';

  @override
  String get chatEmptyPrompt =>
      'Hôm nay tôi có thể giúp bạn\nrèn luyện sức khỏe thế nào?';

  @override
  String get chatYourChats => 'Các cuộc trò chuyện';

  @override
  String get chatNoSavedChats => 'Chưa có cuộc trò chuyện nào được lưu.';

  @override
  String get chatHistory => 'Lịch sử trò chuyện';

  @override
  String get chatNew => 'Cuộc trò chuyện mới';

  @override
  String get chatOpening => 'Đang mở cuộc trò chuyện...';

  @override
  String get chatScanAMeal => 'Quét món ăn';

  @override
  String get chatInputHint =>
      'Hỏi Celia bất cứ điều gì về việc tập luyện của bạn...';

  @override
  String get chatMicTooltip => 'Giữ để nói';

  @override
  String get chatListening => 'Đang nghe…';

  @override
  String get chatMicDenied =>
      'Cần quyền truy cập micrô để trò chuyện với Celia.';

  @override
  String get chatSpeechUnavailable =>
      'Thiết bị này không hỗ trợ nhận dạng giọng nói.';

  @override
  String get chatVoiceEmpty =>
      'Couldn\'t catch that. Hold the mic a bit longer and speak clearly.';

  @override
  String get chatVoiceFailed =>
      'Voice failed. Check your connection and try again.';

  @override
  String get avatarModeReady => 'Sẵn sàng';

  @override
  String get avatarModeGreeting =>
      'Chào bạn! Mình là Celia. Sẵn sàng tập luyện, ghi lại bữa ăn hay lên kế hoạch cho hôm nay chưa?';

  @override
  String avatarModeGreetingNamed(String name) {
    return 'Chào $name! Mình là Celia. Sẵn sàng tập luyện, ghi lại bữa ăn hay lên kế hoạch cho hôm nay chưa?';
  }

  @override
  String get avatarModeThinking => 'Đang nghĩ…';

  @override
  String get avatarModeSpeaking => 'Đang nói…';

  @override
  String get avatarModeHoldToTalk => 'Giữ để nói';

  @override
  String get avatarModeExit => 'Chế độ thủ công';

  @override
  String get avatarModeConfirmTitle => 'Xác nhận với Celia?';

  @override
  String get avatarModeConfirmBody => 'Celia muốn lưu nội dung. Cho phép?';

  @override
  String get avatarModeConfirmYes => 'Cho phép';

  @override
  String get chatCouldNotOpenRoutine => 'Không thể mở lịch tập đó';

  @override
  String get chatThisRoutine => 'lịch tập này';

  @override
  String get chatThisMeal => 'bữa ăn này';

  @override
  String get chatYourRoutine => 'Lịch tập của bạn';

  @override
  String chatMoreExercises(int count) {
    return '+ $count bài tập nữa';
  }

  @override
  String get chatEmptySubtitle =>
      'Hỏi về việc tập luyện, chế độ ăn hoặc tiến độ của bạn.';

  @override
  String chatLoggedToday(int calories) {
    return 'Hôm nay bạn đã ghi nhận $calories kcal.';
  }

  @override
  String get chatSuggestionHiit => 'Tạo cho tôi một lịch HIIT 20 phút';

  @override
  String get chatSuggestionDinner => 'Tối nay tôi nên ăn gì?';

  @override
  String get chatSuggestionProgress => 'Tuần này tôi tiến bộ thế nào?';

  @override
  String get chatSuggestionIngredients => 'Tôi có thịt gà, cơm và rau bina';

  @override
  String get chatJustNow => 'Vừa xong';

  @override
  String chatMinutesAgo(int minutes) {
    return '$minutes phút trước';
  }

  @override
  String chatHoursAgo(int hours) {
    return '$hours giờ trước';
  }

  @override
  String chatDaysAgo(int days) {
    return '$days ngày trước';
  }

  @override
  String get chatRoutineAlreadySaved => 'Đã có trong thư viện — chạm để mở';

  @override
  String get chatRoutineTapToOpen => 'Chạm để mở';

  @override
  String get chatToolCancelled => 'Đã hủy';

  @override
  String chatToolFailed(String label) {
    return '$label — thao tác không thành công';
  }

  @override
  String get chatToolRoutineSaveFailed => 'Không thể lưu bài tập';

  @override
  String get chatToolRoutineSaved => 'Đã lưu vào thư viện';

  @override
  String get chatToolMealLogged => 'Đã thêm vào nhật ký hôm nay';

  @override
  String get chatToolRoutineAdded => 'Đã thêm vào thư viện';

  @override
  String get activityCheckingProgress => 'Đang kiểm tra tiến độ của bạn';

  @override
  String get activityCheckingNutrition =>
      'Đang kiểm tra những gì bạn đã ăn hôm nay';

  @override
  String get activityReviewingMeals => 'Đang xem lại các bữa ăn gần đây';

  @override
  String get activityLookingAtRoutines => 'Đang xem các bài tập của bạn';

  @override
  String get activityReadingRoutine => 'Đang đọc bài tập đó';

  @override
  String get activitySearchingLibrary => 'Đang tìm kiếm trong thư viện bài tập';

  @override
  String get activityBuildingRoutine => 'Đang tạo bài tập cho bạn';

  @override
  String get activityLoggingMeal => 'Đang ghi lại bữa ăn của bạn';

  @override
  String get activitySavingToLibrary => 'Đang lưu vào thư viện';

  @override
  String get activityWorking => 'Đang xử lý';

  @override
  String get specialistPatriciaHelping => 'Patricia is helping with nutrition';

  @override
  String get specialistCarlosHelping => 'Carlos is helping with training';

  @override
  String approvalSaveRoutineWithCount(String name, int count) {
    return 'Lưu \"$name\" với $count bài tập vào thư viện?';
  }

  @override
  String approvalSaveRoutine(String name) {
    return 'Lưu \"$name\" vào thư viện?';
  }

  @override
  String approvalLogMealWithCalories(String name, int calories) {
    return 'Ghi \"$name\" với $calories kcal?';
  }

  @override
  String approvalLogMeal(String name) {
    return 'Ghi \"$name\"?';
  }

  @override
  String get approvalAddRoutine => 'Thêm bài tập này vào thư viện?';

  @override
  String get approvalGeneric => 'Cho phép Celia thực hiện việc này?';

  @override
  String get libraryTitle => 'Thư viện bài tập';

  @override
  String librarySteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bước',
      one: '$count bước',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmpty => 'Chưa có bài tập nào';

  @override
  String get libraryEmptyBody => 'Tạo và đăng bài tập trong trang quản trị.';

  @override
  String get libraryLoadFailed => 'Không thể tải các bài tập';

  @override
  String get routineStartWorkout => 'Bắt đầu tập';

  @override
  String get routineNoSteps => 'Không có bước nào';

  @override
  String get routineNoVideoForStep => 'Không có video cho bước này';

  @override
  String get routineVideoProcessing =>
      'Video vẫn đang được xử lý. Vui lòng thử lại sau.';

  @override
  String get routineMissingPlaybackUrl => 'Thiếu URL phát cho video này';

  @override
  String get routinePreviewBanner => 'BẢN XEM TRƯỚC — video đầy đủ sắp có';

  @override
  String get routinePreview => 'BẢN XEM TRƯỚC';

  @override
  String get routineDetails => 'Chi tiết';

  @override
  String get routineNotFound => 'Không tìm thấy bài tập';

  @override
  String routineCompletedTimes(int count) {
    return 'Đã hoàn thành $count lần';
  }

  @override
  String get playerVideoUnavailable => 'Video này hiện không khả dụng.';

  @override
  String get playerSteps => 'Các bước';

  @override
  String playerStepCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get playerNoPlayableVideos => 'Không có video có thể phát';

  @override
  String get playerWorkoutComplete => 'Đã hoàn thành buổi tập!';

  @override
  String get playerSavingStreak => 'Đang lưu vào chuỗi ngày tập…';

  @override
  String get playerSavedStreak => 'Đã lưu vào chuỗi ngày tập';

  @override
  String get playerRetrySave => 'Thử lưu lại';

  @override
  String get playerReplay => 'Phát lại';

  @override
  String get playerNotReady => 'Trình phát chưa sẵn sàng';

  @override
  String get playerPreviewUnavailable => 'Bản xem trước hiện không khả dụng.';

  @override
  String playerClipCounter(int current, int total, String duration) {
    return 'Đoạn $current trên $total · $duration';
  }

  @override
  String get playerErrorLoadingVideo => 'Lỗi khi tải video';

  @override
  String get playerLoadingVideo => 'Đang tải video...';

  @override
  String get playerFailedToLoadVideo => 'Không thể tải video';

  @override
  String get playerNotInitialized => 'Trình phát video chưa được khởi tạo';

  @override
  String guidedExerciseCounter(int current, int total) {
    return 'Bài tập $current/$total';
  }

  @override
  String get guidedGetReady => 'CHUẨN BỊ';

  @override
  String guidedSetOf(int current, int total) {
    return 'Hiệp $current trên $total';
  }

  @override
  String get guidedRest => 'NGHỈ';

  @override
  String get guidedSkipRest => 'Bỏ qua thời gian nghỉ';

  @override
  String get guidedPaused => 'Đã tạm dừng';

  @override
  String get guidedResume => 'Tiếp tục';

  @override
  String get guidedWorkoutComplete => 'Đã hoàn thành buổi tập';

  @override
  String get guidedEndTitle => 'Kết thúc buổi tập?';

  @override
  String get guidedEndBody =>
      'Tiến trình của bạn trong buổi tập này sẽ không được lưu.';

  @override
  String get guidedKeepGoing => 'Tiếp tục';

  @override
  String get guidedEnd => 'Kết thúc';

  @override
  String guidedReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần',
      one: '$count lần',
    );
    return '$_temp0';
  }

  @override
  String get generateSheetTitle => 'Tạo giáo án bằng AI';

  @override
  String get generateSheetPrompt => 'Bạn muốn tập luyện như thế nào?';

  @override
  String get generateSheetHint =>
      'ví dụ: \"Bài giãn cơ buổi sáng nhanh để tỉnh táo\" hoặc \"Tập sức mạnh toàn thân cho người mới bắt đầu\"';

  @override
  String get generateSheetDuration => 'Thời lượng';

  @override
  String generateSheetMinutes(int count) {
    return '$count phút';
  }

  @override
  String get generateSheetDifficulty => 'Độ khó';

  @override
  String get generateSheetEquipment => 'Thiết bị sẵn có';

  @override
  String get generateSheetGenerating => 'Đang tạo...';

  @override
  String get generateSheetSubmit => 'Tạo giáo án';

  @override
  String get generateSheetDescribeFirst => 'Vui lòng mô tả bài tập bạn muốn';

  @override
  String generateSheetAlreadyExists(String title) {
    return 'Bạn đã có bài này: $title';
  }

  @override
  String generateSheetCreated(String title) {
    return 'Đã tạo: $title';
  }

  @override
  String get generateSheetFailed => 'Không thể tạo giáo án';

  @override
  String get guidedNoExercises => 'Giáo án này chưa có bài tập nào.';

  @override
  String get guidedStartFailed =>
      'Hiện không thể bắt đầu buổi tập này. Vui lòng thử lại.';

  @override
  String get guidedSaveFailed =>
      'Không thể lưu buổi tập này. Nhấn thử lại để cập nhật chuỗi ngày tập.';

  @override
  String guidedOfReps(int count) {
    return 'trên tổng số $count lần';
  }

  @override
  String get guidedHold => 'giữ';

  @override
  String get guidedNextSet => 'Hiệp tiếp theo';

  @override
  String get guidedUpNext => 'Tiếp theo';

  @override
  String guidedSetsHold(int sets, int seconds) {
    return '$sets × giữ $seconds giây';
  }

  @override
  String coachGetReady(String exercise) {
    return 'Sẵn sàng. $exercise';
  }

  @override
  String coachStartReps(int count) {
    return 'Bắt đầu. $count lần.';
  }

  @override
  String coachStartHold(int seconds) {
    return 'Giữ trong $seconds giây.';
  }

  @override
  String coachRest(String exercise) {
    return 'Nghỉ. Tiếp theo: $exercise';
  }

  @override
  String get coachRestShort => 'Nghỉ.';

  @override
  String get coachComplete => 'Tuyệt vời. Đã hoàn thành buổi tập.';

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
      'Không tìm thấy video có thể phát trong giáo án này.';

  @override
  String get playerLoadRoutineFailed =>
      'Hiện không thể tải giáo án này. Vui lòng thử lại.';

  @override
  String playerStepLoadFailedSkipping(String title) {
    return 'Không thể tải \"$title\". Đang bỏ qua…';
  }

  @override
  String playerStepLoadFailed(String title) {
    return 'Không thể tải \"$title\".';
  }

  @override
  String get playerSaveCompletionFailed =>
      'Không thể lưu trạng thái hoàn thành. Nhấn thử lại để cập nhật chuỗi ngày tập.';

  @override
  String playerStepPreviewSubtitle(String duration) {
    return '$duration • Xem trước';
  }

  @override
  String get playerNoVideosReady =>
      'Giáo án này chưa có video sẵn sàng để phát.';

  @override
  String get playerPlaybackFailed =>
      'Hiện không thể phát video này. Vui lòng thử lại.';

  @override
  String get libraryTabCurated => 'Tuyển chọn';

  @override
  String get libraryTabAiGenerated => 'Được tạo bằng AI';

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
  String get profileSavedRoutines => 'Giáo án đã lưu';

  @override
  String get savedRoutinesNoFavorites => 'Chưa có giáo án yêu thích nào.';

  @override
  String get savedRoutinesEmpty => 'Chưa có giáo án nào được lưu.';

  @override
  String get actionFavorite => 'Thêm vào yêu thích';

  @override
  String get actionUnfavorite => 'Bỏ khỏi yêu thích';

  @override
  String routineDurationMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String routineDurationHoursMinutes(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String routineDurationHours(int hours) {
    return '$hours giờ';
  }

  @override
  String get difficultyEasy => 'Dễ';

  @override
  String get difficultyMedium => 'Trung bình';

  @override
  String get difficultyHard => 'Khó';

  @override
  String get categoryStrength => 'Sức mạnh';

  @override
  String get categoryCardio => 'Cardio';

  @override
  String get categoryFlexibility => 'Độ dẻo';

  @override
  String get categoryMindfulness => 'Chánh niệm';

  @override
  String get categoryDance => 'Khiêu vũ';

  @override
  String get categoryHiit => 'HIIT';

  @override
  String get categoryYoga => 'Yoga';

  @override
  String get categoryCustom => 'Tùy chỉnh';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navLibrary => 'Thư viện';

  @override
  String get navChat => 'Trò chuyện';

  @override
  String get navProfile => 'Hồ sơ';

  @override
  String get equipmentNone => 'Không có';

  @override
  String get equipmentDumbbells => 'Tạ tay';

  @override
  String get equipmentResistanceBands => 'Dây kháng lực';

  @override
  String get equipmentYogaMat => 'Thảm Yoga';

  @override
  String get equipmentKettlebell => 'Tạ ấm';

  @override
  String get equipmentPullUpBar => 'Xà đơn';

  @override
  String get equipmentJumpRope => 'Dây nhảy';

  @override
  String get nutritionTitle => 'Dinh dưỡng';

  @override
  String get nutritionSubtitle => 'Calo, macro và lịch sử bữa ăn';

  @override
  String get nutritionSetGoalsTitle => 'Đặt mục tiêu dinh dưỡng hằng ngày';

  @override
  String get nutritionSetGoalsBody =>
      'Thêm cân nặng, chiều cao, tuổi và giới tính để Celia tính toán lượng calo và dưỡng chất bạn nên tiêu thụ mỗi ngày.';

  @override
  String get nutritionSetUpGoals => 'Thiết lập mục tiêu';

  @override
  String get nutritionDailyTarget => 'Mục tiêu hằng ngày';

  @override
  String get nutritionDailyGoals => 'Mục tiêu hằng ngày';

  @override
  String nutritionKcal(int calories) {
    return '$calories kcal';
  }

  @override
  String nutritionMacroSummary(int protein, int carbs, int fat) {
    return 'P ${protein}g · C ${carbs}g · F ${fat}g';
  }

  @override
  String get nutritionToday => 'Hôm nay';

  @override
  String get nutritionMealHistory => 'Lịch sử bữa ăn';

  @override
  String get nutritionCeliaInsights => 'Thông tin từ Celia';

  @override
  String get nutritionWeeklyTrend => 'Xu hướng theo tuần';

  @override
  String nutritionTodayMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bữa ăn',
      one: '$count bữa ăn',
    );
    return 'kcal • $_temp0';
  }

  @override
  String nutritionTodayOfTargetMeals(int target, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bữa ăn',
      one: '$count bữa ăn',
    );
    return 'trên $target kcal • $_temp0';
  }

  @override
  String get nutritionWeekdayInitials => 'T,H,B,T,S,S,C';

  @override
  String get nutritionFieldFoodName => 'Tên món ăn';

  @override
  String get nutritionFieldGrams => 'Số gram';

  @override
  String get nutritionFieldCalories => 'Calo';

  @override
  String get scannerStatusAnalyzing => 'ĐANG PHÂN TÍCH...';

  @override
  String get scannerStatusIdle => 'BỘ QUÉT CELIA';

  @override
  String get scannerFieldFoodName => 'Tên món ăn';

  @override
  String get scannerFieldGrams => 'Số gram';

  @override
  String get scannerFieldCalories => 'Calo';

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
    return 'Còn lại $calories kcal và ${grams}g protein cho hôm nay';
  }

  @override
  String scannerOverTargetAfterLogging(int calories) {
    return 'Vượt $calories kcal so với mục tiêu hằng ngày';
  }

  @override
  String get scannerButtonAnalyzing => 'Đang phân tích';

  @override
  String get scannerButtonQuotaNeeded => 'Cần hạn mức';

  @override
  String get scannerButtonScanNow => 'Quét ngay';

  @override
  String get scannerButtonLogging => 'Đang ghi nhận';

  @override
  String get scannerButtonLogMeal => 'Ghi nhận bữa ăn';

  @override
  String get scannerNoClearFood =>
      'Chưa phát hiện rõ món ăn. Hãy thử nơi có ánh sáng tốt hơn hoặc đưa máy ảnh lại gần.';

  @override
  String get scannerReviewLowConfidence =>
      'Độ tin cậy thấp — hãy xem lại món và khẩu phần trước khi ghi nhận.';

  @override
  String get scannerErrorCameraPermission =>
      'Cần cấp quyền máy ảnh để quét bữa ăn.';

  @override
  String get scannerErrorBackendMissing =>
      'Backend quét calo chưa được cấu hình.';

  @override
  String get scannerErrorApiKeyInvalid =>
      'Khóa API OpenAI dùng để quét calo không hợp lệ. Hãy thay khóa trong môi trường backend, triển khai lại rồi thử lại.';

  @override
  String get scannerErrorApiKeyMissing =>
      'Cần có khóa API OpenAI để quét calo. Hãy thêm khóa trong Vercel, triển khai lại rồi thử lại.';

  @override
  String get scannerErrorQuotaExhausted =>
      'Tín dụng OpenAI cho việc quét calo đã hết. Hãy thêm tín dụng API hoặc tăng giới hạn thanh toán rồi thử lại.';

  @override
  String get scannerErrorTimeout =>
      'Celia cần thêm thời gian để phân tích bữa ăn này. Giữ máy ảnh ổn định và quét lại.';

  @override
  String get scannerErrorNotSignedIn =>
      'Vui lòng đăng nhập trước khi quét bữa ăn.';

  @override
  String get scannerErrorMealTableMissing =>
      'Bảng ghi nhận bữa ăn chưa sẵn sàng. Kết quả quét vẫn khả dụng.';

  @override
  String get scannerErrorGeneric =>
      'Celia chưa thể phân tích bữa ăn này. Giữ máy ảnh ổn định, đặt món ăn ở giữa khung hình và quét lại.';

  @override
  String nutritionGrams(String grams) {
    return '${grams}g';
  }

  @override
  String nutritionMealSubtitle(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count món',
      one: '$count món',
    );
    return '$time · $_temp0';
  }

  @override
  String get nutritionMealDetails => 'Chi tiết bữa ăn';

  @override
  String get nutritionFoodItems => 'Món ăn';

  @override
  String nutritionItemSubtitle(int grams, int calories) {
    return '${grams}g · $calories kcal';
  }

  @override
  String get nutritionNeedsOneItem => 'Bữa ăn cần ít nhất một món ăn.';

  @override
  String get nutritionMealUpdated => 'Đã cập nhật bữa ăn';

  @override
  String nutritionUpdateFailed(String error) {
    return 'Không thể cập nhật bữa ăn: $error';
  }

  @override
  String get nutritionDeleteMealTitle => 'Xóa bữa ăn?';

  @override
  String get nutritionDeleteMealBody =>
      'Thao tác này sẽ xóa bữa ăn khỏi lịch sử dinh dưỡng của bạn.';

  @override
  String get nutritionDeleteMeal => 'Xóa bữa ăn';

  @override
  String nutritionDeleteFailed(String error) {
    return 'Không thể xóa bữa ăn: $error';
  }

  @override
  String get nutritionEditFood => 'Chỉnh sửa món ăn';

  @override
  String get nutritionSaveFood => 'Lưu món ăn';

  @override
  String get nutritionLoadFailed => 'Không thể tải các bữa ăn';

  @override
  String get nutritionLoadFailedBody =>
      'Kéo xuống để làm mới hoặc kiểm tra kết nối đến máy chủ.';

  @override
  String get nutritionNoMeals => 'Chưa có bữa ăn nào được ghi lại';

  @override
  String get nutritionNoMealsBody =>
      'Quét bữa ăn đầu tiên và Celia sẽ xây dựng lịch sử dinh dưỡng cho bạn.';

  @override
  String get progressToday => 'Hôm nay';

  @override
  String get progressSetGoals =>
      'Đặt mục tiêu dinh dưỡng để theo dõi calo và các chất dinh dưỡng đa lượng.';

  @override
  String progressOfTarget(int target) {
    return 'trên $target kcal';
  }

  @override
  String progressMacroAmount(int consumed, int target) {
    return '$consumed / ${target}g';
  }

  @override
  String progressKcalOver(int calories) {
    return 'Vượt $calories kcal';
  }

  @override
  String progressKcalLeft(int calories) {
    return 'Còn lại $calories kcal';
  }

  @override
  String get progressProtein => 'Chất đạm';

  @override
  String get progressCarbs => 'Tinh bột';

  @override
  String get progressFat => 'Chất béo';

  @override
  String get scannerEditItem => 'Chỉnh sửa món ăn';

  @override
  String get scannerSaveChanges => 'Lưu thay đổi';

  @override
  String scannerItemCalories(String name, int calories) {
    return '$name · $calories kcal';
  }

  @override
  String scannerConfidence(int percent, String provider) {
    return 'Độ tin cậy $percent% · $provider';
  }

  @override
  String scannerMoreItems(int count) {
    return '+ $count món khác trong nhật ký bữa ăn này';
  }

  @override
  String get scannerIfYouLog => 'Nếu bạn ghi lại bữa ăn này';

  @override
  String scannerAfterLogging(int after, int target) {
    return '$after / $target kcal hôm nay';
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
  String get scannerNoMealDetected => 'Không phát hiện bữa ăn';

  @override
  String onboardingWelcome(String name) {
    return 'Chào mừng, $name';
  }

  @override
  String get onboardingGender => 'Giới tính';

  @override
  String get onboardingCalculateGoals => 'Tính mục tiêu của tôi';

  @override
  String get onboardingScanFirstMeal => 'Quét bữa ăn đầu tiên';

  @override
  String get onboardingExploreRoutines => 'Khám phá bài tập';

  @override
  String get onboardingGoHome => 'Về trang chủ';

  @override
  String get onboardingDailyTargets => 'Mục tiêu hằng ngày của bạn';

  @override
  String onboardingProtein(int grams) {
    return 'Chất đạm ${grams}g ·';
  }

  @override
  String onboardingMacroTargets(int protein, int carbs, int fat) {
    return 'Chất đạm ${protein}g • Tinh bột ${carbs}g • Chất béo ${fat}g';
  }

  @override
  String get onboardingTargetsReady =>
      'Mục tiêu dinh dưỡng hằng ngày của bạn đã sẵn sàng. Hãy chọn cách bạn muốn bắt đầu.';

  @override
  String get onboardingWeightKg => 'Cân nặng (kg)';

  @override
  String get onboardingHeightCm => 'Chiều cao (cm)';

  @override
  String get onboardingAge => 'Tuổi';

  @override
  String get onboardingInvalidWeight => 'Nhập cân nặng hợp lệ tính bằng kg.';

  @override
  String get onboardingInvalidHeight => 'Nhập chiều cao hợp lệ tính bằng cm.';

  @override
  String get onboardingInvalidAge => 'Nhập độ tuổi hợp lệ từ 13 đến 100.';

  @override
  String get onboardingSaveFailed => 'Không thể lưu hồ sơ dinh dưỡng của bạn.';

  @override
  String get genderMale => 'Nam';

  @override
  String get genderFemale => 'Nữ';

  @override
  String get genderOther => 'Khác';

  @override
  String get nutritionSetupTitle => 'Mục tiêu dinh dưỡng hằng ngày';

  @override
  String get nutritionSetupBody =>
      'Cho Celia biết thông tin cơ thể của bạn để tính lượng calo và các chất dinh dưỡng đa lượng hằng ngày.';

  @override
  String get nutritionSetupGender => 'Giới tính';

  @override
  String get nutritionSetupFootnote =>
      'Celia sử dụng cân nặng, chiều cao, tuổi và giới tính của bạn để ước tính mục tiêu calo và các chất dinh dưỡng đa lượng hằng ngày dựa trên mức độ vận động vừa phải.';

  @override
  String get nutritionSourcesTitle => 'Các mục tiêu này được tính như thế nào';

  @override
  String get nutritionSourcesBody =>
      'Calo hàng ngày dùng phương trình năng lượng nghỉ Mifflin–St Jeor với hệ số hoạt động thể chất vừa phải (khoảng 1,55). Protein ước tính gần 1,8 g mỗi kg cân nặng cho người trưởng thành năng động. Chất béo đặt gần 25% calo, phần còn lại là carbohydrate — trong các khoảng hướng dẫn dinh dưỡng phổ biến.';

  @override
  String get nutritionSourcesDisclaimer =>
      'Các con số này chỉ là ước tính sức khỏe tổng quát. Không phải chẩn đoán, đơn thuốc hay thay thế lời khuyên của bác sĩ hoặc chuyên gia dinh dưỡng đủ điều kiện.';

  @override
  String get nutritionSetupSave => 'Lưu mục tiêu';

  @override
  String get profileTitle => 'Hồ sơ';

  @override
  String get profileCeliaAi => 'Celia AI';

  @override
  String get profileEliteMember => 'Thành viên';

  @override
  String get profileAccount => 'Tài khoản';

  @override
  String profileSignedInAs(String email) {
    return 'Đã đăng nhập bằng:\n$email';
  }

  @override
  String get profileUnknownEmail => 'Không rõ';

  @override
  String get profileDarkMode => 'Chế độ tối';

  @override
  String get profileAvatarMode => 'Chế độ avatar';

  @override
  String get profileAvatarModeSubtitle => 'Nói với Celia toàn màn hình';

  @override
  String get profileLanguage => 'Ngôn ngữ';

  @override
  String get profileLogOutTitle => 'Đăng xuất?';

  @override
  String get profileLogOutBody => 'Bạn có chắc muốn đăng xuất không?';

  @override
  String get profileLogOut => 'Đăng xuất';

  @override
  String get profileLogOutButton => 'Đăng xuất';

  @override
  String get profileDeleteAccount => 'Xóa tài khoản';

  @override
  String get profileDeleteAccountConfirmTitle => 'Xóa tài khoản của bạn?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'Thao tác này xóa vĩnh viễn tài khoản và toàn bộ dữ liệu của bạn, bao gồm các lịch tập đã lưu, nhật ký bữa ăn và lịch sử chat. Không thể hoàn tác.';

  @override
  String get profileDeleteAccountPasswordPrompt => 'Nhập mật khẩu để xác nhận.';

  @override
  String get profileDeleteAccountPasswordLabel => 'Mật khẩu';

  @override
  String get profileDeleteAccountButton => 'Xóa tài khoản của tôi';

  @override
  String get profileFavoriteRoutines => 'Bài tập yêu thích';

  @override
  String get profileSubscription => 'Gói đăng ký';

  @override
  String get profileNutrition => 'Dinh dưỡng';

  @override
  String get profileHelpSupport => 'Trợ giúp & Hỗ trợ';

  @override
  String get profileFriend => 'Bạn bè';

  @override
  String get profileStatSaved => 'Đã lưu';

  @override
  String get profileStatStreak => 'Chuỗi ngày';

  @override
  String get profileStatWorkouts => 'Bài tập';

  @override
  String get streakDayOneStarted =>
      'Ngày 1 đã bắt đầu — hãy quay lại vào ngày mai để xây dựng chuỗi ngày của bạn.';

  @override
  String get streakRebuild =>
      'Bạn đã hoạt động hôm qua — hãy ghi lại một bữa ăn hoặc hoàn thành bài tập hôm nay để khôi phục chuỗi ngày.';

  @override
  String get streakStart =>
      'Ghi lại một bữa ăn hoặc hoàn thành bài tập để bắt đầu chuỗi ngày hoạt động.';

  @override
  String streakLongRun(int days) {
    return 'Chuỗi $days ngày! Hãy tiếp tục duy trì — Celia đang theo dõi sự đều đặn của bạn.';
  }

  @override
  String streakBothLogged(int days) {
    return 'Chuỗi $days ngày — hôm nay bạn đã ghi lại cả bài tập và dinh dưỡng.';
  }

  @override
  String streakNeedWorkout(int days) {
    return 'Chuỗi $days ngày. Một bài tập nhanh sẽ giúp bạn hoàn thiện ngày hôm nay.';
  }

  @override
  String streakNeedMeal(int days) {
    return 'Chuỗi $days ngày. Hãy ghi lại một bữa ăn để theo dõi việc nạp năng lượng.';
  }

  @override
  String streakStayActive(int days) {
    return 'Chuỗi $days ngày — hãy duy trì hoạt động hôm nay.';
  }

  @override
  String get editProfileTitle => 'Chỉnh sửa hồ sơ';

  @override
  String get editProfileName => 'Tên';

  @override
  String get editProfileFootnote =>
      'Các thay đổi sẽ được lưu vào tài khoản và hiển thị trên Trang chủ/Hồ sơ.';

  @override
  String get editProfileSaveFailed =>
      'Không thể cập nhật hồ sơ. Vui lòng thử lại.';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Ngôn ngữ thiết bị';

  @override
  String get languageSystemSubtitle =>
      'Sử dụng ngôn ngữ được cài đặt trên điện thoại của bạn';

  @override
  String get languageEnglish => 'Tiếng Anh';

  @override
  String get languageSpanish => 'Tiếng Tây Ban Nha';

  @override
  String get insightStartFuelingTitle => 'Bắt đầu nạp năng lượng hôm nay';

  @override
  String get insightStartFuelingBody =>
      'Bạn vẫn còn toàn bộ ngân sách calo. Hãy quét hoặc ghi lại bữa ăn đầu tiên để duy trì đúng kế hoạch.';

  @override
  String get insightAboveTargetTitle => 'Vượt mục tiêu hôm nay';

  @override
  String insightAboveTargetBody(int calories) {
    return 'Bạn đã vượt $calories kcal so với mục tiêu hằng ngày. Hãy ăn tối nhẹ hơn hoặc thêm một bài tập ngắn.';
  }

  @override
  String get insightLowProteinTitle => 'Lượng protein vẫn còn thấp';

  @override
  String insightLowProteinBody(int grams) {
    return 'Hôm nay bạn vẫn cần khoảng ${grams}g protein để đạt mục tiêu.';
  }

  @override
  String get insightAlmostThereTitle => 'Sắp đạt mục tiêu';

  @override
  String insightAlmostThereBody(int calories) {
    return 'Hôm nay bạn còn $calories kcal. Một bữa ăn nhẹ cân bằng sẽ rất phù hợp.';
  }

  @override
  String get insightOnTrackTitle => 'Đang đi đúng hướng hôm nay';

  @override
  String insightOnTrackBody(int calories, int grams) {
    return 'Còn $calories kcal và ${grams}g protein để đạt mục tiêu hằng ngày.';
  }

  @override
  String get insightWeeklyRhythmTitle => 'Xây dựng nhịp độ hằng tuần';

  @override
  String get insightWeeklyRhythmBody =>
      'Hãy ghi lại các bữa ăn trong suốt tuần để Celia nhận ra các xu hướng và hướng dẫn bạn tốt hơn.';

  @override
  String get insightWeeklyTrendTitle => 'Xu hướng hằng tuần';

  @override
  String insightWeeklyTrendBody(int days, int average, String direction) {
    return 'Bạn đã ghi lại bữa ăn trong $days trên 7 ngày qua, trung bình $average kcal — $direction.';
  }

  @override
  String get insightTrendOnTarget => 'gần đúng với mục tiêu hằng ngày';

  @override
  String insightTrendAbove(int delta) {
    return 'trung bình cao hơn mục tiêu $delta kcal';
  }

  @override
  String insightTrendBelow(int delta) {
    return 'trung bình thấp hơn mục tiêu $delta kcal';
  }

  @override
  String get insightsSectionTitle => 'Thông tin chuyên sâu từ Celia';

  @override
  String get bodyScanTitle => 'Quét cơ thể';

  @override
  String get bodyScanContinue => 'Tiếp tục';

  @override
  String get bodyScanDone => 'Xong';

  @override
  String get bodyScanConsentTitle => 'Trước khi quét';

  @override
  String get bodyScanConsentBody =>
      'Quét cơ thể ước tính thành phần cơ thể của bạn từ hai bức ảnh. Đây là chính xác những gì sẽ xảy ra với chúng.';

  @override
  String get bodyScanConsentPhotosTitle => 'Hai bức ảnh do bạn chụp';

  @override
  String get bodyScanConsentPhotosBody =>
      'Một ảnh chính diện với máy ảnh, một ảnh từ bên phải của bạn. Mặc quần áo ôm vừa người để đường nét cơ thể rõ ràng.';

  @override
  String get bodyScanConsentProcessingTitle => 'Được Bodygram phân tích';

  @override
  String get bodyScanConsentProcessingBody =>
      'Ảnh của bạn được gửi đến nhà cung cấp dịch vụ quét Bodygram để ước tính số đo. Chúng không được sử dụng cho mục đích nào khác.';

  @override
  String get bodyScanConsentStorageTitle =>
      'Ảnh của bạn không bao giờ được lưu trữ';

  @override
  String get bodyScanConsentStorageBody =>
      'Celia không lưu giữ ảnh. Chỉ các số đo từ lần quét được lưu vào tài khoản; khi bạn xóa tài khoản, chúng cũng bị xóa.';

  @override
  String get bodyScanConsentAgeTitle => 'Bạn phải từ 18 tuổi trở lên';

  @override
  String get bodyScanConsentAgeBody =>
      'Tính năng quét cơ thể không dành cho người dưới 18 tuổi.';

  @override
  String get bodyScanConsentAgree =>
      'Tôi hiểu và đồng ý cho ảnh của mình được phân tích';

  @override
  String get bodyScanStatsTitle => 'Xác nhận thông tin của bạn';

  @override
  String get bodyScanStatsBody =>
      'Thông tin này được đưa trực tiếp vào kết quả ước tính, vì vậy cân nặng không còn cập nhật sẽ làm sai lệch kết quả.';

  @override
  String get bodyScanStatsHeight => 'Chiều cao';

  @override
  String get bodyScanStatsWeight => 'Cân nặng';

  @override
  String get bodyScanStatsAge => 'Tuổi';

  @override
  String get bodyScanStatsSex => 'Giới tính';

  @override
  String get bodyScanStatsSexNote =>
      'Mô hình quét chỉ được xây dựng dựa trên hai nhóm tham chiếu. Hãy chọn nhóm gần với cơ thể bạn hơn; lựa chọn này ảnh hưởng đến kết quả ước tính, không ảnh hưởng đến cách Celia đối xử với bạn.';

  @override
  String get bodyScanStatsFemale => 'Nữ';

  @override
  String get bodyScanStatsMale => 'Nam';

  @override
  String get bodyScanStatsInvalid =>
      'Nhập chiều cao, cân nặng và tuổi hợp lệ. Bạn phải từ 18 tuổi trở lên để quét.';

  @override
  String get bodyScanCaptureFrontTitle => 'Đứng đối diện máy ảnh';

  @override
  String get bodyScanCaptureRightTitle =>
      'Xoay sang trái, bên phải hướng về camera';

  @override
  String get bodyScanCaptureHowTo =>
      'Đặt điện thoại cách bạn khoảng 3 m, lùi lại cho đến khi toàn thân nằm vừa trong đường viền, rồi bắt đầu hẹn giờ.';

  @override
  String get bodyScanCaptureTips =>
      'Mặc quần áo ôm vừa người, chọn phông nền đơn giản, ánh sáng tốt và đồng đều, hai tay hơi cách cơ thể.';

  @override
  String get bodyScanLevelOk => 'Phone is upright — hold still';

  @override
  String get bodyScanLevelTilt => 'Straighten the phone so it is upright';

  @override
  String get bodyScanSavingPhoto => 'Saving photo…';

  @override
  String get bodyScanPoseFront => 'Chính diện';

  @override
  String get bodyScanPoseRight => 'Bên phải';

  @override
  String get bodyScanStartTimer => 'Bắt đầu hẹn giờ';

  @override
  String get bodyScanCancelTimer => 'Hủy hẹn giờ';

  @override
  String get bodyScanRetake => 'Chụp lại';

  @override
  String get bodyScanNextPose => 'Ảnh tiếp theo';

  @override
  String get bodyScanGetResults => 'Xem kết quả';

  @override
  String get bodyScanProcessingTitle => 'Đang phân tích kết quả quét';

  @override
  String get bodyScanProcessingBody =>
      'Đang ước tính số đo của bạn. Quá trình này mất tối đa một phút.';

  @override
  String get bodyScanResultTitle => 'Kết quả quét cơ thể';

  @override
  String get bodyScanResultSubtitle =>
      'Được ước tính từ ảnh của bạn. Tốt nhất nên dùng để theo dõi xu hướng theo thời gian.';

  @override
  String get bodyScanBodyFat => 'Mỡ cơ thể';

  @override
  String get bodyScanLeanMass => 'Khối lượng nạc';

  @override
  String get bodyScanFatMass => 'Khối lượng mỡ';

  @override
  String get bodyScanWaist => 'Vòng eo';

  @override
  String get bodyScanHip => 'Vòng hông';

  @override
  String get bodyScanChest => 'Vòng ngực';

  @override
  String get bodyScanWaistToHip => 'Eo so với hông';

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
      other: 'Còn $count lượt quét trong kỳ này',
      one: 'Còn 1 lượt quét trong kỳ này',
      zero: 'Không còn lượt quét nào trong kỳ này',
    );
    return '$_temp0';
  }

  @override
  String get bodyScanEmptyTitle => 'Xem cơ thể bạn đang thay đổi như thế nào';

  @override
  String get bodyScanEmptyBody =>
      'Hai bức ảnh giúp ước tính lượng mỡ cơ thể, khối lượng nạc và các số đo chính, hiển thị trên hình vẽ cơ thể để bạn so sánh theo thời gian.';

  @override
  String get bodyScanLatestTitle => 'Lần quét mới nhất';

  @override
  String get bodyScanHistoryTitle => 'Các lần quét trước';

  @override
  String get bodyScanStartCta => 'Bắt đầu quét cơ thể';

  @override
  String get bodyScanRescanCta => 'Quét lại';

  @override
  String get bodyScanRescanHint =>
      'Thành phần cơ thể thay đổi chậm. Quét khoảng mỗi tháng một lần sẽ cho kết quả so sánh có ý nghĩa nhất.';

  @override
  String bodyScanDeltaSinceLast(String value) {
    return 'Thay đổi $value% kể từ lần quét trước';
  }

  @override
  String get bodyScanNoComposition => 'Chưa có ước tính';

  @override
  String get bodyScanSourcesTitle => 'Cách tính kết quả';

  @override
  String get bodyScanSourcesBody =>
      'Ảnh của bạn được dùng để ước tính hình dáng cơ thể, sau đó lượng mỡ cơ thể và khối lượng nạc được ước tính từ hình dạng đó cùng với chiều cao, cân nặng, tuổi và giới tính của bạn. Khối lượng nạc bao gồm tổng thể cơ bắp, nước, xương và các cơ quan, không chỉ riêng protein.';

  @override
  String get bodyScanDisclaimer =>
      'Đây là các ước tính, không phải số đo y tế. Các nghiên cứu về phương pháp này cho thấy sai số trung bình khoảng 3,5% lượng mỡ cơ thể so với lần quét DXA lâm sàng, và mức độ tương đồng khi theo dõi thay đổi thấp hơn so với một lần đo riêng lẻ. Không dùng để chẩn đoán. Hãy trao đổi với chuyên gia y tế về các quyết định liên quan đến sức khỏe.';

  @override
  String get bodyScanErrorCameraPermission =>
      'Celia cần quyền truy cập camera để quét cơ thể bạn.';

  @override
  String get bodyScanErrorNoCamera => 'Thiết bị này không có camera.';

  @override
  String get bodyScanErrorFraming =>
      'Toàn bộ cơ thể bạn cần nằm trong khung hình. Đưa điện thoại ra xa hơn và đảm bảo cả đầu lẫn bàn chân đều hiện rõ.';

  @override
  String get bodyScanErrorQuality =>
      'Ảnh quá tối hoặc quá mờ. Hãy tìm nơi có ánh sáng sáng và đồng đều hơn, đồng thời giữ yên người trong khi bộ hẹn giờ chạy.';

  @override
  String get bodyScanErrorPose =>
      'Tư thế của bạn chưa hoàn toàn đúng. Đứng thẳng, hướng mặt về phía camera, hơi dang tay khỏi thân người, sau đó xoay hẳn sang phải để chụp ảnh thứ hai.';

  @override
  String get bodyScanErrorClothing =>
      'Quần áo rộng che khuất đường viền cơ thể. Quần áo vừa vặn sẽ cho phép quét được.';

  @override
  String get bodyScanErrorPhotoUnknown =>
      'Không thể sử dụng những ảnh đó. Hãy thử lại trước phông nền đơn giản với ánh sáng tốt.';

  @override
  String get bodyScanErrorCaptureFailed =>
      'Could not save that photo. Start the timer and try again.';

  @override
  String get bodyScanErrorPhotosTooLarge =>
      'Những ảnh đó quá lớn để tải lên. Hãy thử lại.';

  @override
  String get bodyScanErrorQuota =>
      'Bạn đã sử dụng hết lượt quét trong kỳ này. Bạn có thể quét lại sau khi hạn mức được đặt lại.';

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
      'Tính năng quét cơ thể chỉ dành cho người dùng từ 18 tuổi trở lên.';

  @override
  String get bodyScanErrorStats =>
      'Kiểm tra chiều cao, cân nặng, tuổi và giới tính của bạn, rồi thử lại.';

  @override
  String get bodyScanErrorSignedIn => 'Vui lòng đăng nhập lại để quét.';

  @override
  String get bodyScanErrorUnavailable =>
      'Tính năng quét cơ thể hiện không khả dụng.';

  @override
  String get bodyScanErrorNetwork =>
      'Không thể kết nối với Celia. Hãy kiểm tra kết nối và thử lại.';

  @override
  String get bodyScanErrorServer =>
      'Đã xảy ra lỗi với lần quét của bạn. Vui lòng thử lại.';

  @override
  String get bodyScanErrorLoadHistory =>
      'Không thể tải các lần quét trước của bạn.';

  @override
  String get profileBodyScan => 'Quét cơ thể';

  @override
  String get homeBodyScan => 'Quét cơ thể';

  @override
  String get homeBodyScanSubtitle => 'Ước tính lượng mỡ cơ thể từ hai bức ảnh';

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
