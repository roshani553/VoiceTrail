import 'package:flutter/material.dart';

import 'core/widgets/lav.dart';
import 'features/game/game_screen.dart';
import 'features/home/home_screen.dart';
import 'features/learn/learn_screen.dart';
import 'features/studio/studio_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) => Scaffold(
        body: switch (_index) {
          0 => HomeScreen(onNavigate: _go),
          1 => const StudioScreen(),
          2 => const LearnScreen(),
          _ => const PlayScreen(),
        },
        bottomNavigationBar: NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: lCard,
          selectedIndex: _index,
          onDestinationSelected: _go,
          labelTextStyle: const WidgetStatePropertyAll(TextStyle(color: cHead, fontSize: 12)),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.cottage_rounded, color: cSub), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.palette_rounded, color: cSub), label: 'Studio'),
            NavigationDestination(icon: Icon(Icons.auto_stories_rounded, color: cSub), label: 'Learn'),
            NavigationDestination(icon: Icon(Icons.sports_esports_rounded, color: cSub), label: 'Play'),
          ],
        ),
      );
}
