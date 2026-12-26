import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../avatar/avatar_action_dispatcher.dart';
import '../../avatar/celia_avatar_controller.dart';
import '../../avatar/celia_avatar_state.dart';
import '../../avatar/celia_avatar_view.dart';
import '../../avatar/celia_lip_sync.dart';
import '../../config/env.dart';
import '../../l10n/app_localizations.dart';
import '../../models/celia_chat_message.dart';
import '../../providers/auth_provider.dart';
import '../../providers/avatar_mode_provider.dart';
import '../../providers/avatar_session_provider.dart';
import '../../providers/chat_provider.dart' show buildUserState;
import '../../providers/nutrition_profile_provider.dart';
import '../../services/chat_stt_service.dart';
import '../../services/chat_tts_service.dart';
import '../../utils/spoken_name.dart';

/// Full-screen, voice-only Avatar Mode shell.
///
/// Replaces the tab shell when [AvatarModeProvider.isEnabled]. Owns a nested
/// [Navigator] so Celia's app-control tools push real screens on top of her
/// and return here when they pop.
class AvatarModeShell extends StatefulWidget {
  const AvatarModeShell({super.key});

  @override
  State<AvatarModeShell> createState() => _AvatarModeShellState();
}

class _AvatarModeShellState extends State<AvatarModeShell> {
  final _navKey = GlobalKey<NavigatorState>();
  late final AvatarActionDispatcher _dispatcher;

  @override
  void initState() {
    super.initState();
    _dispatcher = AvatarActionDispatcher(_navKey);
    unawaited(WakelockPlus.enable());
  }

  @override
  void dispose() {
    unawaited(WakelockPlus.disable());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: _navKey,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => _AvatarHome(
            dispatcher: _dispatcher,
          ),
        );
      },
    );
  }
}

class _AvatarHome extends StatefulWidget {
  const _AvatarHome({required this.dispatcher});

  final AvatarActionDispatcher dispatcher;

  @override
  State<_AvatarHome> createState() => _AvatarHomeState();
}

class _AvatarHomeState extends State<_AvatarHome> {
  final _avatar = CeliaAvatarController();
  final _stt = ChatSttService();
  final _tts = ChatTtsService();
  late final CeliaLipSync _lipSync;
  late final AvatarSessionProvider _session;

  CeliaAvatarState _state = CeliaAvatarState.idle;
  bool _micPressed = false;
  int? _activeMicPointer;
  bool _listening = false;
  bool _transcribing = false;
  bool _fullBody = false;
  bool _speaking = false;
  bool _awaitingTts = false;
  String _partial = '';
  String _caption = '';
  Timer? _blinkTimer;

  @override
  void initState() {
    super.initState();
    _session = AvatarSessionProvider();
    _lipSync = CeliaLipSync(onMorphs: _avatar.setMorphs);
    _tts.onWord = (word) => _lipSync.speakWord(word);
    _tts.onSpeechStart = _onSpeechStart;
    _tts.onSpeechEnd = _onSpeechEnd;
    _scheduleNextBlink();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _publishUserState();
      final locale = Localizations.localeOf(context).toLanguageTag();
      unawaited(_greetOnOpen(locale: locale, greeting: _openingGreeting()));
    });
  }

  Future<void> _greetOnOpen({
    required String locale,
    required String greeting,
  }) async {
    await _tts.warmUp(localeName: locale);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted ||
        !Env.enableChatVoice ||
        _micPressed ||
        _listening ||
        _transcribing ||
        _session.isStreaming) {
      return;
    }
    await _speakOut(greeting);
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    _lipSync.dispose();
    _tts.onWord = null;
    _tts.onSpeechStart = null;
    _tts.onSpeechEnd = null;
    unawaited(_tts.dispose());
    _stt.dispose();
    unawaited(_avatar.dispose());
    _session.dispose();
    super.dispose();
  }

  /// Natural-looking idle blinks every ~3–7s (skips while speaking).
  void _scheduleNextBlink() {
    _blinkTimer?.cancel();
    final delaySec = 3.0 + math.Random().nextDouble() * 4.0;
    _blinkTimer = Timer(Duration(milliseconds: (delaySec * 1000).round()), () {
      if (!mounted) return;
      if (_state != CeliaAvatarState.speaking) {
        unawaited(_avatar.blinkOnce());
      }
      _scheduleNextBlink();
    });
  }

  String _openingGreeting() {
    final l10n = AppLocalizations.of(context);
    final user = context.read<AuthProvider>().uiState.currentUser;
    final name = spokenFirstName(user?.displayName);
    if (name == null) return l10n.avatarModeGreeting;
    return l10n.avatarModeGreetingNamed(name);
  }

  void _publishUserState() {
    final user = context.read<AuthProvider>().uiState.currentUser;
    final name = user?.displayName?.trim();
    _session.setUserState(
      buildUserState(
        displayName: name != null && name.isNotEmpty
            ? name
            : user?.email?.split('@').first,
        profile: context.read<NutritionProfileProvider>().profile,
      ),
    );
  }

  Future<void> _setState(CeliaAvatarState next) async {
    if (_state == next) return;
    if (mounted) setState(() => _state = next);
    await _avatar.setState(next);
  }

  void _syncState({required bool streaming}) {
    final next = _listening
        ? CeliaAvatarState.listening
        : _speaking
            ? CeliaAvatarState.speaking
            : (streaming || _transcribing || _awaitingTts)
                ? CeliaAvatarState.thinking
                : CeliaAvatarState.idle;
    unawaited(_setState(next));
  }

  void _onSpeechStart() {
    if (!mounted) return;
    setState(() {
      _awaitingTts = false;
      _speaking = true;
    });
    _syncState(streaming: false);
  }

  void _onSpeechEnd() {
    if (!mounted) return;
    _lipSync.close();
    setState(() {
      _speaking = false;
      _awaitingTts = false;
    });
    _syncState(streaming: _session.isStreaming);
  }

  /// Barge-in: stop her voice immediately when the user grabs the mic.
  Future<void> _stopSpeaking() async {
    await _tts.stop();
    if (!mounted) return;
    _lipSync.close();
    setState(() {
      _speaking = false;
      _awaitingTts = false;
    });
    _syncState(streaming: _session.isStreaming);
  }

  Future<void> _onMicDown() async {
    if (!Env.enableChatVoice || _transcribing) return;
    _micPressed = true;
    HapticFeedback.lightImpact();
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    await _stopSpeaking();
    if (!mounted || !_micPressed) return;

    final ready = await _stt.ensureReady();
    if (!mounted || !_micPressed) return;
    if (!ready) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.chatSpeechUnavailable)),
      );
      return;
    }

    final locale = Localizations.localeOf(context);
    final localeId = locale.countryCode == null || locale.countryCode!.isEmpty
        ? locale.languageCode
        : '${locale.languageCode}_${locale.countryCode}';

    unawaited(_stt.prefetchAuthToken());
    unawaited(_tts.prefetchAuthToken());

    final started = await _stt.start(
      localeId: localeId,
      onPartial: (text) {
        if (!mounted) return;
        setState(() => _partial = text);
      },
    );
    if (!mounted) return;
    if (!_micPressed) {
      await _stt.cancel();
      return;
    }
    if (!started) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.chatMicDenied)));
      return;
    }
    setState(() {
      _listening = true;
      _partial = '';
    });
    _syncState(streaming: false);
  }

  Future<void> _onMicUp() async {
    _micPressed = false;
    if (!_listening) return;
    setState(() {
      _listening = false;
      _transcribing = true;
    });
    _syncState(streaming: false);

    final transcript = await _stt.stop();
    if (!mounted) return;

    final text = transcript.trim().isNotEmpty
        ? transcript.trim()
        : _partial.trim();
    setState(() {
      _transcribing = false;
      _partial = '';
    });
    if (text.isEmpty) {
      _syncState(streaming: _session.isStreaming);
      final l10n = AppLocalizations.of(context);
      final message = _stt.lastFailure != null
          ? l10n.chatVoiceFailed
          : l10n.chatVoiceEmpty;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
      return;
    }
    await _send(text);
  }

  /// Keep Celia talking so long tool/approval waits never feel mute.
  Future<void> _speakOut(String text) async {
    final cleaned = text.trim();
    if (!mounted || cleaned.isEmpty) return;
    setState(() {
      _caption = cleaned;
      _speaking = false;
      _awaitingTts = true;
    });
    _syncState(streaming: false);
    final locale = Localizations.localeOf(context).toLanguageTag();
    await _tts.prefetchAuthToken(forceRefresh: false);
    await _tts.speak(cleaned, localeName: locale);
  }

  String _workingBridgeLine(String languageCode) {
    return switch (languageCode) {
      'es' => 'Perfecto, lo preparo un momento.',
      'fr' => "Parfait, je m'en occupe tout de suite.",
      'de' => 'Alles klar, ich richte das kurz ein.',
      'pt' => 'Perfeito, só um momento.',
      'it' => 'Perfetto, ci penso io un attimo.',
      'nl' => 'Prima, ik regel het even.',
      'pl' => 'Jasne, zaraz to ustawię.',
      'ru' => 'Отлично, сейчас всё настрою.',
      'tr' => 'Tamam, hemen ayarlıyorum.',
      'vi' => 'Được, mình chuẩn bị ngay.',
      'th' => 'ได้เลย เดี๋ยวจัดให้',
      'zh' => '好的，我马上安排。',
      'ja' => '了解、すぐ用意します。',
      'ko' => '좋아요, 바로 준비할게요.',
      'hi' => 'ठीक है, मैं अभी सेट करती हूँ।',
      'ar' => 'حسناً، لحظة واحدةً.',
      _ => 'Got it — one second while I set that up.',
    };
  }

  Future<void> _send(String text) async {
    _publishUserState();
    setState(() => _caption = '');
    _syncState(streaming: true);
    await _session.sendMessage(text);
    if (!mounted) return;

    final actions = _session.takePendingActions();
    if (actions.isNotEmpty) {
      unawaited(widget.dispatcher.dispatchAll(actions));
    }

    final approval = _session.pendingApproval;
    if (approval != null && approval.approvalId != null) {
      final l10n = AppLocalizations.of(context);
      final ask = _session.lastAssistantText.trim().isNotEmpty
          ? _session.lastAssistantText.trim()
          : l10n.avatarModeConfirmBody;
      // Speak the ask so the confirm sheet is not a silent stare-down.
      await _speakOut(ask);
      if (!mounted) return;
      await _promptApproval(approval);
      return;
    }

    final reply = _session.lastAssistantText;
    if (reply.isNotEmpty) {
      await _speakOut(reply);
    } else {
      _syncState(streaming: false);
    }
  }

  Future<void> _promptApproval(ChatToolCall approval) async {
    final l10n = AppLocalizations.of(context);
    final approvalId = approval.approvalId;
    if (approvalId == null) return;
    final approved = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: const Color(0xFF73859E),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.avatarModeConfirmTitle,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.avatarModeConfirmBody,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(l10n.actionCancel),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(l10n.avatarModeConfirmYes),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    if (!mounted || approved == null) return;

    if (approved) {
      final lang = Localizations.localeOf(context).languageCode;
      // Fill the silent gap while the agent finishes the tool turn.
      unawaited(_speakOut(_workingBridgeLine(lang)));
    }

    await _session.respondToApproval(
      approvalId: approvalId,
      approved: approved,
    );
    if (!mounted) return;
    await _tts.stop();
    if (!mounted) return;

    final actions = _session.takePendingActions();
    if (actions.isNotEmpty) {
      unawaited(widget.dispatcher.dispatchAll(actions));
    }
    final reply = _session.lastAssistantText;
    if (reply.isNotEmpty) {
      await _speakOut(reply);
    } else {
      _syncState(streaming: false);
    }
  }

  Future<void> _exitAvatarMode() async {
    await _stopSpeaking();
    await _stt.cancel();
    if (!mounted) return;
    await context.read<AvatarModeProvider>().setEnabled(false);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _session,
      builder: (context, _) => _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final helping = switch (_session.specialist) {
      'patricia' => l10n.specialistPatriciaHelping,
      'carlos' => l10n.specialistCarlosHelping,
      _ => null,
    };
    final status = _listening
        ? l10n.chatListening
        : _speaking
            ? l10n.avatarModeSpeaking
            : (_session.isStreaming || _transcribing || _awaitingTts)
                ? (helping ?? l10n.avatarModeThinking)
                : l10n.avatarModeReady;

    return Scaffold(
      backgroundColor: const Color(0xFF73859E),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Env.enableVrmAvatar
              ? CeliaAvatarView(controller: _avatar)
              : const Center(
                  child: Icon(
                    Icons.face_retouching_natural,
                    size: 96,
                    color: Colors.black26,
                  ),
                ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      TextButton.icon(
                        onPressed: _exitAvatarMode,
                        icon: const Icon(Icons.close, color: Colors.black87),
                        label: Text(
                          l10n.avatarModeExit,
                          style: const TextStyle(color: Colors.black87),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: _fullBody ? 'Close-up' : 'Full body',
                        icon: Icon(
                          _fullBody ? Icons.zoom_in : Icons.accessibility_new,
                          color: Colors.black87,
                        ),
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          setState(() => _fullBody = !_fullBody);
                          unawaited(_avatar.setFullBody(_fullBody));
                        },
                      ),
                      Text(
                        status,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                  ),
                ),
                const Spacer(),
                if (_partial.isNotEmpty || _caption.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                    child: Text(
                      _partial.isNotEmpty ? _partial : _caption,
                      textAlign: TextAlign.center,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _partial.isNotEmpty
                            ? Colors.black87
                            : Colors.black54,
                        fontSize: 16,
                        height: 1.35,
                      ),
                    ),
                  ),
                if (_session.error != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      _session.error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
                  child: Center(
                    child: Listener(
                      behavior: HitTestBehavior.opaque,
                      onPointerDown: (event) {
                        if (_activeMicPointer != null) return;
                        _activeMicPointer = event.pointer;
                        unawaited(_onMicDown());
                      },
                      onPointerUp: (event) {
                        if (_activeMicPointer != event.pointer) return;
                        _activeMicPointer = null;
                        unawaited(_onMicUp());
                      },
                      onPointerCancel: (event) {
                        if (_activeMicPointer != event.pointer) return;
                        _activeMicPointer = null;
                        unawaited(_onMicUp());
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: _listening ? 88 : 76,
                        height: _listening ? 88 : 76,
                        decoration: BoxDecoration(
                          color: _listening
                              ? const Color(0xFFFF6F00)
                              : const Color(0xFFF57C00),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFF57C00)
                                  .withValues(alpha: _listening ? 0.45 : 0.25),
                              blurRadius: _listening ? 24 : 12,
                              spreadRadius: _listening ? 4 : 0,
                            ),
                          ],
                        ),
                        child: Icon(
                          _listening ? Icons.mic : Icons.mic_none,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  l10n.avatarModeHoldToTalk,
                  style: const TextStyle(color: Colors.black45, fontSize: 13),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
