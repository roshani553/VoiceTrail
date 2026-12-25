import 'package:flutter/material.dart';
import 'theme.dart';
import 'home_screen.dart';
import 'studio_screen.dart';
import 'learn_screen.dart';
import 'play_screen.dart';
import 'analyzer_screen.dart';

class VoxoraShell extends StatefulWidget {
  const VoxoraShell({super.key});
  @override
  State<VoxoraShell> createState() => _VoxoraShellState();
}

class _VoxoraShellState extends State<VoxoraShell> {
  int index = 0;
  void go(int i) => setState(() => index = i);

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(onNavigate: go),
      const StudioScreen(),
      const LearnScreen(),
      const PlayScreen(),
      const AnalyzerScreen(),
    ];
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Vx.bg,
        textTheme: ThemeData.dark().textTheme.copyWith(
            bodyMedium: const TextStyle(
                fontSize: 16, height: 1.45, color: Colors.white)),
        chipTheme: ThemeData.dark().chipTheme.copyWith(
              backgroundColor: Vx.surface,
              selectedColor: Vx.violet,
              shape: const StadiumBorder(),
              side: BorderSide(color: Vx.violet.withOpacity(0.5)),
              labelStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white),
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            ),
      ),
      child: Scaffold(
        body: AmbientBackground(
          child: SafeArea(
            child: Column(children: [
            _Header(index: index, onSelect: go),
            Expanded(
              child: IndexedStack(index: index, children: [
                for (var i = 0; i < screens.length; i++)
                  TickerMode(
                      enabled: i == index,
                      child: PageIn(active: i == index, child: screens[i])),
              ]),
            ),
          ]),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.index, required this.onSelect});
  final int index;
  final ValueChanged<int> onSelect;

  static const items = [
    ('Home', Icons.home_rounded),
    ('Studio', Icons.graphic_eq),
    ('Learn', Icons.school_rounded),
    ('Play', Icons.sports_esports),
    ('Analyze', Icons.analytics_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final wide = width >= 1060;
    final phone = width < 600;

    const brand = Row(mainAxisSize: MainAxisSize.min, children: [
      DecoratedBox(
        decoration: BoxDecoration(gradient: Vx.main, shape: BoxShape.circle),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Icon(Icons.graphic_eq, color: Colors.white, size: 28),
        ),
      ),
      SizedBox(width: 12),
      Text('Voxora',
          style: TextStyle(
              fontFamily: 'Sora',
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white)),
    ]);

    const avatar = CircleAvatar(
      radius: 23,
      backgroundColor: Vx.violet,
      child: CircleAvatar(
        radius: 21,
        backgroundColor: Vx.surface,
        child: Text('V',
            style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Colors.white)),
      ),
    );

    // Phones: five equal touch targets in one row, icon above label.
    final phoneNav = Row(children: [
      for (var i = 0; i < items.length; i++)
        Expanded(
          child: AnimatedContainer(
            duration: motion(context, 200),
            decoration: BoxDecoration(
              gradient: i == index ? Vx.main : null,
              borderRadius: BorderRadius.circular(20),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => onSelect(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(items[i].$2, size: 22, color: Colors.white),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(items[i].$1,
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ),
                ]),
              ),
            ),
          ),
        ),
    ]);

    final nav = Wrap(
      alignment: WrapAlignment.center,
      spacing: 4,
      runSpacing: 4,
      children: [
        for (var i = 0; i < items.length; i++)
          _HoverScale(
            child: AnimatedContainer(
            duration: motion(context, 200),
            decoration: BoxDecoration(
              gradient: i == index ? Vx.main : null,
              borderRadius: BorderRadius.circular(30),
              boxShadow: i == index
                  ? [BoxShadow(color: Vx.blue.withOpacity(0.45), blurRadius: 18)]
                  : null,
            ),
            child: TextButton.icon(
              onPressed: () => onSelect(i),
              icon: Icon(items[i].$2, size: 21, color: Colors.white),
              label: Text(items[i].$1),
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                textStyle:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          ),
      ],
    );

    return Container(
      constraints: const BoxConstraints(maxWidth: 1100),
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Vx.surface,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Vx.violet.withOpacity(0.45)),
        boxShadow: [
          BoxShadow(color: Vx.blue.withOpacity(0.18), blurRadius: 24),
        ],
      ),
      child: wide
          ? Row(children: [
              brand,
              const SizedBox(width: 16),
              Expanded(child: nav),
              const SizedBox(width: 16),
              avatar,
            ])
          : Column(mainAxisSize: MainAxisSize.min, children: [
              const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [brand, avatar]),
              const SizedBox(height: 8),
              phone ? phoneNav : nav,
            ]),
    );
  }
}

class _HoverScale extends StatefulWidget {
  const _HoverScale({required this.child});
  final Widget child;
  @override
  State<_HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<_HoverScale> {
  bool hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => hover = true),
        onExit: (_) => setState(() => hover = false),
        child: AnimatedScale(
          scale: hover ? 1.05 : 1,
          duration: motion(context, 140),
          child: widget.child,
        ),
      );
}