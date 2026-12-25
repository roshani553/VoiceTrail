import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:voxora_engine/voxora_engine.dart' as engine;

import '../../features/game/game_screen.dart';

const lBg = Color(0xFFF6F4FB), lCard = Color(0xFFE9E4F7), lMain = Color(0xFFA996E8);
const lEdge = Color(0xFF8E78D6), lBorder = Color(0xFFDDD6F0);

class LavPage extends StatelessWidget {
  const LavPage({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Theme(
        data: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: lMain)),
        child: Material(
        color: lBg,
        child: CustomPaint(
          painter: _Dots(),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 860),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  builder: (_, t, child) => Opacity(
                    opacity: t,
                    child: Transform.translate(offset: Offset(0, 30 * (1 - t)), child: child),
                  ),
                  child: ListView(padding: const EdgeInsets.all(20), children: children),
                ),
              ),
            ),
          ),
        ),
        ),
      );
}

class _Dots extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = lBorder;
    for (var x = 10.0; x < size.width; x += 22) {
      for (var y = 10.0; y < size.height; y += 22) {
        canvas.drawCircle(Offset(x, y), 1.6, p);
      }
    }
  }

  @override
  bool shouldRepaint(_Dots old) => false;
}

/// Grows on hover and shrinks on press.
class Bouncy extends StatefulWidget {
  const Bouncy({super.key, required this.child});
  final Widget child;

  @override
  State<Bouncy> createState() => _BouncyState();
}

class _BouncyState extends State<Bouncy> {
  bool _hover = false, _down = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Listener(
          onPointerDown: (_) => setState(() => _down = true),
          onPointerUp: (_) => setState(() => _down = false),
          onPointerCancel: (_) => setState(() => _down = false),
          child: AnimatedScale(
            scale: _down ? 0.96 : (_hover ? 1.03 : 1),
            duration: const Duration(milliseconds: 150),
            child: widget.child,
          ),
        ),
      );
}

class LavCard extends StatelessWidget {
  const LavCard({super.key, required this.child, this.onTap});
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Stack(alignment: Alignment.topCenter, children: [
        PhysicalShape(
          clipper: TornClipper(),
          color: lCard,
          elevation: 4,
          shadowColor: lEdge,
          child: SizedBox(width: double.infinity, child: Padding(padding: const EdgeInsets.fromLTRB(16, 30, 16, 20), child: child)),
        ),
        Transform.rotate(angle: -0.05, child: Container(width: 90, height: 22, color: lMain.withValues(alpha: 0.6))),
      ]),
    );
    if (onTap == null) return card;
    return Bouncy(child: GestureDetector(onTap: onTap, child: card));
  }
}

class LavButton extends StatelessWidget {
  const LavButton(this.label, this.onTap, {super.key});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Bouncy(
        child: DecoratedBox(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), boxShadow: const [BoxShadow(color: lEdge, offset: Offset(0, 4))]),
          child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: lMain, foregroundColor: cHead, minimumSize: const Size(120, 48)),
            onPressed: onTap,
            child: Text(label),
          ),
        ),
      );
}

/// Shared microphone for Studio and Learn.
class Mic extends ChangeNotifier {
  Mic(this.onFrame);
  final void Function(double volume, double? pitch, double dt) onFrame;
  final _rec = AudioRecorder();
  final _samples = <double>[];
  final _smoother = engine.PitchSmoother();
  StreamSubscription<Uint8List>? _sub;
  bool live = false, on = false, _busy = false, _gone = false;
  String message = 'Mic off';
  double volume = 0;
  double? pitch;

  void _update() {
    if (!_gone) notifyListeners();
  }

  Future<void> start() async {
    if (_busy || on) return;
    _busy = true;
    try {
      if (!await _rec.hasPermission()) {
        message = 'Microphone blocked. Allow it in the browser, then try again.';
      } else if (!_gone) {
        final stream = await _rec.startStream(const RecordConfig(encoder: AudioEncoder.pcm16bits, sampleRate: 16000, numChannels: 1));
        _sub = stream.listen(_onData);
        on = live = true;
        message = 'Mic live';
      }
    } catch (_) {
      message = 'Could not use the microphone.';
    }
    _busy = false;
    _update();
  }

  void _onData(Uint8List bytes) {
    if (!live) return;
    final data = ByteData.sublistView(bytes);
    for (var i = 0; i + 1 < bytes.length; i += 2) {
      _samples.add(data.getInt16(i, Endian.little) / 32768);
    }
    while (live && _samples.length >= 1024) {
      final w = _samples.sublist(0, 1024);
      _samples.removeRange(0, 1024);
      volume = min(1.0, sqrt(w.fold(0.0, (a, s) => a + s * s) / 1024) * 6);
      pitch = _smoother.add(volume > 0.08 ? estimatePitch(w, 16000) : null);
      onFrame(volume, pitch, 1024 / 16000);
    }
    _update();
  }

  void togglePause() {
    live = !live;
    _samples.clear();
    message = live ? 'Mic live' : 'Paused';
    _update();
  }

  Future<void> stop() async {
    on = live = false;
    message = 'Stopped';
    volume = 0;
    pitch = null;
    _samples.clear();
    _update();
    await _sub?.cancel();
    await _rec.stop();
  }

  @override
  void dispose() {
    _gone = true;
    _sub?.cancel();
    _rec.dispose();
    super.dispose();
  }
}