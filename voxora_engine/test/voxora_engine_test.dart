import 'package:test/test.dart';
import 'package:voxora_engine/voxora_engine.dart';

void main() {
  group('PitchSmoother', () {
    test('ignores a sudden spike', () {
      final smoother = PitchSmoother();
      double? last;
      for (final hz in [200.0, 205.0, 400.0, 210.0, 208.0]) {
        last = smoother.add(hz);
      }
      expect(last, 208.0);
    });

    test('returns null on silence', () {
      final smoother = PitchSmoother();
      smoother.add(200);
      expect(smoother.add(null), isNull);
    });
  });

  group('steadiness', () {
    test('steady voice scores high', () {
      expect(steadiness([200, 201, 200, 199]), greaterThan(0.9));
    });

    test('shaky voice scores low', () {
      expect(steadiness([200, 260, 180, 240]), lessThan(0.3));
    });
  });

  group('normalizePitch', () {
    test('maps range to 0..1', () {
      expect(normalizePitch(80), 0.0);
      expect(normalizePitch(400), 1.0);
      expect(normalizePitch(240), closeTo(0.5, 0.001));
    });

    test('clamps values outside the range', () {
      expect(normalizePitch(10), 0.0);
      expect(normalizePitch(1000), 1.0);
    });
  });
}