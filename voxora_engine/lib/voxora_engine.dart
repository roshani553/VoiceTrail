/// Voxora voice engine: smoothing, steadiness and pitch normalizing.
/// Pitch values are in Hz. null means silence.
library;
export 'dtw.dart';

/// Smooths pitch readings using the median of the last few values,
/// so one sudden spike does not move the trail.
class PitchSmoother {
  PitchSmoother({this.windowSize = 5});

  final int windowSize;
  final List<double> _window = [];

  /// Add a new reading. Returns the smoothed pitch, or null on silence.
  double? add(double? hz) {
    if (hz == null || hz <= 0) {
      _window.clear();
      return null;
    }
    _window.add(hz);
    if (_window.length > windowSize) _window.removeAt(0);

    final sorted = [..._window]..sort();
    final mid = sorted.length ~/ 2;
    if (sorted.length.isOdd) return sorted[mid];
    return (sorted[mid - 1] + sorted[mid]) / 2;
  }
}

/// Steadiness score from 0 to 1. 1 = very steady, 0 = very shaky.
/// Based on how much the recent pitch readings vary around their average.
double steadiness(List<double> recentHz, {double maxVariation = 0.15}) {
  if (recentHz.length < 2) return 1.0;
  final mean = recentHz.reduce((a, b) => a + b) / recentHz.length;
  if (mean <= 0) return 0.0;

  var sumSquares = 0.0;
  for (final v in recentHz) {
    sumSquares += (v - mean) * (v - mean);
  }
  final std = _sqrt(sumSquares / recentHz.length);
  final variation = std / mean;
  final score = 1.0 - (variation / maxVariation);
  return score.clamp(0.0, 1.0);
}

/// Converts a pitch in Hz to a value between 0 and 1.
/// Anything below minHz gives 0, anything above maxHz gives 1.
double normalizePitch(double hz, {double minHz = 80, double maxHz = 400}) {
  return ((hz - minHz) / (maxHz - minHz)).clamp(0.0, 1.0);
}

double _sqrt(double x) {
  if (x <= 0) return 0;
  var guess = x / 2;
  for (var i = 0; i < 30; i++) {
    guess = (guess + x / guess) / 2;
  }
  return guess;
}