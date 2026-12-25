import 'dart:async';
import 'package:flutter/material.dart';
import 'theme.dart';

class AnalyzerScreen extends StatefulWidget {
  const AnalyzerScreen({super.key});
  @override
  State<AnalyzerScreen> createState() => _AnalyzerScreenState();
}

class _AnalyzerScreenState extends State<AnalyzerScreen> {
  static const modes = ['Free talk', 'Presentation', 'Interview'];
  String mode = modes.first;
  Timer? timer;
  int seconds = 0;
  bool hasResult = false;

  void toggle() {
    if (timer != null) {
      timer!.cancel();
      setState(() {
        timer = null;
        hasResult = true;
      });
      return;
    }
    setState(() {
      seconds = 0;
      hasResult = false;
      timer = Timer.periodic(
          const Duration(seconds: 1), (_) => setState(() => seconds++));
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recording = timer != null;
    return VxPage(children: [
      const PageHeader(
          'Speech Analyzer', 'Record a talk and get speech scores and tips.',
          centered: true),
      Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: [
        for (final m in modes)
          ChoiceChip(
            label: Text(m),
            selected: mode == m,
            onSelected: recording ? null : (_) => setState(() => mode = m),
          ),
      ]),
      GradientButton(recording ? 'Stop recording' : 'Start recording',
          icon: recording ? Icons.stop_rounded : Icons.mic_rounded, onTap: toggle),
      Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Vx.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: recording ? Vx.pink : Vx.violet),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(recording ? Icons.mic_rounded : Icons.mic_off_rounded,
                size: 18, color: recording ? Vx.pink : Vx.violet),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                  '${recording ? 'Demo recording' : 'Microphone not connected'}  '
                  '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}'),
            ),
          ]),
        ),
      ),
      Waveform(active: recording),
      if (hasResult) ...[
        const Text('Sample results, not an analysis of your voice'),
        const EvenGrid(minWidth: 140, children: [
          Metric('Voice score', '82'),
          Metric('Clarity', '88%'),
          Metric('Pace', '138 wpm'),
          Metric('Volume', 'Good'),
          Metric('Stability', '79%'),
        ]),
        const GlassCard(
          child: Text('Sample tips: pause between ideas, and keep your volume '
              'up at the end of sentences.'),
        ),
      ],
    ]);
  }
}