import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/widgets/lav.dart';
import '../game/game_screen.dart';
import '../learn/learn_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final void Function(int) onNavigate;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  static const tips = [
    'Sip some water before you sing \u{1F4A7}',
    'Relax your shoulders and breathe low \u{1F32C}',
    'Start soft, then grow louder \u{1F331}',
    'Humming is a lovely warm-up \u{1F41D}',
  ];
  late final _anim = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  int _tip = 0;

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12 ? 'Good morning \u{1F31E}' : hour < 17 ? 'Good afternoon \u{1F33C}' : 'Good evening \u{1F319}';
    return LavPage(children: [
      Text(greeting, textAlign: TextAlign.center, style: hand(28).copyWith(color: lEdge)),
      Text('Voxora', textAlign: TextAlign.center, style: head(52)),
      Text('See Your Voice. Shape Your Sound.', textAlign: TextAlign.center, style: body(17)),
      const SizedBox(height: 16),
      SizedBox(
        height: 80,
        child: AnimatedBuilder(
          animation: _anim,
          builder: (_, __) => Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            for (final (i, e) in ['\u{1F3A4}', '\u{1F3A8}', '\u{1F3B5}', '\u{2728}', '\u{1F388}'].indexed)
              Transform.translate(
                offset: Offset(0, sin(_anim.value * 2 * pi + i) * 12),
                child: Text(e, style: const TextStyle(fontSize: 34)),
              ),
          ]),
        ),
      ),
      Center(child: LavButton('\u{1F3B2} Surprise me!', () => widget.onNavigate(1 + Random().nextInt(3)))),
      const SizedBox(height: 8),
      LayoutBuilder(builder: (context, box) {
        final width = box.maxWidth >= 640 ? (box.maxWidth - 24) / 3 : box.maxWidth;
        return Wrap(spacing: 12, children: [
          _card(width, Icons.palette_rounded, 'Echo Studio', 'Paint with your voice.', 1),
          _card(width, Icons.auto_stories_rounded, 'Learn Mode', 'Practise pitch and breath.', 2),
          _card(width, Icons.sports_esports_rounded, 'Play', 'Three little voice games.', 3),
        ]);
      }),
      LavCard(
        onTap: () => setState(() => _tip = (_tip + 1) % tips.length),
        child: Column(children: [
          Text('Voice tip \u{1F4A1}', style: head(22)),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(tips[_tip], key: ValueKey(_tip), textAlign: TextAlign.center, style: body()),
          ),
          Text('tap for another', style: hand(22)),
        ]),
      ),
      LavCard(
        child: Column(children: [
          Text('Your progress \u{1F3C6}', style: head(22)),
          Text('${doneLessons.length} of ${lessons.length} lessons done this session', textAlign: TextAlign.center, style: body()),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: doneLessons.length / lessons.length, minHeight: 14, borderRadius: BorderRadius.circular(10), color: lEdge, backgroundColor: Colors.white),
        ]),
      ),
    ]);
  }

  Widget _card(double width, IconData icon, String title, String text, int tab) => SizedBox(
        width: width,
        child: LavCard(
          onTap: () => widget.onNavigate(tab),
          child: Column(children: [
            CircleAvatar(radius: 34, backgroundColor: lMain, child: Icon(icon, size: 38, color: Colors.white)),
            const SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center, style: head(22)),
            Text(text, textAlign: TextAlign.center, style: body(15)),
            Text("let's go \u{2192}", style: hand(24).copyWith(color: lEdge)),
          ]),
        ),
      );
}
