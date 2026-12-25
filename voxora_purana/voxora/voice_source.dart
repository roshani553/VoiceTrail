import 'dart:math' as math;

/// All values are 0..1.
class VoiceFrame {
  const VoiceFrame(this.pitch, this.volume, this.stability);
  final double pitch, volume, stability;
}

/// Integration point: your ML teammate implements this with real audio.
abstract class VoiceSource {
  VoiceFrame read(double seconds);
}

/// DEMO DATA ONLY. No microphone is used.
class MockVoiceSource implements VoiceSource {
  @override
  VoiceFrame read(double t) => VoiceFrame(
        0.5 + 0.3 * math.sin(t * 1.7),
        0.55 + 0.35 * math.sin(t * 2.9),
        0.8 + 0.15 * math.sin(t * 0.8),
      );
}
