
import 'package:test/test.dart';
import 'package:voxora_engine/voxora_engine.dart';

void main() {
  group('DTW Match Tests', () {
    test('Identical sequences should score 100%', () {
      final sequence = [0.2, 0.4, 0.6, 0.8, 0.6];

      final score = dtwMatchScore(sequence, sequence);

      expect(score, closeTo(100, 0.001));
    });

    test('Similar sequences should score high', () {
      final target = [0.2, 0.4, 0.6, 0.8, 0.6];
      final user = [0.21, 0.39, 0.61, 0.79, 0.59];

      final score = dtwMatchScore(target, user);

      expect(score, greaterThan(95));
    });

    test('Different sequences should score lower', () {
      final target = [0.1, 0.2, 0.3, 0.4, 0.5];
      final user = [0.9, 0.8, 0.7, 0.6, 0.5];

      final score = dtwMatchScore(target, user);

      expect(score, lessThan(65));
    });

    test('Empty sequences should score zero', () {
      expect(dtwMatchScore([], [0.2, 0.4]), 0);
      expect(dtwMatchScore([0.2, 0.4], []), 0);
    });

    test('Score should remain between 0 and 100', () {
      final score = dtwMatchScore(
        [0.2, 0.4, 0.6],
        [0.8, 0.6, 0.4],
      );

      expect(score, inInclusiveRange(0, 100));
    });
  });
}
