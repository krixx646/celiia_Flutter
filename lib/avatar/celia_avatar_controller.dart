import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'celia_avatar_morphs.dart';
import 'celia_avatar_state.dart';

/// Dart side of the native VRoid viewer (Filament Android / SceneKit iOS).
class CeliaAvatarController {
  CeliaAvatarController({
    MethodChannel? channel,
  }) : _channel = channel ?? const MethodChannel('eu.thefit.celia/vrm_avatar');

  final MethodChannel _channel;
  CeliaAvatarState _state = CeliaAvatarState.idle;
  double _mouthOpen = 0;
  bool _ready = false;
  Map<String, double> _expressionMorphs =
      CeliaAvatarMorphs.forState(CeliaAvatarState.idle);
  Map<String, double> _speechMorphs = const {};
  bool _blinking = false;

  CeliaAvatarState get state => _state;
  bool get isReady => _ready;

  Future<void> attach() async {
    try {
      await _channel.invokeMethod<void>('attach');
      _ready = true;
    } on PlatformException catch (e) {
      debugPrint('CeliaAvatarController.attach failed: $e');
      _ready = false;
    }
  }

  Future<void> loadBundledModel() async {
    try {
      await _channel.invokeMethod<void>('loadBundledModel');
      _ready = true;
      await _pushComposedMorphs();
    } on PlatformException catch (e) {
      debugPrint('CeliaAvatarController.loadBundledModel failed: $e');
      rethrow;
    }
  }

  Future<void> setState(CeliaAvatarState state) async {
    _state = state;
    _expressionMorphs = CeliaAvatarMorphs.forState(state);
    // Drop speech weights on every state change. Lip-sync refills them while
    // speaking; otherwise expression owns the rest mouth.
    _speechMorphs = const {};
    if (!_ready) return;
    // Catches broadly on purpose: once the native view is torn down the
    // channel has no handler and throws MissingPluginException, not a
    // PlatformException, and these calls are all fire-and-forget.
    try {
      await _channel.invokeMethod<void>('setState', {'state': state.name});
      await _pushComposedMorphs();
    } catch (e) {
      debugPrint('CeliaAvatarController.setState failed: $e');
      _ready = false;
    }
  }

  /// Drive lip morphs from a 0..1 speech amplitude (TTS / mic level).
  Future<void> setSpeechAmplitude(double amplitude) async {
    _mouthOpen = amplitude.clamp(0.0, 1.0);
    await setMorphs(CeliaAvatarMorphs.fromSpeechAmplitude(_mouthOpen));
  }

  /// Applies named VRM morph weights directly (used by lip-sync visemes).
  ///
  /// Merged under [CeliaAvatarMorphs.forState] so listening/thinking face
  /// cues survive mouth updates.
  /// Switches between the head-and-shoulders crop and the whole figure.
  Future<void> setFullBody(bool fullBody) async {
    try {
      await _channel.invokeMethod<void>('setFraming', {'fullBody': fullBody});
    } catch (e) {
      debugPrint('CeliaAvatarController.setFullBody failed: $e');
    }
  }

  Future<void> setMorphs(Map<String, double> morphs) async {
    _speechMorphs = Map<String, double>.from(morphs);
    await _pushComposedMorphs();
  }

  /// Lightweight idle blink while not speaking.
  ///
  /// Merges [CeliaAvatarMorphs.eyeClose] into the current pose so a blink
  /// during listening does not clear expression or rest mouth weights.
  Future<void> blinkOnce() async {
    if (!_ready || _state == CeliaAvatarState.speaking || _blinking) return;
    _blinking = true;
    final restore = _composeMorphs()..remove(CeliaAvatarMorphs.eyeClose);
    final closed = Map<String, double>.from(restore)
      ..[CeliaAvatarMorphs.eyeClose] = 1.0;
    try {
      await _channel.invokeMethod<void>('setMorphs', {'morphs': closed});
      await Future<void>.delayed(const Duration(milliseconds: 120));
      // Recompose in case setMorphs ran during the blink window.
      _blinking = false;
      await _pushComposedMorphs();
    } catch (e) {
      debugPrint('CeliaAvatarController.blinkOnce failed: $e');
      _ready = false;
      _blinking = false;
    }
  }

  Future<void> dispose() async {
    _ready = false;
    try {
      await _channel.invokeMethod<void>('dispose');
    } catch (_) {}
  }

  Map<String, double> _composeMorphs() {
    // Speech (mouth) wins over expression on the same key.
    return <String, double>{
      ..._expressionMorphs,
      ..._speechMorphs,
    };
  }

  Future<void> _pushComposedMorphs() async {
    if (!_ready || _blinking) return;
    final morphs = _composeMorphs();
    try {
      await _channel.invokeMethod<void>('setMorphs', {'morphs': morphs});
    } catch (e) {
      debugPrint('CeliaAvatarController.setMorphs failed: $e');
      _ready = false;
    }
  }
}
