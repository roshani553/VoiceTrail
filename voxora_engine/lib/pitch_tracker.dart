import 'dart:math' as math;

import 'voxora_engine.dart';

/// Result of looking at one short piece of audio.
class PitchReading {
  const PitchReading({
    required this.hz,
    required this.volume,
    required this.confidence,
  });

  /// Pitch in Hz, or null when silent or unclear.
  final double? hz;

  /// Raw loudness (RMS) between 0 and 1.
  final double volume;

  /// How clear the pitch is, between 0 and 1.
  final double confidence;
}

/// Converts raw PCM16 little-endian bytes into samples between -1 and 1.
List<double> pcm16BytesToSamples(List<int> bytes) {
  final count = bytes.length ~/ 2;
  final out = List<double>.filled(count, 0.0);
  for (var i = 0; i < count; i++) {
    var v = (bytes[2 * i] & 0xFF) | ((bytes[2 * i + 1] & 0xFF) << 8);
    if (v >= 32768) v -= 65536;
    out[i] = v / 32768.0;
  }
  return out;
}

/// Finds the pitch of a short audio window using autocorrelation.
/// Needs at least 2 * (sampleRate / minHz) samples (400 at 16 kHz).
PitchReading detectPitch(
  List<double> samples, {
  int sampleRate = 16000,
  double minHz = 80,
  double maxHz = 400,
  double silenceRms = 0.01,
  double minConfidence = 0.5,
}) {
  final n = samples.length;

  var sumSquares = 0.0;
  for (final s in samples) {
    sumSquares += s * s;
  }
  final rms = n == 0 ? 0.0 : math.sqrt(sumSquares / n);

  final minLag = (sampleRate / maxHz).floor();
  final maxLag = (sampleRate / minHz).ceil();

  if (rms < silenceRms || n < maxLag * 2) {
    return PitchReading(hz: null, volume: rms, confidence: 0);
  }

  // How well the wave matches a copy of itself shifted by `lag` samples.
  final corr = List<double>.filled(maxLag + 2, 0.0);
  for (var lag = minLag - 1; lag <= maxLag + 1; lag++) {
    var dot = 0.0;
    var e1 = 0.0;
    var e2 = 0.0;
    for (var i = 0; i + lag < n; i++) {
      final a = samples[i];
      final b = samples[i + lag];
      dot += a * b;
      e1 += a * a;
      e2 += b * b;
    }
    final denom = math.sqrt(e1 * e2);
    corr[lag] = denom == 0 ? 0.0 : dot / denom;
  }

  var best = 0.0;
  for (var lag = minLag; lag <= maxLag; lag++) {
    if (corr[lag] > best) best = corr[lag];
  }
  if (best < minConfidence) {
    return PitchReading(hz: null, volume: rms, confidence: best);
  }

  // Take the first strong peak, so we do not pick double the period.
  var chosen = -1;
  for (var lag = minLag; lag <= maxLag; lag++) {
    final isPeak = corr[lag] >= corr[lag - 1] && corr[lag] >= corr[lag + 1];
    if (isPeak && corr[lag] >= 0.9 * best) {
      chosen = lag;
      break;
    }
  }
  if (chosen < 0) {
    return PitchReading(hz: null, volume: rms, confidence: best);
  }

  // Refine between samples using a parabola through the 3 nearest points.
  final y0 = corr[chosen - 1];
  final y1 = corr[chosen];
  final y2 = corr[chosen + 1];
  final curve = y0 - 2 * y1 + y2;
  final shift = curve == 0 ? 0.0 : 0.5 * (y0 - y2) / curve;

  return PitchReading(
    hz: sampleRate / (chosen + shift),
    volume: rms,
    confidence: best.clamp(0.0, 1.0),
  );
}

/// Everything the app needs for one moment of voice.
class VoiceFrame {
  const VoiceFrame({
    required this.pitchHz,
    required this.normalizedPitch,
    required this.volume,
    required this.steadiness,
    required this.confidence,
  });

  /// Smoothed pitch in Hz, null when silent.
  final double? pitchHz;

  /// Pitch mapped to 0..1 (0 when silent). Use for trail height and color.
  final double normalizedPitch;

  /// Loudness from 0 to 1.
  final double volume;

  /// 0 to 1, 1 = very steady. 0 when silent.
  final double steadiness;

  /// How clear the pitch is, 0 to 1.
  final double confidence;
}

/// Feed it microphone chunks (PCM16 bytes) and get a [VoiceFrame] back.
class PitchTracker {
  PitchTracker({
    this.sampleRate = 16000,
    this.windowSize = 1024,
    this.historySize = 20,
  });

  final int sampleRate;
  final int windowSize;
  final int historySize;

  final PitchSmoother _smoother = PitchSmoother();
  final List<double> _buffer = [];
  final List<double> _history = [];

  VoiceFrame push(List<int> pcm16Bytes) {
    _buffer.addAll(pcm16BytesToSamples(pcm16Bytes));
    if (_buffer.length > windowSize) {
      _buffer.removeRange(0, _buffer.length - windowSize);
    }

    final reading = detectPitch(_buffer, sampleRate: sampleRate);
    final smoothed = _smoother.add(reading.hz);

    if (smoothed == null) {
      _history.clear();
    } else {
      _history.add(smoothed);
      if (_history.length > historySize) _history.removeAt(0);
    }

    return VoiceFrame(
      pitchHz: smoothed,
      normalizedPitch: smoothed == null ? 0.0 : normalizePitch(smoothed),
      // Speech RMS is small, so scale it up. Tune this on a real mic.
      volume: (reading.volume * 4).clamp(0.0, 1.0),
      steadiness: smoothed == null ? 0.0 : steadiness(_history),
      confidence: reading.confidence,
    );
  }

  void reset() {
    _buffer.clear();
    _history.clear();
    _smoother.add(null);
  }
}