import 'package:flutter/material.dart';

import 'core/widgets/gradient_background.dart';
import 'core/widgets/navigation.dart';
import 'features/home/home_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final page = _index == 0
        ? HomeScreen(onNavigate: _go)
        : Center(
            child: Text('${voxoraDestinations[_index].label} is coming soon'),
          );

    return Scaffold(
      body: GradientBackground(
        child: Stack(
          children: [
            Positioned.fill(child: SafeArea(child: page)),
            Positioned.fill(
              child: SafeArea(
                child: VoxoraNavigation(currentIndex: _index, onSelected: _go),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
