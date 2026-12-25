import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'theme.dart';
import 'voice_source.dart';

enum Brush { wave, glow, pulse }

class Dab {
  Dab(this.pos, this.size, this.color, this.brush);
  final Offset pos; // 0..1 of canvas
  final double size;
  final Color color;
  final Brush brush;
}

class StudioScreen extends StatefulWidget {
  const StudioScreen({super.key, this.onExport});
  final Future<void> Function(Uint8List png)? onExport;
  @override
  State<StudioScreen> createState() => _StudioScreenState();
}

class _StudioScreenState extends State<StudioScreen> {
  final VoiceSource source = MockVoiceSource();
  final boundary = GlobalKey();
  final dabs = <Dab>[];
  Timer? timer;
  Brush brush = Brush.wave;
  Color color = Vx.cyan;
  VoiceFrame frame = const VoiceFrame(0, 0, 0);
  int tick = 0;

  void toggle() {
    if (timer != null) {
      timer!.cancel();
      setState(() => timer = null);
      return;
    }
    setState(() {
      timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
        setState(() {
          tick++;
          frame = source.read(tick * 0.05);
          final jitter = math.sin(tick * 2.0) * (1 - frame.stability) * 0.15;
          dabs.add(Dab(Offset((tick % 200) / 200, 1 - frame.pitch + jitter),
              3 + frame.volume * 14, color, brush));
          if (dabs.length > 1500) dabs.removeAt(0);
        });
      });
    });
  }

  Future<void> export() async {
    final render = boundary.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await render.toImage(pixelRatio: 2);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    if (data == null || !mounted) return;
    if (widget.onExport != null) await widget.onExport!(data.buffer.asUint8List());
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(widget.onExport == null
            ? 'PNG created, but file saving is not connected yet'
            : 'PNG exported')));
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => VxPage(children: [
        const PageHeader('Voice Painting Studio', 'Paint with your voice. Demo audio only.'),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration:
              BoxDecoration(borderRadius: BorderRadius.circular(20)),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Vx.violet.withOpacity(0.3)),
          ),
          child: RepaintBoundary(
            key: boundary,
            child: Container(
              height: MediaQuery.of(context).size.width < 600 ? 300 : 380,
              color: Vx.surface,
              child: ClipRect(child: CustomPaint(painter: _Art(dabs))),
            ),
          ),
        ),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final b in Brush.values)
            ChoiceChip(
              label: Text('${b.name} brush'),
              selected: brush == b,
              onSelected: (_) => setState(() => brush = b),
            ),
          for (final c in const [Vx.cyan, Vx.blue, Vx.violet, Vx.pink])
            InkWell(
              customBorder: const CircleBorder(),
              onTap: () => setState(() => color = c),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: CircleAvatar(
                  backgroundColor: c,
                  child: color == c
                      ? const Icon(Icons.check_rounded, color: Vx.bg)
                      : null,
                ),
              ),
            ),
        ]),
        EvenGrid(minWidth: 96, children: [
          Metric('Pitch', '${(frame.pitch * 100).round()}%'),
          Metric('Volume', '${(frame.volume * 100).round()}%'),
          Metric('Steadiness', '${(frame.stability * 100).round()}%'),
        ]),
        GradientButton(timer == null ? 'Start demo' : 'Stop',
            icon: timer == null ? Icons.mic_rounded : Icons.stop_rounded, onTap: toggle),
        Wrap(alignment: WrapAlignment.center, spacing: 12, children: [
          GradientButton('Clear',
              icon: Icons.delete_outline_rounded,
              kind: ButtonKind.secondary,
              onTap: () => setState(dabs.clear)),
          GradientButton('Export PNG',
              icon: Icons.download_rounded,
              kind: ButtonKind.secondary,
              onTap: export),
        ]),
      ]);
}

class _Art extends CustomPainter {
  _Art(this.dabs);
  final List<Dab> dabs;
  @override
  void paint(Canvas canvas, Size s) {
    Offset at(Dab d) => Offset(d.pos.dx * s.width, d.pos.dy * s.height);
    for (var i = 0; i < dabs.length; i++) {
      final d = dabs[i];
      final p = Paint()..color = d.color;
      if (d.brush == Brush.wave) {
        if (i > 0 && dabs[i - 1].pos.dx < d.pos.dx) {
          canvas.drawLine(at(dabs[i - 1]), at(d),
              p..strokeWidth = d.size / 2..strokeCap = StrokeCap.round);
        }
      } else if (d.brush == Brush.glow) {
        p.maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
        canvas.drawCircle(at(d), d.size, p..color = d.color.withOpacity(0.5));
      } else if (i % 4 == 0) {
        canvas.drawCircle(at(d), d.size * 1.5,
            p..style = PaintingStyle.stroke..strokeWidth = 2);
      }
    }
  }

  @override
  bool shouldRepaint(_Art old) => true;
}