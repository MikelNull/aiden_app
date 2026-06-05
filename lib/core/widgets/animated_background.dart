import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';
import '../../services/device_tilt_service.dart';

/// Fondo animado reactivo al contexto y a la inclinación del dispositivo.
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  final String context;
  const AnimatedBackground(
      {super.key, required this.child, this.context = 'home'});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 24))
      ..repeat();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(seconds: 4))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    final palette = context.watch<ThemeProvider>().palette;
    final reduce = context.watch<ThemeProvider>().reduceMotion;
    final tilt = context.watch<DeviceTiltService>();

    final tx = tilt.tiltX;
    final ty = tilt.tiltY;

    return Stack(children: [
      AnimatedBuilder(
        animation: Listenable.merge([_ctrl, _pulse]),
        builder: (context, child) => CustomPaint(
          size: Size.infinite,
          painter: _ReactiveBgPainter(
            t: _ctrl.value,
            pulse: _pulse.value,
            primary: palette.primary,
            secondary: palette.secondary,
            background: palette.background,
            contextKey: widget.context,
            tiltX: tx,
            tiltY: ty,
          ),
        ),
      ),
      if (!reduce)
        AnimatedBuilder(
          animation: _ctrl,
          builder: (context, child) => CustomPaint(
            size: Size.infinite,
            painter: _ParticleNetPainter(
              t: _ctrl.value,
              color: palette.secondary,
              tiltX: tx,
              tiltY: ty,
            ),
          ),
        ),
      widget.child,
    ]);
  }
}

class _ReactiveBgPainter extends CustomPainter {
  final double t;
  final double pulse;
  final Color primary;
  final Color secondary;
  final Color background;
  final String contextKey;
  final double tiltX;
  final double tiltY;

  _ReactiveBgPainter({
    required this.t,
    required this.pulse,
    required this.primary,
    required this.secondary,
    required this.background,
    required this.contextKey,
    required this.tiltX,
    required this.tiltY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * 0.5 + tiltX * 40;
    final cy = size.height * 0.35 + tiltY * 30;

    canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()
          ..shader = RadialGradient(
            center: Alignment(
                (cx / size.width) * 2 - 1, (cy / size.height) * 2 - 1),
            radius: 1.2,
            colors: [
              primary.withValues(alpha: 0.22 + pulse * 0.08),
              background,
              background,
            ],
          ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)));

    switch (contextKey) {
      case 'lab':
        _drawGrid(canvas, size, secondary.withValues(alpha: 0.08));
        break;
      case 'chat':
        _drawWaves(canvas, size, primary, secondary);
        break;
      case 'minijuego':
      case 'retos':
        _drawHexGrid(canvas, size, primary.withValues(alpha: 0.06));
        break;
      case 'biblioteca':
        _drawBooks(canvas, size, secondary.withValues(alpha: 0.05));
        break;
      default:
        _drawOrbs(canvas, size, cx, cy);
    }
  }

  void _drawOrbs(Canvas canvas, Size size, double cx, double cy) {
    for (int i = 0; i < 3; i++) {
      final a = t * 2 * pi + i * 2.1;
      final r = size.width * (0.25 + i * 0.08);
      final p = Offset(cx + cos(a) * r * 0.3, cy + sin(a) * r * 0.2);
      canvas.drawCircle(
          p,
          60 + pulse * 20 + i * 15,
          Paint()
            ..color = (i.isEven ? primary : secondary)
                .withValues(alpha: 0.07)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40));
    }
  }

  void _drawGrid(Canvas canvas, Size size, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 0.8;
    const step = 32.0;
    final off = (t * step * 2) % step;
    for (double x = -off; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = -off; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _drawWaves(Canvas canvas, Size size, Color c1, Color c2) {
    final path = Path();
    for (int w = 0; w < 3; w++) {
      path.reset();
      final baseY = size.height * (0.55 + w * 0.12);
      path.moveTo(0, baseY);
      for (double x = 0; x <= size.width; x += 8) {
        final y = baseY +
            sin((x / size.width * 4 * pi) + t * 2 * pi + w) * (12 + w * 6);
        path.lineTo(x, y);
      }
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();
      canvas.drawPath(
          path,
          Paint()
            ..color = (w.isEven ? c1 : c2).withValues(alpha: 0.04 + w * 0.02));
    }
  }

  void _drawHexGrid(Canvas canvas, Size size, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const r = 28.0;
    final h = r * sqrt(3);
    for (int row = -1; row < size.height / h + 2; row++) {
      for (int col = -1; col < size.width / (r * 1.5) + 2; col++) {
        final cx = col * r * 1.5 + (row.isOdd ? r * 0.75 : 0) + tiltX * 10;
        final cy = row * h + sin(t * 2 * pi + col) * 4;
        _hex(canvas, Offset(cx, cy), r, paint);
      }
    }
  }

  void _hex(Canvas canvas, Offset c, double r, Paint paint) {
    final path = Path();
    for (int i = 0; i < 6; i++) {
      final a = pi / 6 + i * pi / 3;
      final p = c.translate(cos(a) * r, sin(a) * r);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawBooks(Canvas canvas, Size size, Color color) {
    final paint = Paint()..color = color;
    for (int i = 0; i < 8; i++) {
      final x = (i / 8) * size.width + sin(t * 2 * pi + i) * 20;
      final h = 40 + (i % 3) * 15;
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(x, size.height - h - 20, 18, h.toDouble()),
              const Radius.circular(3)),
          paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ReactiveBgPainter old) =>
      old.t != t ||
      old.pulse != pulse ||
      old.tiltX != tiltX ||
      old.tiltY != tiltY ||
      old.contextKey != contextKey;
}

class _ParticleNetPainter extends CustomPainter {
  final double t;
  final Color color;
  final double tiltX;
  final double tiltY;

  _ParticleNetPainter({
    required this.t,
    required this.color,
    required this.tiltX,
    required this.tiltY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = Random(42);
    final pts = List.generate(18, (i) {
      final bx = rnd.nextDouble() * size.width;
      final by = rnd.nextDouble() * size.height;
      final drift = sin(t * 2 * pi + i) * 18;
      return Offset(bx + tiltX * 25 + drift, by + tiltY * 20 - drift);
    });

    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..strokeWidth = 0.8;
    for (int i = 0; i < pts.length; i++) {
      for (int j = i + 1; j < pts.length; j++) {
        if ((pts[i] - pts[j]).distance < 120) {
          canvas.drawLine(pts[i], pts[j], linePaint);
        }
      }
    }
    final dotPaint = Paint()..color = color.withValues(alpha: 0.35);
    for (final p in pts) {
      canvas.drawCircle(p, 2.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticleNetPainter old) =>
      old.t != t || old.tiltX != tiltX || old.tiltY != tiltY;
}
