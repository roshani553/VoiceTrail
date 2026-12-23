import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_progress_ring.dart';
import '../../core/widgets/feature_card.dart';
import '../../core/widgets/gradient_button.dart';
import '../../core/widgets/page_container.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/session_card.dart';
import '../../core/widgets/stat_card.dart';
import '../../core/widgets/voice_metric_card.dart';
import '../../core/widgets/voice_visualizer.dart';
import '../../mock/mock_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  Widget _grid(int wide, List<Widget> children) {
    return LayoutBuilder(
      builder: (context, box) {
        final columns = box.maxWidth >= 800 ? wide : 1;
        final width = (box.maxWidth - 16 * (columns - 1)) / columns;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final voice = MockVoiceSimulator.frameAt(2);
    const gap = SizedBox(height: 40);
    const small = SizedBox(height: 16);

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'See your voice.\nShape your sound.',
            textAlign: TextAlign.center,
            style: text.headlineLarge,
          ),
          small,
          Center(
            child: GradientButton(
              label: 'Start creating',
              icon: Icons.mic_rounded,
              large: true,
              onPressed: () => onNavigate(1),
            ),
          ),
          const AnimatedVoiceVisualizer(height: 180),
          _grid(3, [
            VoiceMetricCard(
              label: 'Pitch (sample)',
              value: voice.pitchHz.toStringAsFixed(0),
              unit: 'Hz',
              progress: voice.normalizedPitch,
            ),
            VoiceMetricCard(
              label: 'Volume (sample)',
              value: '${(voice.volume * 100).round()}%',
              progress: voice.volume,
              color: AppColors.violet,
            ),
            VoiceMetricCard(
              label: 'Stability (sample)',
              value: '${(voice.stability * 100).round()}%',
              progress: voice.stability,
              color: AppColors.blue,
            ),
          ]),
          gap,
          const SectionHeader(title: 'Your progress', subtitle: 'Sample data'),
          small,
          _grid(4, [
            for (final s in MockData.stats)
              StatCard(
                icon: s.icon,
                label: s.label,
                value: s.value,
                hint: s.hint,
                color: s.color,
              ),
          ]),
          gap,
          Center(
            child: CustomProgressRing(
              progress: MockData.learnCompletion,
              size: 160,
              child: Text(
                '${(MockData.learnCompletion * 100).round()}%\nLearned',
                textAlign: TextAlign.center,
                style: text.titleLarge,
              ),
            ),
          ),
          gap,
          const SectionHeader(title: 'Choose how to play'),
          small,
          _grid(3, [
            FeatureCard(
              icon: Icons.brush_rounded,
              title: 'Echo Studio',
              description: 'Paint with your voice.',
              onTap: () => onNavigate(1),
            ),
            FeatureCard(
              icon: Icons.school_rounded,
              title: 'Learn Mode',
              description: 'Match target notes.',
              color: AppColors.violet,
              onTap: () => onNavigate(2),
            ),
            FeatureCard(
              icon: Icons.air_rounded,
              title: 'Voice Game',
              description: 'Hold a steady sound.',
              color: AppColors.cyan,
              onTap: () => onNavigate(3),
            ),
          ]),
          gap,
          const SectionHeader(title: 'Recent sessions'),
          small,
          _grid(4, [
            for (final s in MockData.sessions)
              SessionCard(session: s, onTap: () => onNavigate(1)),
          ]),
        ],
      ),
    );
  }
}
