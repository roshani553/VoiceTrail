import 'dart:math' as math;

import 'package:test/test.dart';
import 'package:voxora_engine/pitch_tracker.dart';

List<double> sine(double hz, {int n = 1024, int sr = 16000, double amp = 0.5}) {
  return List.generate(n, (i) => amp * math.sin(2 * math.pi * hz * i / sr));
}

List<int> sineBytes(double hz, int samples, {int offset = 0, int sr = 16000}) {
  final bytes = <int>[];
  for (var i = 0; i < samples; i++) {
    final v = (0.5 * 32767 * math.sin(2 * math.pi * hz * (i + offset) / sr))
        .round();
    final u = v < 0 ? v + 65536 : v;
    bytes
      ..add(u & 0xFF)
      ..add((u >> 8) & 0xFF);
  }
  return bytes;
}

void main() {
  test('pcm16 bytes become samples between -1 and 1', () {
    final samples = pcm16BytesToSamples([0x00, 0x40, 0x00, 0x80]);
    expect(samples[0], closeTo(0.5, 0.0001));
    expect(samples[1], closeTo(-1.0, 0.0001));
  });

  group('detectPitch', () {
    test('finds 200 Hz', () {
      expect(detectPitch(sine(200)).hz, closeTo(200, 2));
    });

    test('finds 300 Hz', () {
      expect(detectPitch(sine(300)).hz, closeTo(300, 2));
    });

    test('silence gives null', () {
      expect(detectPitch(List.filled(1024, 0.0)).hz, isNull);
    });

    test('very quiet sound gives null', () {
      expect(detectPitch(sine(200, amp: 0.005)).hz, isNull);
    });

    test('random noise gives null', () {
      final random = math.Random(1);
      final noise = List.generate(1024, (_) => random.nextDouble() * 0.6 - 0.3);
      expect(detectPitch(noise).hz, isNull);
    });
  });

  group('PitchTracker', () {
    test('steady 200 Hz voice gives pitch and high steadiness', () {
      final tracker = PitchTracker();
      VoiceFrame? last;
      for (var i = 0; i < 10; i++) {
        last = tracker.push(sineBytes(200, 160, offset: i * 160));
      }
      expect(last!.pitchHz, closeTo(200, 3));
      expect(last.steadiness, greaterThan(0.9));
      expect(last.volume, greaterThan(0.1));
    });

    test('silence gives null pitch and zero steadiness', () {
      final tracker = PitchTracker();
      final frame = tracker.push(List<int>.filled(640, 0));
      expect(frame.pitchHz, isNull);
      expect(frame.steadiness, 0.0);
    });
  });
}