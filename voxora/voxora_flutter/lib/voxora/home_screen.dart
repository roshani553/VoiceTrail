import 'package:flutter/material.dart';
import 'theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final ValueChanged<int> onNavigate;

  static const _gap = 16.0;
  static const _section = TextStyle(
      fontFamily: 'Sora',
      fontSize: 26,
      height: 1.25,
      letterSpacing: -0.4,
      fontWeight: FontWeight.w800,
      color: Colors.white);
  static const _title = TextStyle(
      fontSize: 19,
      height: 1.3,
      fontWeight: FontWeight.w700,
      color: Colors.white);
  static const _body =
      TextStyle(fontSize: 16, height: 1.45, fontWeight: FontWeight.w500);
  static const _label =
      TextStyle(fontSize: 14, letterSpacing: 0.3, fontWeight: FontWeight.w600);

  /// Equal-width columns that fill the whole row.
  Widget _grid(int columns, List<Widget> children) => LayoutBuilder(
        builder: (_, box) {
          final w = (box.maxWidth - _gap * (columns - 1)) / columns;
          return Wrap(spacing: _gap, runSpacing: _gap, children: [
            for (var i = 0; i < children.length; i++)
              SizedBox(
                  width: w, child: FadeSlideIn(order: i, child: children[i])),
          ]);
        },
      );

  Widget _chip(IconData icon, Color color, {double size = 40}) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient:
              LinearGradient(colors: [color, color.withOpacity(0.45)]),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.28)),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.3), blurRadius: 10),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: size * 0.55),
      );

  Widget _stat(String label, String value, IconData icon, Color color) =>
      _HoverCard(
        tint: color,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _chip(icon, color, size: 34),
          const SizedBox(height: 12),
          FittedBox(
              child: Text(value,
                  style: Vx.mono.copyWith(
                      fontSize: 32, fontWeight: FontWeight.w700))),
          Text(label, style: _label),
        ]),
      );

  Widget _feature(int page, IconData icon, String title, String text,
          Color color) =>
      _HoverCard(
        tint: color,
        minHeight: 180,
        onTap: () => onNavigate(page),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            _chip(icon, color, size: 48),
            Icon(Icons.arrow_forward_rounded, color: color),
          ]),
          const SizedBox(height: 16),
          Text(title, style: _title),
          const SizedBox(height: 4),
          Text(text, style: _body),
        ]),
      );

  Widget _session(String name, String time) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(children: [
          const Icon(Icons.graphic_eq_rounded, color: Vx.violet, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(name, style: _body)),
          Text(time, style: _title.copyWith(fontSize: 16)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final wide = width >= 800;

    final intro = Column(
      crossAxisAlignment:
          wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('See Your Voice.\nShape Your Sound.',
            textAlign: wide ? TextAlign.left : TextAlign.center,
            style: Vx.h.copyWith(
                fontSize: wide ? 52 : 36,
                letterSpacing: -1,
                height: 1.15,
                fontWeight: FontWeight.w800)),
        ),
        const SizedBox(height: 20),
        IntrinsicWidth(
          child: GradientButton('Start Creating', onTap: () => onNavigate(1)),
        ),
      ],
    );

    final progress = _HoverCard(
      tint: Vx.violet,
      minHeight: 150,
      child: Row(children: [
        SizedBox.square(
          dimension: 104,
          child: Stack(fit: StackFit.expand, children: [
            const CircularProgressIndicator(
              value: 0.6,
              strokeWidth: 11,
              color: Vx.violet,
              backgroundColor: Vx.bg,
            ),
            Center(
                child: Text('60%',
                    style: Vx.mono.copyWith(
                        fontSize: 24, fontWeight: FontWeight.w800))),
          ]),
        ),
        const SizedBox(width: 20),
        const Expanded(
            child: Text('Learning progress (sample)', style: _title)),
      ]),
    );

    final sessions = _HoverCard(
      tint: Vx.blue,
      minHeight: 150,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Recent sessions (sample)', style: _title),
        const SizedBox(height: 4),
        _session('Voice painting', '5 min'),
        _session('Pitch glide', '3 min'),
      ]),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (wide)
              Row(children: [
                Expanded(flex: 5, child: intro),
                const SizedBox(width: 24),
                const Expanded(flex: 6, child: Waveform()),
              ])
            else ...[
              intro,
              const SizedBox(height: _gap),
              const Waveform(),
            ],
            const SizedBox(height: 28),
            const Text('Your progress', style: _section),
            const Text('Sample data, not your measurements', style: _label),
            const SizedBox(height: 12),
            _grid(width >= 600 ? 3 : 2, [
              _stat('Pitch', '220 Hz', Icons.music_note_rounded, Vx.cyan),
              _stat('Volume', '-18 dB', Icons.volume_up_rounded, Vx.blue),
              _stat('Stability', '86%', Icons.show_chart_rounded, Vx.violet),
              _stat('Sessions', '12', Icons.layers_rounded, Vx.blue),
              _stat('Minutes', '94', Icons.timer_rounded, Vx.violet),
              _stat('Streak', '4 days', Icons.local_fire_department_rounded, Vx.pink),
            ]),
            const SizedBox(height: _gap),
            _grid(wide ? 2 : 1, [progress, sessions]),
            const SizedBox(height: 28),
            const Text('Explore Voxora', style: _section),
            const SizedBox(height: 12),
            _grid(wide ? 4 : (width < 420 ? 1 : 2), [
              _feature(1, Icons.brush_rounded, 'Studio', 'Paint with your voice', Vx.blue),
              _feature(2, Icons.school_rounded, 'Learn', 'Match target trails', Vx.violet),
              _feature(3, Icons.sports_esports_rounded, 'Play', 'Breath Hold game', Vx.pink),
              _feature(4, Icons.analytics_rounded, 'Analyze', 'Speech scores and tips', Vx.cyan),
            ]),
            const SizedBox(height: 24),
            GradientButton('Analyze my speech', onTap: () => onNavigate(4)),
          ]),
        ),
      ),
    );
  }
}

/// Card that lifts on hover or keyboard focus.
class _HoverCard extends StatefulWidget {
  const _HoverCard(
      {required this.tint,
      required this.child,
      this.onTap,
      this.minHeight = 0});
  final Color tint;
  final Widget child;
  final VoidCallback? onTap;
  final double minHeight;
  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool active = false;
  void setActive(bool value) => setState(() => active = value);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20);
    return MouseRegion(
      onEnter: (_) => setActive(true),
      onExit: (_) => setActive(false),
      child: AnimatedContainer(
        duration: motion(context, 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, active ? -4 : 0, 0),
        constraints: BoxConstraints(minHeight: widget.minHeight),
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.alphaBlend(widget.tint.withOpacity(0.2), Vx.surface),
              Vx.surface,
            ],
          ),
          border:
              Border.all(color: widget.tint.withOpacity(active ? 0.8 : 0.3)),
          boxShadow: [
            BoxShadow(
              color: widget.tint.withOpacity(active ? 0.28 : 0.1),
              blurRadius: active ? 24 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: radius,
            onTap: widget.onTap,
            onFocusChange: setActive,
            child: Padding(padding: const EdgeInsets.all(18), child: widget.child),
          ),
        ),
      ),
    );
  }
}