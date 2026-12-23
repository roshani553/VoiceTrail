import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:record/record.dart';

import 'game_result_screen.dart';

const cBg = Color(0xFFFAF5F1), cCream = Color(0xFFF7E7D8), cPink = Color(0xFFF2A2BD);
const cEdge = Color(0xFFE88FAF), cTape = Color(0xFFF5AFC7), cBorder = Color(0xFFEAD9E1);
const cHead = Color(0xFF3F3744), cSub = Color(0xFF6D658A);

TextStyle head(double s) => GoogleFonts.fredoka(fontSize: s, fontWeight: FontWeight.w600, color: cHead, height: 1.25);
TextStyle body([double s = 16]) => GoogleFonts.nunito(fontSize: s, fontWeight: FontWeight.w600, color: cSub, height: 1.4);
TextStyle hand(double s) => GoogleFonts.caveat(fontSize: s, fontWeight: FontWeight.w700, color: cEdge);

enum GameMode {
  paint('Voice Painting', Icons.palette_rounded, 'Louder voice, higher trail.', 'Make sound and vary your volume. Score = how much of 30 s you used your voice.'),
  pitch('Pitch Training', Icons.music_note_rounded, 'Match the target note.', 'Hum the target note (any octave). Score = time on target in 30 s.'),
  breath('Steady Breath', Icons.air_rounded, 'Hold one smooth sound.', 'Hold a steady "aaaa". Score = your longest hold in 30 s.');

  const GameMode(this.title, this.icon, this.short, this.help);
  final String title, short, help;
  final IconData icon;
}

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScrapPage(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          Text('Choose how to play', textAlign: TextAlign.center, style: head(30)),
          Text('pick a little adventure', textAlign: TextAlign.center, style: hand(24)),
          for (final m in GameMode.values)
            PaperCard(
              child: Column(children: [
                Icon(m.icon, size: 64, color: cEdge),
                Text(m.title, textAlign: TextAlign.center, style: head(24)),
                Text(m.short, textAlign: TextAlign.center, style: body(17)),
                const SizedBox(height: 8),
                Text(m.help, textAlign: TextAlign.center, style: body(14)),
                const SizedBox(height: 14),
                PinkButton('Play', () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => GamePlay(m)))),
              ]),
            ),
        ],
      ),
    );
  }
}

class GamePlay extends StatefulWidget {
  const GamePlay(this.mode, {super.key});
  final GameMode mode;

  @override
  State<GamePlay> createState() => _GamePlayState();
}

enum Status { idle, starting, live, paused, denied, error }

class _GamePlayState extends State<GamePlay> {
  static const rate = 16000, window = 1024, limit = 30.0;
  static const targets = [180.0, 220.0, 260.0];
  final _mic = AudioRecorder();
  final _samples = <double>[];
  final _trail = <double>[];
  StreamSubscription<Uint8List>? _sub;
  Status _status = Status.idle;
  double _time = 0, _score = 0, _hold = 0, _volume = 0, _last = 0;
  double? _pitch;

  double get _target => targets[(_time ~/ 10) % targets.length];

  Future<void> _start() async {
    setState(() => _status = Status.starting);
    try {
      if (!await _mic.hasPermission()) {
        if (mounted) setState(() => _status = Status.denied);
        return;
      }
      final stream = await _mic.startStream(const RecordConfig(encoder: AudioEncoder.pcm16bits, sampleRate: rate, numChannels: 1));
      if (!mounted) return;
      _sub = stream.listen(_onAudio, onError: (_) => setState(() => _status = Status.error));
      setState(() {
        _status = Status.live;
        _time = _score = _hold = 0;
        _trail.clear();
        _samples.clear();
      });
    } catch (_) {
      if (mounted) setState(() => _status = Status.error);
    }
  }

  void _onAudio(Uint8List bytes) {
    if (_status != Status.live) return;
    final data = ByteData.sublistView(bytes);
    for (var i = 0; i + 1 < bytes.length; i += 2) {
      _samples.add(data.getInt16(i, Endian.little) / 32768);
    }
    while (_samples.length >= window && _time < limit) {
      final w = _samples.sublist(0, window);
      _samples.removeRange(0, window);
      _process(w);
    }
    setState(() {});
    if (_time >= limit) _finish();
  }

  void _process(List<double> w) {
    const dt = window / rate;
    _time += dt;
    _volume = min(1.0, sqrt(w.fold(0.0, (a, s) => a + s * s) / window) * 6);
    final voiced = _volume > 0.08;
    _pitch = voiced ? estimatePitch(w, rate) : null;
    _trail.add(_volume);
    if (_trail.length > 120) _trail.removeAt(0);
    switch (widget.mode) {
      case GameMode.paint:
        if (voiced) _score += dt;
      case GameMode.pitch:
        final p = _pitch;
        if (p != null) {
          final octaves = log(p / _target) / ln2;
          if ((octaves - octaves.round()).abs() < 0.12) _score += dt;
        }
      case GameMode.breath:
        _hold = voiced && (_volume - _last).abs() < 0.15 ? _hold + dt : 0;
        _score = max(_score, _hold);
    }
    _last = _volume;
  }

  Future<void> _release() async {
    await _sub?.cancel();
    _sub = null;
    await _mic.stop();
  }

  Future<void> _finish() async {
    setState(() => _status = Status.idle);
    await _release();
    if (!mounted) return;
    final again = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => GameResultScreen(mode: widget.mode, score: _score, time: _time)),
    );
    if (!mounted) return;
    if (again == true) {
      _start();
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _mic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final on = _status == Status.live || _status == Status.paused;
    final message = switch (_status) {
      Status.idle => 'Mic off',
      Status.starting => 'Asking for microphone…',
      Status.live => _volume > 0.08 ? 'Mic live: hearing you' : 'Mic live: waiting for sound',
      Status.paused => 'Paused',
      Status.denied => 'Microphone blocked. Allow it in browser or app settings, then press Start.',
      Status.error => 'Could not use the microphone. Check it and try again.',
    };
    return ScrapPage(
      child: ListView(padding: const EdgeInsets.all(20), children: [
        const Align(alignment: Alignment.centerLeft, child: BackButton(color: cHead)),
        Text(widget.mode.title, textAlign: TextAlign.center, style: head(28)),
        Text(widget.mode.help, textAlign: TextAlign.center, style: body()),
        PaperCard(
          child: Column(children: [
            Text(message, textAlign: TextAlign.center, style: body()),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: on ? _volume : 0, color: cPink, backgroundColor: Colors.white),
            SizedBox(height: 160, width: double.infinity, child: CustomPaint(painter: TrailPainter(_trail))),
            if (widget.mode == GameMode.pitch)
              Text('Target ${_target.round()} Hz · You ${_pitch?.round() ?? '--'} Hz', style: body()),
            Text('Score ${_score.toStringAsFixed(1)} s', style: head(24)),
            LinearProgressIndicator(value: min(1.0, _time / limit), color: cEdge, backgroundColor: Colors.white),
          ]),
        ),
        Wrap(alignment: WrapAlignment.center, spacing: 12, runSpacing: 12, children: [
          if (!on && _status != Status.starting) PinkButton('Start', _start),
          if (on) ...[
            PinkButton(_status == Status.live ? 'Pause' : 'Resume', () => setState(() {
              _status = _status == Status.live ? Status.paused : Status.live;
              _samples.clear();
            })),
            PinkButton('Stop', _finish),
          ],
        ]),
      ]),
    );
  }
}

/// Basic autocorrelation estimate. The ML teammate can replace this function.
double? estimatePitch(List<double> w, int rate) {
  var best = 0.6;
  int? bestLag;
  for (var lag = rate ~/ 500; lag <= rate ~/ 80; lag++) {
    var sum = 0.0, a = 0.0, b = 0.0;
    for (var i = 0; i + lag < w.length; i++) {
      sum += w[i] * w[i + lag];
      a += w[i] * w[i];
      b += w[i + lag] * w[i + lag];
    }
    final c = sum / (sqrt(a * b) + 1e-9);
    if (c > best + 0.02) {
      best = c;
      bestLag = lag;
    }
  }
  return bestLag == null ? null : rate / bestLag;
}

class ScrapPage extends StatelessWidget {
  const ScrapPage({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
        color: cBg,
        child: CustomPaint(
          painter: DotsPainter(),
          child: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 560), child: child))),
        ),
      );
}

class PaperCard extends StatelessWidget {
  const PaperCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Stack(alignment: Alignment.topCenter, children: [
          PhysicalShape(
            clipper: TornClipper(),
            color: cCream,
            elevation: 3,
            shadowColor: cBorder,
            child: SizedBox(width: double.infinity, child: Padding(padding: const EdgeInsets.fromLTRB(18, 30, 18, 22), child: child)),
          ),
          Transform.rotate(angle: -0.05, child: Container(width: 90, height: 22, color: cTape.withValues(alpha: 0.85))),
        ]),
      );
}

class PinkButton extends StatelessWidget {
  const PinkButton(this.label, this.onTap, {super.key});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), boxShadow: const [BoxShadow(color: cEdge, offset: Offset(0, 4))]),
        child: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: cPink, foregroundColor: cHead, minimumSize: const Size(110, 46)),
          onPressed: onTap,
          child: Text(label),
        ),
      );
}

class TornClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()..moveTo(0, 5);
    for (var x = 0.0; x < size.width; x += 16) {
      path..lineTo(x + 8, 0)..lineTo(x + 16, 5);
    }
    path.lineTo(size.width, size.height - 5);
    for (var x = size.width; x > 0; x -= 16) {
      path..lineTo(x - 8, size.height)..lineTo(x - 16, size.height - 5);
    }
    return path..close();
  }

  @override
  bool shouldReclip(TornClipper oldClipper) => false;
}

class DotsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = cBorder;
    for (var x = 10.0; x < size.width; x += 22) {
      for (var y = 10.0; y < size.height; y += 22) {
        canvas.drawCircle(Offset(x, y), 1.6, p);
      }
    }
  }

  @override
  bool shouldRepaint(DotsPainter old) => false;
}

class TrailPainter extends CustomPainter {
  TrailPainter(this.values);
  final List<double> values;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < values.length; i++) {
      final v = values[i];
      canvas.drawCircle(Offset(size.width * i / 120, size.height - 8 - v * (size.height - 16)), 3 + v * 5, Paint()..color = Color.lerp(cTape, cSub, v)!);
    }
  }

  @override
  bool shouldRepaint(TrailPainter old) => true;
}
