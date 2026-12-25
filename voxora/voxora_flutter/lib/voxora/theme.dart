import 'dart:math' as math;
import 'package:flutter/material.dart';

class Vx {
  static const bg = Color(0xFF060B1A);
  static const surface = Color(0xFF0B1226);
  static const blue = Color(0xFF2E6BFF);
  static const violet = Color(0xFF8B5CF6);
  static const cyan = Color(0xFF22D3EE);
  static const pink = Color(0xFFE879F9);
  static const main = LinearGradient(colors: [blue, violet]);
  static const h = TextStyle(
      fontFamily: 'Sora',
      fontSize: 34,
      height: 1.2,
      letterSpacing: -0.6,
      fontWeight: FontWeight.w800,
      color: Colors.white);
  static const label =
      TextStyle(fontSize: 14, letterSpacing: 0.3, fontWeight: FontWeight.w600);
  static const mono = TextStyle(fontFamily: 'JetBrains Mono', fontSize: 22, color: cyan);
}

/// Navy base with soft corner glows, painted behind every page.
class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key, required this.child});
  final Widget child;

  Widget _glow(Alignment at, Color color, double opacity, Widget child) =>
      DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: at,
            radius: 1.1,
            colors: [color.withOpacity(opacity), color.withOpacity(0)],
          ),
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context) => SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Vx.surface, Vx.bg],
            ),
          ),
          child: _glow(
            Alignment.topLeft,
            Vx.blue,
            0.24,
            _glow(
              Alignment.centerRight,
              Vx.violet,
              0.18,
              _glow(Alignment.bottomLeft, Vx.cyan, 0.12, child),
            ),
          ),
        ),
      );
}

Duration motion(BuildContext context, int ms) => Duration(
    milliseconds: MediaQuery.of(context).disableAnimations ? 0 : ms);

/// One-time fade and rise. A higher [order] starts slightly later.
class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({super.key, required this.order, required this.child});
  final int order;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final total = 320 + order * 60;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: motion(context, total),
      curve: Interval(order * 60 / total, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (_, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 14 * (1 - v)), child: child),
      ),
    );
  }
}

/// Fades a page in each time it becomes active, without losing its state.
class PageIn extends StatefulWidget {
  const PageIn({super.key, required this.active, required this.child});
  final bool active;
  final Widget child;
  @override
  State<PageIn> createState() => _PageInState();
}

class _PageInState extends State<PageIn> with SingleTickerProviderStateMixin {
  late final AnimationController c =
      AnimationController(vsync: this, value: 1);

  @override
  void didUpdateWidget(PageIn old) {
    super.didUpdateWidget(old);
    if (widget.active && !old.active) {
      c.duration = motion(context, 240);
      c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(parent: c, curve: Curves.easeOut);
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.015), end: Offset.zero)
            .animate(curve),
        child: widget.child,
      ),
    );
  }
}

/// Equal columns that fill the row; fewer columns as space shrinks.
class EvenGrid extends StatelessWidget {
  const EvenGrid({super.key, required this.minWidth, required this.children});
  final double minWidth;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, box) {
        const gap = 12.0;
        final n = ((box.maxWidth + gap) / (minWidth + gap))
            .floor()
            .clamp(1, children.length);
        final w = (box.maxWidth - gap * (n - 1)) / n;
        return Wrap(spacing: gap, runSpacing: gap, children: [
          for (final c in children) SizedBox(width: w, child: c),
        ]);
      });
}

/// Same title and description treatment on every tool page.
class PageHeader extends StatelessWidget {
  const PageHeader(this.title, this.subtitle, {super.key, this.centered = false});
  final String title, subtitle;
  final bool centered;
  @override
  Widget build(BuildContext context) {
    final align = centered ? TextAlign.center : TextAlign.left;
    final phone = MediaQuery.of(context).size.width < 600;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(title,
          textAlign: align,
          style: Vx.h.copyWith(fontSize: phone ? 28 : 34)),
      const SizedBox(height: 6),
      Text(subtitle, textAlign: align),
    ]);
  }
}

/// Scrollable, centred page body shared by all screens.
class VxPage extends StatelessWidget {
  const VxPage({super.key, required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        padding: EdgeInsets.all(MediaQuery.of(context).size.width < 600 ? 16 : 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (final c in children)
                Padding(padding: const EdgeInsets.only(bottom: 16), child: c),
            ]),
          ),
        ),
      );
}

class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, this.width});
  final Widget child;
  final double? width;
  @override
  Widget build(BuildContext context) => Container(
        width: width,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.alphaBlend(Vx.violet.withOpacity(0.2), Vx.surface),
              Vx.surface,
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Vx.violet.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
                color: Vx.violet.withOpacity(0.1),
                blurRadius: 12,
                offset: const Offset(0, 8)),
          ],
        ),
        child: child,
      );
}

class Metric extends StatelessWidget {
  const Metric(this.label, this.value, {super.key});
  final String label, value;
  @override
  Widget build(BuildContext context) => GlassCard(
        width: 160,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: Vx.label),
          const SizedBox(height: 6),
          FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value,
                  style: Vx.mono
                      .copyWith(fontSize: 28, fontWeight: FontWeight.w700))),
        ]),
      );
}

enum ButtonKind { primary, secondary, play }

class GradientButton extends StatefulWidget {
  const GradientButton(this.label,
      {super.key,
      required this.onTap,
      this.icon = Icons.mic_rounded,
      this.kind = ButtonKind.primary});
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final ButtonKind kind;
  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool hover = false, pressed = false;

  @override
  Widget build(BuildContext context) {
    final secondary = widget.kind == ButtonKind.secondary;
    final play = widget.kind == ButtonKind.play;
    final ink = play ? const Color(0xFF3A2A30) : Colors.white;
    final accent = play ? const Color(0xFFE88FAF) : Vx.blue;
    final radius = BorderRadius.circular(32);

    return Center(
      widthFactor: 1,
      heightFactor: 1,
      child: AnimatedScale(
        duration: motion(context, 120),
        scale: pressed ? 0.96 : (hover ? 1.04 : 1),
        child: AnimatedContainer(
          duration: motion(context, 180),
          constraints: BoxConstraints(
              minWidth: secondary ? 160 : 220, minHeight: secondary ? 52 : 58),
          decoration: BoxDecoration(
            color: secondary ? Vx.surface : (play ? const Color(0xFFF2A2BD) : null),
            gradient: secondary || play ? null : Vx.main,
            borderRadius: radius,
            border: Border.all(
              width: play ? 3 : 1.5,
              color: play
                  ? accent
                  : secondary
                      ? Vx.violet.withOpacity(hover ? 1 : 0.6)
                      : Colors.white.withOpacity(hover ? 0.5 : 0.2),
            ),
            boxShadow: secondary || pressed
                ? null
                : [
                    BoxShadow(
                      color: accent.withOpacity(hover ? 0.45 : 0.28),
                      blurRadius: hover ? 18 : 12,
                      offset: Offset(0, hover ? 8 : 5),
                    ),
                  ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: radius,
              onTap: widget.onTap,
              onHover: (v) => setState(() => hover = v),
              onFocusChange: (v) => setState(() => hover = v),
              onHighlightChanged: (v) => setState(() => pressed = v),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(widget.icon, color: ink, size: 22),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(widget.label,
                            style: TextStyle(
                                color: ink,
                                fontSize: secondary ? 16 : 18,
                                fontWeight: FontWeight.w700)),
                      ),
                    ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Waveform extends StatefulWidget {
  const Waveform({super.key, this.active = true});
  final bool active;
  @override
  State<Waveform> createState() => _WaveformState();
}

class _WaveformState extends State<Waveform> with SingleTickerProviderStateMixin {
  late final AnimationController c =
      AnimationController(vsync: this, duration: const Duration(seconds: 2));

  // Loops only while active and when reduced motion is off.
  void sync() {
    if (widget.active && !MediaQuery.of(context).disableAnimations) {
      if (!c.isAnimating) c.repeat();
    } else {
      c.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sync();
  }

  @override
  void didUpdateWidget(Waveform old) {
    super.didUpdateWidget(old);
    sync();
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 90,
        child: AnimatedBuilder(
          animation: c,
          builder: (_, __) =>
              CustomPaint(painter: _Waves(c.value, widget.active ? 1.0 : 0.12)),
        ),
      );
}

class _Waves extends CustomPainter {
  _Waves(this.t, this.level);
  final double t, level;
  @override
  void paint(Canvas canvas, Size s) {
    const colors = [Vx.cyan, Vx.blue, Vx.violet, Vx.pink];
    for (var k = 0; k < colors.length; k++) {
      final path = Path()..moveTo(0, s.height / 2);
      for (double x = 0; x <= s.width; x += 4) {
        final u = x / s.width;
        final y = s.height / 2 +
            math.sin(u * math.pi) *
                math.sin(u * (7 + k * 2.5) + t * 2 * math.pi + k) *
                s.height *
                (0.38 - k * 0.05) *
                level;
        path.lineTo(x, y);
      }
      final line = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..color = colors[k].withOpacity(0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      canvas.drawPath(path, line);
      canvas.drawPath(
          path,
          line
            ..strokeWidth = 2.2
            ..color = colors[k].withOpacity(0.9)
            ..maskFilter = null);
    }
  }

  @override
  bool shouldRepaint(_Waves old) => old.t != t || old.level != level;
}