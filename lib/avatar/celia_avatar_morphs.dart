import 'celia_avatar_state.dart';

/// VRoid Face morph target names from [Celia.vrm].
///
/// Filament loads these as standard glTF morph targets on the Face mesh.
/// Lip-sync drives the vowel shapes; idle blink uses [eyeClose].
abstract final class CeliaAvatarMorphs {
  static const mouthA = 'Fcl_MTH_A';
  static const mouthI = 'Fcl_MTH_I';
  static const mouthU = 'Fcl_MTH_U';
  static const mouthE = 'Fcl_MTH_E';
  static const mouthO = 'Fcl_MTH_O';
  static const mouthClose = 'Fcl_MTH_Close';
  static const eyeClose = 'Fcl_EYE_Close';
  static const eyeSurprised = 'Fcl_EYE_Surprised';
  static const browJoy = 'Fcl_BRW_Joy';
  static const browSorrow = 'Fcl_BRW_Sorrow';
  static const joy = 'Fcl_ALL_Joy';
  static const fun = 'Fcl_ALL_Fun';
  static const sorrow = 'Fcl_ALL_Sorrow';

  /// Soft face pose for a visual state (no mouth vowels — lip-sync owns those).
  ///
  /// Weights stay low so VRoid shapes read as attentive / thoughtful, not
  /// cartoon extremes.
  static Map<String, double> forState(CeliaAvatarState state) {
    switch (state) {
      case CeliaAvatarState.idle:
        return {
          mouthClose: 0.25,
        };
      case CeliaAvatarState.listening:
        return {
          mouthClose: 0.2,
          eyeSurprised: 0.18,
          browJoy: 0.12,
          fun: 0.08,
        };
      case CeliaAvatarState.thinking:
        return {
          mouthClose: 0.35,
          browSorrow: 0.22,
          sorrow: 0.1,
        };
      case CeliaAvatarState.speaking:
        return {
          joy: 0.12,
          browJoy: 0.08,
        };
    }
  }

  /// Simple amplitude → open-mouth mapping for TTS-driven lip sync V1.
  ///
  /// Returns a map of morph name → weight in 0..1.
  static Map<String, double> fromSpeechAmplitude(double amplitude) {
    final open = amplitude.clamp(0.0, 1.0);
    return {
      mouthA: open,
      mouthClose: (1.0 - open) * 0.35,
    };
  }
}
