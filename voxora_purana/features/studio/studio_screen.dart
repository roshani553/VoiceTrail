import 'package:flutter/material.dart';

import '../../core/widgets/lav.dart';
import '../game/game_screen.dart';

typedef Dot = ({double y, double v, Color color, int brush, double size});

class StudioScreen extends StatefulWidget {
  const StudioScreen({super.key});

  @override
  State<StudioScreen> createState() => _StudioScreenState();
}

class _StudioScreenState extends State<StudioScreen> {
  static const colors = [lEdge, cEdge, Color(0xFF4FA8D8), Color(0xFF4DB894)];
  static const brushes = ['Dots', 'Ribbon', 'Sparkle'];
  final _dots = <Dot>[];
  Color _color = lEdge;
  int _brush = 0;
  double _size = 6;
  late final Mic _mic = Mic(_add);

  void _add(double v, double? pitch, double dt) {
    final y = pitch == null ? v : ((pitch - 80) / 420).clamp(0.0, 1.0);
    _dots.add((y: y, v: v, color: _color, brush: _brush, size: _size));
    if (_dots.length > 200) _dots.removeAt(0);
  }

  @override
  void dispose() {
    _mic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _mic,
        builder: (context, _) => LavPage(children: [
          Text('Echo Studio', textAlign: TextAlign.center, style: head(30)),
          Text('Pitch moves the line, volume makes it bigger.', textAlign: TextAlign.center, style: body()),
          LavCard(
            child: Column(children: [
              Text(_mic.message, textAlign: TextAlign.center, style: body()),
              Container(height: (MediaQuery.sizeOf(context).height * 0.42).clamp(260.0, 460.0), width: double.infinity, color: Colors.white, child: ClipRect(child: CustomPaint(painter: _Canvas(_dots)))),
              const SizedBox(height: 8),
              LinearProgressIndicator(value: _mic.live ? _mic.volume : 0, color: lEdge, backgroundColor: Colors.white),
              Text('Pitch ${_mic.pitch?.round() ?? '--'} Hz', style: body()),
            ]),
          ),
          Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: [
            for (var i = 0; i < brushes.length; i++)
              ChoiceChip(label: Text(brushes[i]), selected: _brush == i, onSelected: (_) => setState(() => _brush = i)),
            for (final c in colors)
              IconButton(icon: Icon(_color == c ? Icons.check_circle : Icons.circle, color: c), onPressed: () => setState(() => _color = c)),
          ]),
          Text('Brush size ${_size.round()}', textAlign: TextAlign.center, style: body()),
          Slider(value: _size, min: 3, max: 16, activeColor: lEdge, onChanged: (v) => setState(() => _size = v)),
          Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 10, children: [
            if (!_mic.on) LavButton('Start', _mic.start),
            if (_mic.on) LavButton(_mic.live ? 'Pause' : 'Resume', _mic.togglePause),
            if (_mic.on) LavButton('Stop', _mic.stop),
            LavButton('Clear', () => setState(_dots.clear)),
          ]),
        ]),
      );
}

class _Canvas extends CustomPainter {
  _Canvas(this.dots);
  final List<Dot> dots;

  @override
  void paint(Canvas canvas, Size size) {
    Offset at(int i) => Offset(size.width * i / 200, size.height * (1 - dots[i].y * 0.9) - 10);
    for (var i = 0; i < dots.length; i++) {
      final d = dots[i];
      if (d.v <= 0.08) continue;
      final r = d.size * (0.4 + d.v);
      final p = Paint()
        ..color = d.color.withValues(alpha: 0.8)
        ..strokeWidth = r
        ..strokeCap = StrokeCap.round;
      if (d.brush == 0) {
        canvas.drawCircle(at(i), r, p);
      } else if (d.brush == 1) {
        if (i > 0) canvas.drawLine(at(i - 1), at(i), p);
      } else {
        p.strokeWidth = 2;
        for (final o in [Offset(r, 0), Offset(0, r), Offset(r * .7, r * .7), Offset(r * .7, -r * .7)]) {
          canvas.drawLine(at(i) - o, at(i) + o, p);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Canvas old) => true;
}