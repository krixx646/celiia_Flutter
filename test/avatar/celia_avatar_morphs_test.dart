import 'package:celia_flutter/avatar/celia_avatar_morphs.dart';
import 'package:celia_flutter/avatar/celia_avatar_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('forState returns soft non-empty poses for every state', () {
    for (final state in CeliaAvatarState.values) {
      final morphs = CeliaAvatarMorphs.forState(state);
      expect(morphs, isNotEmpty, reason: state.name);
      for (final weight in morphs.values) {
        expect(weight, inInclusiveRange(0.0, 1.0), reason: state.name);
        expect(weight, lessThan(0.5), reason: '${state.name} stays subtle');
      }
    }
  });

  test('listening and thinking use distinct cues', () {
    final listening = CeliaAvatarMorphs.forState(CeliaAvatarState.listening);
    final thinking = CeliaAvatarMorphs.forState(CeliaAvatarState.thinking);
    expect(listening.containsKey(CeliaAvatarMorphs.eyeSurprised), isTrue);
    expect(thinking.containsKey(CeliaAvatarMorphs.browSorrow), isTrue);
    expect(listening.keys.toSet(), isNot(thinking.keys.toSet()));
  });

  test('fromSpeechAmplitude scales mouth open', () {
    final closed = CeliaAvatarMorphs.fromSpeechAmplitude(0);
    final open = CeliaAvatarMorphs.fromSpeechAmplitude(1);
    expect(closed[CeliaAvatarMorphs.mouthA], 0);
    expect(open[CeliaAvatarMorphs.mouthA], 1);
  });
}
