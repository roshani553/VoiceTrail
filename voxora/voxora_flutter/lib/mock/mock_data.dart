import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

// ---------------------------------------------------------------------------
// Sessions
// ---------------------------------------------------------------------------

enum SessionType {
  studio('Echo Studio', Icons.graphic_eq_rounded),
  learn('Learn', Icons.school_rounded),
  game('Game', Icons.sports_esports_rounded);

  const SessionType(this.label, this.icon);
  final String label;
  final IconData icon;
}

class MockSession {
  const MockSession({
    required this.id,
    required this.name,
    required this.date,
    required this.duration,
    required this.type,
    required this.colors,
    required this.seed,
  });

  final String id;
  final String name;
  final String date;
  final String duration;
  final SessionType type;
  final List<Color> colors;
  final int seed;
}

// ---------------------------------------------------------------------------
// Dashboard stats
// ---------------------------------------------------------------------------

class MockStat {
  const MockStat({
    required this.label,
    required this.value,
    required this.hint,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final String hint;
  final IconData icon;
  final Color color;
}

// ---------------------------------------------------------------------------
// Learn Mode exercises
// ---------------------------------------------------------------------------

enum ExerciseDifficulty {
  beginner('Beginner', AppColors.success),
  intermediate('Intermediate', AppColors.warning),
  advanced('Advanced', AppColors.pink);

  const ExerciseDifficulty(this.label, this.color);
  final String label;
  final Color color;
}

class MockExercise {
  const MockExercise({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.durationSeconds,
    required this.progress,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String description;
  final ExerciseDifficulty difficulty;
  final int durationSeconds;

  /// 0.0 to 1.0
  final double progress;
  final IconData icon;
  final Color color;

  String get durationLabel {
    final minutes = durationSeconds ~/ 60;
    final seconds = durationSeconds % 60;
    if (minutes == 0) return '${seconds}s';
    if (seconds == 0) return '$minutes min';
    return '$minutes min ${seconds}s';
  }
}

// ---------------------------------------------------------------------------
// Simulated voice input
//
// VoiceFrame is the shape the UI expects from audio processing. Today it is
// produced by MockVoiceSimulator. Later, the ML/audio teammate can supply real
// frames with the same fields and the screens will not need to change.
// ---------------------------------------------------------------------------

class VoiceFrame {
  const VoiceFrame({
    required this.pitchHz,
    required this.volume,
    required this.stability,
    required this.rhythmBpm,
  });

  final double pitchHz;

  /// 0.0 to 1.0
  final double volume;

  /// 0.0 to 1.0
  final double stability;
  final double rhythmBpm;

  /// Pitch mapped to 0.0 (low) to 1.0 (high) for visuals.
  double get normalizedPitch =>
      ((pitchHz - 100) / 240).clamp(0.0, 1.0).toDouble();
}

class MockVoiceSimulator {
  MockVoiceSimulator._();

  /// Smooth, natural-looking fake voice data for a given time in seconds.
  static VoiceFrame frameAt(double seconds) {
    final t = seconds;
    final pitch =
        190 + 55 * math.sin(t * 1.1) + 22 * math.sin(t * 2.7 + 1.3);
    final volume =
        0.55 + 0.28 * math.sin(t * 1.9) + 0.12 * math.sin(t * 4.3 + 0.6);
    final stability =
        0.84 + 0.10 * math.sin(t * 0.6) + 0.04 * math.sin(t * 3.3);
    final rhythm = 92 + 12 * math.sin(t * 0.8);

    return VoiceFrame(
      pitchHz: pitch,
      volume: volume.clamp(0.05, 1.0).toDouble(),
      stability: stability.clamp(0.3, 1.0).toDouble(),
      rhythmBpm: rhythm,
    );
  }
}

// ---------------------------------------------------------------------------
// Static mock content
// ---------------------------------------------------------------------------

class MockData {
  MockData._();

  static const String userName = 'Voxora Creator';
  static const String userInitials = 'V';

  static const List<MockStat> stats = [
    MockStat(
      label: 'Total Sessions',
      value: '42',
      hint: '+6 this week',
      icon: Icons.layers_rounded,
      color: AppColors.blue,
    ),
    MockStat(
      label: 'Practice Minutes',
      value: '318',
      hint: '+45 this week',
      icon: Icons.timer_rounded,
      color: AppColors.violet,
    ),
    MockStat(
      label: 'Voice Stability',
      value: '86%',
      hint: '+4% vs last week',
      icon: Icons.show_chart_rounded,
      color: AppColors.cyan,
    ),
    MockStat(
      label: 'Current Streak',
      value: '7 days',
      hint: 'Personal best',
      icon: Icons.local_fire_department_rounded,
      color: AppColors.pink,
    ),
  ];

  static const List<MockSession> sessions = [
    MockSession(
      id: 's1',
      name: 'Midnight Aurora',
      date: 'Today, 9:40 PM',
      duration: '04:32',
      type: SessionType.studio,
      colors: [AppColors.blue, AppColors.violet, AppColors.cyan],
      seed: 3,
    ),
    MockSession(
      id: 's2',
      name: 'Pitch Match Drill',
      date: 'Yesterday',
      duration: '12:10',
      type: SessionType.learn,
      colors: [AppColors.violet, AppColors.pink],
      seed: 7,
    ),
    MockSession(
      id: 's3',
      name: 'Breath Hold Challenge',
      date: '2 days ago',
      duration: '00:38',
      type: SessionType.game,
      colors: [AppColors.cyan, AppColors.blue],
      seed: 11,
    ),
    MockSession(
      id: 's4',
      name: 'Cosmic Hum',
      date: '3 days ago',
      duration: '06:48',
      type: SessionType.studio,
      colors: [AppColors.cyan, AppColors.violet, AppColors.pink],
      seed: 19,
    ),
  ];

  static const List<MockExercise> exercises = [
    MockExercise(
      id: 'match_pitch',
      title: 'Match the Target Pitch',
      description: 'Follow the glowing target line with your voice.',
      difficulty: ExerciseDifficulty.beginner,
      durationSeconds: 60,
      progress: 0.72,
      icon: Icons.track_changes_rounded,
      color: AppColors.blue,
    ),
    MockExercise(
      id: 'steady_tone',
      title: 'Maintain a Steady Tone',
      description: 'Hold one note as flat and even as you can.',
      difficulty: ExerciseDifficulty.beginner,
      durationSeconds: 45,
      progress: 0.55,
      icon: Icons.horizontal_rule_rounded,
      color: AppColors.cyan,
    ),
    MockExercise(
      id: 'smooth_transitions',
      title: 'Smooth Pitch Transitions',
      description: 'Glide between notes without breaks or jumps.',
      difficulty: ExerciseDifficulty.intermediate,
      durationSeconds: 90,
      progress: 0.30,
      icon: Icons.waves_rounded,
      color: AppColors.violet,
    ),
    MockExercise(
      id: 'volume_control',
      title: 'Volume Control Practice',
      description: 'Rise and fall in loudness with full control.',
      difficulty: ExerciseDifficulty.advanced,
      durationSeconds: 120,
      progress: 0.10,
      icon: Icons.volume_up_rounded,
      color: AppColors.pink,
    ),
  ];

  /// Overall Learn Mode completion (0.0 to 1.0), derived from the exercises.
  static double get learnCompletion {
    if (exercises.isEmpty) return 0;
    final total = exercises.fold<double>(0, (sum, e) => sum + e.progress);
    return total / exercises.length;
  }
}