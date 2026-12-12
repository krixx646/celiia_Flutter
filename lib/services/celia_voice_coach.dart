import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

import '../l10n/app_localizations.dart';
import '../models/workout_session.dart';
import 'workout_coach.dart';
import 'workout_tts_service.dart';

/// Celia speaks workout cues with Gemini Sulafat via [WorkoutTtsService].
///
/// Clips are fetched once and cached on disk so counts stay snappy after
/// warm-up. On-device [FlutterTts] is only a last-resort offline fallback.
///
/// Haptics still fire so a silent tablet (volume zero / TTS missing) does not
/// leave the user without feedback. Speech mixes with the muted demo video so
/// Exclusive audio focus does not freeze the clip.
class CeliaVoiceCoach implements WorkoutCoach {
  CeliaVoiceCoach({
    required AppLocalizations l10n,
    HapticCoach? haptics,
    WorkoutTtsService? cloudTts,
    AudioPlayer? player,
    FlutterTts? fallbackTts,
  }) : _l10n = l10n,
       _haptics = haptics ?? HapticCoach(),
       _cloudTts = cloudTts ?? WorkoutTtsService(),
       _player = player ?? AudioPlayer(handleAudioSessionActivation: false),
       _fallbackTts = fallbackTts ?? FlutterTts();

  final AppLocalizations _l10n;
  final HapticCoach _haptics;
  final WorkoutTtsService _cloudTts;
  final AudioPlayer _player;
  final FlutterTts _fallbackTts;

  final Queue<_SpeakJob> _queue = Queue<_SpeakJob>();
  bool _draining = false;
  bool _stopped = false;
  bool _fallbackReady = false;
  int _generation = 0;

  /// Prefetch Gemini clips + auth so the first "Get ready" is not waiting on
  /// the network mid-set.
  Future<void> warmUp() async {
    final locale = _l10n.localeName;
    final lines = <String>[
      for (var i = 3; i >= 1; i--) _l10n.coachCountdown(i),
      for (var i = 1; i <= 10; i++) _l10n.coachRep(i),
      _l10n.coachRestShort,
      _l10n.coachComplete,
      _l10n.coachCountdown(5),
      _l10n.coachCountdown(4),
      for (var i = 11; i <= 20; i++) _l10n.coachRep(i),
    ];
    try {
      await _cloudTts.prefetch(lines.toSet(), locale: locale);
    } catch (e) {
      debugPrint('CeliaVoiceCoach: cloud prefetch failed: $e');
    }
    // Warm fallback engine in the background in case we go offline mid-set.
    unawaited(_ensureFallbackEngine());
  }

  /// Prefetch phase-transition lines for the active [WorkoutPlan] in order.
  Future<void> prefetchPlan(WorkoutPlan plan) async {
    final lines = <String>[
      for (final phase in plan.phases) _phaseLine(phase),
    ];
    try {
      await _cloudTts.prefetch(lines.toSet(), locale: _l10n.localeName);
    } catch (e) {
      debugPrint('CeliaVoiceCoach: plan prefetch failed: $e');
    }
  }

  String _phaseLine(WorkoutPhase phase) {
    return switch (phase.kind) {
      WorkoutPhaseKind.getReady => _l10n.coachGetReady(phase.step.title),
      WorkoutPhaseKind.work => phase.isCounted
          ? _l10n.coachStartReps(phase.reps!)
          : _l10n.coachStartHold(phase.duration.inSeconds),
      WorkoutPhaseKind.rest =>
        (phase.nextLabel != null && phase.nextLabel!.trim().isNotEmpty)
            ? _l10n.coachRest(phase.nextLabel!.trim())
            : _l10n.coachRestShort,
    };
  }

  Future<void> _ensureFallbackEngine() async {
    if (_fallbackReady) return;
    try {
      await _fallbackTts.awaitSpeakCompletion(true);
      await _fallbackTts.setVolume(1.0);
      await _fallbackTts.setSpeechRate(Platform.isIOS ? 0.52 : 0.55);
      await _fallbackTts.setPitch(1.0);

      final locale = _ttsLocale(_l10n.localeName);
      final langResult = await _fallbackTts.setLanguage(locale);
      if (langResult == 0 || langResult == false) {
        await _fallbackTts.setLanguage('en-US');
      }

      if (Platform.isIOS) {
        await _fallbackTts.setIosAudioCategory(
          IosTextToSpeechAudioCategory.playback,
          [
            IosTextToSpeechAudioCategoryOptions.allowBluetooth,
            IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
            IosTextToSpeechAudioCategoryOptions.mixWithOthers,
            IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
          ],
          IosTextToSpeechAudioMode.voicePrompt,
        );
      } else if (Platform.isAndroid) {
        await _fallbackTts.setAudioAttributesForNavigation();
      }

      _fallbackReady = true;
    } catch (e) {
      debugPrint('CeliaVoiceCoach: fallback TTS init failed: $e');
    }
  }

  /// Map app locale codes (`es`, `zh`, `pt`) to TTS BCP-47 tags.
  static String _ttsLocale(String localeName) {
    final raw = localeName.trim().replaceAll('_', '-');
    if (raw.isEmpty) return 'en-US';
    final parts = raw.split('-');
    final lang = parts.first.toLowerCase();
    if (parts.length >= 2) {
      return '$lang-${parts[1].toUpperCase()}';
    }
    return switch (lang) {
      'en' => 'en-US',
      'es' => 'es-ES',
      'zh' => 'zh-CN',
      'hi' => 'hi-IN',
      'ar' => 'ar-SA',
      'fr' => 'fr-FR',
      'pt' => 'pt-BR',
      'ru' => 'ru-RU',
      'ja' => 'ja-JP',
      'de' => 'de-DE',
      'ko' => 'ko-KR',
      'it' => 'it-IT',
      'tr' => 'tr-TR',
      'id' => 'id-ID',
      'vi' => 'vi-VN',
      'th' => 'th-TH',
      'pl' => 'pl-PL',
      'nl' => 'nl-NL',
      _ => 'en-US',
    };
  }

  @override
  void onPhaseStart(WorkoutPhase phase) {
    _haptics.onPhaseStart(phase);
    _enqueue(_phaseLine(phase), interrupt: true);
  }

  @override
  void onRep(int rep, int total) {
    _haptics.onRep(rep, total);
    // Interrupt so a late "two" never blocks the current "three".
    _enqueue(_l10n.coachRep(rep), interrupt: true);
  }

  @override
  void onFinalSeconds(int secondsRemaining) {
    _haptics.onFinalSeconds(secondsRemaining);
    _enqueue(_l10n.coachCountdown(secondsRemaining), interrupt: true);
  }

  @override
  void onComplete() {
    _haptics.onComplete();
    _enqueue(_l10n.coachComplete, interrupt: true);
  }

  @override
  void stop() {
    _stopped = true;
    _generation++;
    _queue.clear();
    unawaited(_stopPlayback());
  }

  /// Resume speaking after a pause. Does not replay what was cancelled.
  void resume() {
    _stopped = false;
  }

  Future<void> _stopPlayback() async {
    try {
      if (_player.playing) await _player.stop();
    } catch (_) {}
    if (_fallbackReady) {
      try {
        await _fallbackTts.stop();
      } catch (_) {}
    }
  }

  void _enqueue(String text, {bool interrupt = false}) {
    if (_stopped) return;
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    if (interrupt) {
      _generation++;
      _queue.clear();
      unawaited(_stopPlayback());
    }

    _queue.add(_SpeakJob(trimmed, _generation));
    unawaited(_drain());
  }

  Future<void> _drain() async {
    if (_draining) return;
    _draining = true;
    try {
      while (_queue.isNotEmpty && !_stopped) {
        final job = _queue.removeFirst();
        if (job.generation != _generation) continue;
        try {
          final spokeCloud = await _speakCloud(job);
          if (spokeCloud || job.generation != _generation) continue;
          await _speakFallback(job);
        } catch (e) {
          debugPrint('CeliaVoiceCoach: speak failed for "${job.text}": $e');
        }
      }
    } finally {
      _draining = false;
      if (_queue.isNotEmpty && !_stopped) unawaited(_drain());
    }
  }

  Future<bool> _speakCloud(_SpeakJob job) async {
    final path = await _cloudTts.speakFile(
      job.text,
      locale: _l10n.localeName,
    );
    if (path == null || job.generation != _generation) return path != null;

    try {
      final duration = await _player.setFilePath(path);
      if (job.generation != _generation) return true;

      final completed = Completer<void>();
      late final StreamSubscription<PlayerState> sub;
      sub = _player.playerStateStream.listen(
        (state) {
          if (state.processingState == ProcessingState.completed &&
              !completed.isCompleted) {
            completed.complete();
          }
        },
        onError: (_) {
          if (!completed.isCompleted) completed.complete();
        },
      );

      try {
        await _player.play();
        if (!completed.isCompleted && job.generation == _generation) {
          final wait = (duration ?? const Duration(seconds: 2)) +
              const Duration(seconds: 2);
          await completed.future.timeout(wait, onTimeout: () {});
        }
      } finally {
        await sub.cancel();
      }
      return true;
    } catch (e) {
      debugPrint('CeliaVoiceCoach: cloud playback failed: $e');
      return false;
    }
  }

  Future<void> _speakFallback(_SpeakJob job) async {
    await _ensureFallbackEngine();
    if (!_fallbackReady || job.generation != _generation) return;
    try {
      final result = await _fallbackTts.speak(job.text);
      if (result != 1) {
        debugPrint(
          'CeliaVoiceCoach: fallback speak returned $result for "${job.text}"',
        );
      }
    } catch (e) {
      debugPrint('CeliaVoiceCoach: fallback speak failed for "${job.text}": $e');
    }
  }

  Future<void> dispose() async {
    stop();
    try {
      await _player.dispose();
    } catch (_) {}
    _cloudTts.dispose();
  }
}

class _SpeakJob {
  const _SpeakJob(this.text, this.generation);
  final String text;
  final int generation;
}
