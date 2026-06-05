import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pet_mood.dart';

/// Versión v3 del DataPet animado.
///
/// Características nuevas:
/// - Morfologías distintas por TIPO (lumis/pixo/numo).
/// - Etapa de evolución modifica forma, tamaño y ornamentos.
/// - Accesorio opcional (gafas, gorro, halo, casco).
/// - Modo nocturno (`isSleeping`): ojos cerrados, ZZZ flotantes, respiración lenta.
/// - Reacción táctil: tap = squash, double-tap = giro + chispas.
class AnimatedDataPet extends StatefulWidget {
  final String tipo;
  final PetMood mood;
  final int evolutionStage;
  final double size;
  final String? accessoryId;
  final bool isSleeping;
  final bool interactive;
  final VoidCallback? onTap;
  final double tiltX;
  final double tiltY;

  const AnimatedDataPet({
    super.key,
    required this.tipo,
    this.mood = PetMood.idle,
    this.evolutionStage = 1,
    this.size = 120,
    this.accessoryId,
    this.isSleeping = false,
    this.interactive = false,
    this.onTap,
    this.tiltX = 0,
    this.tiltY = 0,
  });

  @override
  State<AnimatedDataPet> createState() => _AnimatedDataPetState();
}

class _AnimatedDataPetState extends State<AnimatedDataPet>
    with TickerProviderStateMixin {
  late final AnimationController _breath;
  late final AnimationController _orbit;
  late final AnimationController _pulse;
  late final AnimationController _blink;
  late final AnimationController _tap; // squash on tap
  late final AnimationController _spin; // double tap spin
  bool _sparkles = false;

  @override
  void initState() {
    super.initState();
    final breathDur = widget.isSleeping
        ? const Duration(seconds: 8)
        : const Duration(seconds: 4);
    _breath = AnimationController(vsync: this, duration: breathDur)..repeat();
    _orbit = AnimationController(
        vsync: this, duration: const Duration(seconds: 12))
      ..repeat();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1600))
      ..repeat(reverse: true);
    _blink = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 240));
    _tap = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 380));
    _spin = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 850));
    _scheduleBlink();
  }

  @override
  void didUpdateWidget(covariant AnimatedDataPet old) {
    super.didUpdateWidget(old);
    if (old.isSleeping != widget.isSleeping) {
      _breath.duration = widget.isSleeping
          ? const Duration(seconds: 8)
          : const Duration(seconds: 4);
      _breath.repeat();
    }
  }

  void _scheduleBlink() async {
    if (!mounted) return;
    final base = widget.isSleeping ? 6000 : 2400;
    await Future.delayed(Duration(milliseconds: base + Random().nextInt(3000)));
    if (!mounted) return;
    if (widget.isSleeping) {
      _scheduleBlink();
      return;
    }
    await _blink.forward(from: 0);
    if (!mounted) return;
    await _blink.reverse();
    _scheduleBlink();
  }

  void _onTap() {
    if (!widget.interactive) return;
    HapticFeedback.lightImpact();
    _tap.forward(from: 0).then((_) => _tap.reverse());
    widget.onTap?.call();
  }

  void _onDoubleTap() {
    if (!widget.interactive) return;
    HapticFeedback.mediumImpact();
    setState(() => _sparkles = true);
    _spin.forward(from: 0).then((_) {
      if (!mounted) return;
      setState(() => _sparkles = false);
    });
  }

  @override
  void dispose() {
    _breath.dispose();
    _orbit.dispose();
    _pulse.dispose();
    _blink.dispose();
    _tap.dispose();
    _spin.dispose();
    super.dispose();
  }

  Color get _primary => switch (widget.tipo) {
        'lumis' => const Color(0xFF7B2FFF),
        'pixo' => const Color(0xFF00E5FF),
        'numo' => const Color(0xFFFF6B35),
        _ => const Color(0xFF7B2FFF),
      };

  Color get _secondary => switch (widget.tipo) {
        'lumis' => const Color(0xFFE040FB),
        'pixo' => const Color(0xFF18FFFF),
        'numo' => const Color(0xFFFFD93D),
        _ => const Color(0xFFE040FB),
      };

  @override
  Widget build(BuildContext context) {
    final widgetSize = widget.size;
    final core = AnimatedBuilder(
      animation: Listenable.merge(
          [_breath, _orbit, _pulse, _blink, _tap, _spin]),
      builder: (ctx, _) {
        final tap = _tap.value; // 0..1
        final scaleY = 1.0 - tap * 0.12;
        final scaleX = 1.0 + tap * 0.08;
        final rotation = _spin.value * 2 * pi;
        return Transform.translate(
          offset: Offset(widget.tiltX * 14, widget.tiltY * 10),
          child: Transform.rotate(
            angle: rotation,
            child: Transform.scale(
              scaleX: scaleX,
              scaleY: scaleY,
              child: CustomPaint(
                size: Size.square(widgetSize),
                painter: _PetPainter(
                  tipo: widget.tipo,
                  primary: _primary,
                  secondary: _secondary,
                  breathT: _breath.value,
                  orbitT: _orbit.value,
                  pulseT: _pulse.value,
                  blinkT: widget.isSleeping ? 1.0 : _blink.value,
                  mood: widget.mood,
                  stage: widget.evolutionStage.clamp(1, 3),
                  accessoryId: widget.accessoryId,
                  isSleeping: widget.isSleeping,
                  sparkles: _sparkles,
                  spinT: _spin.value,
                ),
              ),
            ),
          ),
        );
      },
    );
    if (!widget.interactive) return core;
    return GestureDetector(
      onTap: _onTap,
      onDoubleTap: _onDoubleTap,
      behavior: HitTestBehavior.opaque,
      child: core,
    );
  }
}

class _PetPainter extends CustomPainter {
  final String tipo;
  final Color primary;
  final Color secondary;
  final double breathT;
  final double orbitT;
  final double pulseT;
  final double blinkT;
  final PetMood mood;
  final int stage;
  final String? accessoryId;
  final bool isSleeping;
  final bool sparkles;
  final double spinT;

  _PetPainter({
    required this.tipo,
    required this.primary,
    required this.secondary,
    required this.breathT,
    required this.orbitT,
    required this.pulseT,
    required this.blinkT,
    required this.mood,
    required this.stage,
    required this.accessoryId,
    required this.isSleeping,
    required this.sparkles,
    required this.spinT,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final c = Offset(s / 2, s / 2);
    final bob = sin(breathT * 2 * pi) * s * (isSleeping ? 0.012 : 0.018);
    final center = c.translate(0, bob);

    // Stage size multiplier: stage 1 normal, 2 +5%, 3 +12%.
    final stageScale = 1.0 + (stage - 1) * 0.06;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(stageScale);
    canvas.translate(-center.dx, -center.dy);

    _drawAura(canvas, center, s);

    switch (tipo) {
      case 'pixo':
        _drawPixo(canvas, center, s);
        break;
      case 'numo':
        _drawNumo(canvas, center, s);
        break;
      case 'lumis':
      default:
        _drawLumis(canvas, center, s);
    }

    _drawEvolutionOrnaments(canvas, center, s);
    canvas.restore();

    _drawAccessory(canvas, center, s);
    if (isSleeping) _drawSleepZ(canvas, center, s);
    if (sparkles) _drawSparkles(canvas, center, s);
  }

  void _drawAura(Canvas canvas, Offset c, double s) {
    final aura = Paint()
      ..color = primary.withValues(
          alpha: (isSleeping ? 0.08 : 0.16) + pulseT * 0.16)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.16);
    canvas.drawCircle(c, s * 0.45 + pulseT * s * 0.04, aura);
  }

  // ───────────────────────────── LUMIS ─────────────────────────────
  void _drawLumis(Canvas canvas, Offset c, double s) {
    // Etapa 1: 4 nodos. Etapa 2: 6. Etapa 3: 8 + segundo anillo.
    final nodeCount = stage == 1 ? 4 : (stage == 2 ? 6 : 8);
    final r = s * 0.22;
    final tokenR = s * (0.045 + (stage - 1) * 0.005);
    final List<Offset> nodes = List.generate(nodeCount, (i) {
      final a = (i / nodeCount) * 2 * pi + orbitT * 2 * pi * 0.15;
      return c.translate(cos(a) * r, sin(a) * r);
    });

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.008
      ..color = primary.withValues(alpha: 0.45);
    for (int i = 0; i < nodes.length; i++) {
      for (int j = i + 1; j < nodes.length; j++) {
        if ((i + j) % 2 == 0) {
          canvas.drawLine(nodes[i], nodes[j], linePaint);
        }
      }
    }

    final core = Paint()
      ..shader = RadialGradient(colors: [
        secondary,
        primary,
        primary.withValues(alpha: 0.4),
      ]).createShader(Rect.fromCircle(center: c, radius: s * 0.16));
    canvas.drawCircle(c, s * 0.16, core);

    final tokenPaint = Paint()
      ..shader = RadialGradient(colors: [
        secondary,
        primary,
      ]).createShader(Rect.fromCircle(center: nodes[0], radius: tokenR));
    for (final n in nodes) {
      canvas.drawCircle(n, tokenR, tokenPaint);
      canvas.drawCircle(n, tokenR * 0.45,
          Paint()..color = Colors.white.withValues(alpha: 0.7));
    }

    if (stage >= 3) {
      // Segundo anillo de tokens más pequeños.
      final r2 = s * 0.34;
      for (int i = 0; i < 4; i++) {
        final a = -orbitT * 2 * pi + (i / 4) * 2 * pi + pi / 4;
        final p = c.translate(cos(a) * r2, sin(a) * r2);
        canvas.drawCircle(p, tokenR * 0.6, tokenPaint);
      }
    }

    _drawFace(canvas, c, s);
  }

  // ───────────────────────────── PIXO ─────────────────────────────
  void _drawPixo(Canvas canvas, Offset c, double s) {
    final outerR = s * 0.32;
    final shell = Paint()
      ..shader = RadialGradient(colors: [
        primary.withValues(alpha: 0.9),
        primary.withValues(alpha: 0.3),
      ]).createShader(Rect.fromCircle(center: c, radius: outerR));
    canvas.drawCircle(c, outerR, shell);

    final scleraR = s * 0.26;
    canvas.drawCircle(
        c, scleraR, Paint()..color = Colors.white.withValues(alpha: 0.92));

    final irisR = s * (0.16 + (stage - 1) * 0.012);
    final irisPaint = Paint()
      ..shader = RadialGradient(colors: [
        secondary,
        primary,
        const Color(0xFF003B5C),
      ]).createShader(Rect.fromCircle(center: c, radius: irisR));
    canvas.drawCircle(c, irisR, irisPaint);

    final segCount = stage == 1 ? 8 : (stage == 2 ? 12 : 18);
    final segPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.005
      ..color = primary.withValues(alpha: 0.65);
    for (int i = 0; i < segCount; i++) {
      final a = (i / segCount) * 2 * pi + orbitT * 2 * pi * 0.3;
      final p1 = c.translate(cos(a) * irisR * 0.4, sin(a) * irisR * 0.4);
      final p2 = c.translate(cos(a) * irisR * 0.95, sin(a) * irisR * 0.95);
      canvas.drawLine(p1, p2, segPaint);
    }

    // Etapa 3: triángulos rotantes alrededor del iris (escudos).
    if (stage >= 3) {
      final shieldR = s * 0.21;
      final shieldPaint = Paint()
        ..color = secondary.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.006;
      for (int i = 0; i < 3; i++) {
        final a = orbitT * 2 * pi + (i / 3) * 2 * pi;
        final p = c.translate(cos(a) * shieldR, sin(a) * shieldR);
        final tri = Path()
          ..moveTo(p.dx, p.dy - s * 0.018)
          ..lineTo(p.dx - s * 0.018, p.dy + s * 0.012)
          ..lineTo(p.dx + s * 0.018, p.dy + s * 0.012)
          ..close();
        canvas.drawPath(tri, shieldPaint);
      }
    }

    final pupilR = s * (0.052 + pulseT * 0.005);
    final pupilDeform = 1.0 - blinkT * 0.85;
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.scale(1.0, pupilDeform);
    canvas.drawCircle(
        Offset.zero, pupilR, Paint()..color = const Color(0xFF0A0A1A));
    canvas.drawCircle(
        Offset(-pupilR * 0.3, -pupilR * 0.3),
        pupilR * 0.35,
        Paint()..color = Colors.white.withValues(alpha: 0.9));
    canvas.restore();

    final lidPaint = Paint()..color = primary.withValues(alpha: 0.95);
    if (blinkT > 0) {
      final lidH = scleraR * blinkT;
      canvas.drawRect(
          Rect.fromLTWH(c.dx - scleraR, c.dy - scleraR, scleraR * 2, lidH),
          lidPaint);
      canvas.drawRect(
          Rect.fromLTWH(
              c.dx - scleraR, c.dy + scleraR - lidH, scleraR * 2, lidH),
          lidPaint);
    }
  }

  // ───────────────────────────── NUMO ─────────────────────────────
  void _drawNumo(Canvas canvas, Offset c, double s) {
    final sides = stage == 1 ? 4 : (stage == 2 ? 6 : 8);
    final r = s * 0.28;

    final path = Path();
    for (int i = 0; i < sides; i++) {
      final a = pi / sides + i * (2 * pi / sides);
      final p = c.translate(cos(a) * r, sin(a) * r);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();

    final body = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, primary.withValues(alpha: 0.6)],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    canvas.drawPath(path, body);

    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.01
      ..color = secondary.withValues(alpha: 0.85);
    canvas.drawPath(path, border);

    final barPaint = Paint()..color = Colors.white.withValues(alpha: 0.85);
    final bars = stage == 1 ? 3 : (stage == 2 ? 4 : 5);
    final barW = s * 0.022;
    final barGap = s * 0.012;
    final baseY = c.dy + s * 0.05;
    final startX = c.dx - ((bars - 1) / 2) * (barW + barGap) - barW / 2;
    for (int i = 0; i < bars; i++) {
      final h = s * (0.05 + 0.05 * sin(orbitT * 2 * pi + i));
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(startX + i * (barW + barGap), baseY - h, barW, h),
              Radius.circular(barW * 0.3)),
          barPaint);
    }

    _drawFace(canvas, c.translate(0, -s * 0.06), s, mouthY: -s * 0.02);
  }

  // ───────────────────────────── ROSTRO ─────────────────────────────
  void _drawFace(Canvas canvas, Offset c, double s,
      {double mouthY = 0.08}) {
    final eyeR = s * 0.038;
    final eyeY = c.dy - s * 0.05;
    final eyeOffset = s * 0.085;

    if (isSleeping) {
      // Ojos cerrados (líneas curvas) y boquita relajada.
      final paint = Paint()
        ..color = const Color(0xFF0A0A1A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.012;
      for (final ex in [-eyeOffset, eyeOffset]) {
        final rect = Rect.fromCenter(
            center: Offset(c.dx + ex, eyeY),
            width: eyeR * 1.8,
            height: eyeR * 1.0);
        canvas.drawArc(rect, 0, pi, false, paint);
      }
      return;
    }

    final eyePaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(c.dx - eyeOffset, eyeY), eyeR, eyePaint);
    canvas.drawCircle(Offset(c.dx + eyeOffset, eyeY), eyeR, eyePaint);

    if (mood == PetMood.feliz) {
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..color = const Color(0xFF0A0A1A)
        ..strokeWidth = s * 0.014;
      final rect1 = Rect.fromCenter(
          center: Offset(c.dx - eyeOffset, eyeY),
          width: eyeR * 1.6,
          height: eyeR * 1.6);
      final rect2 = Rect.fromCenter(
          center: Offset(c.dx + eyeOffset, eyeY),
          width: eyeR * 1.6,
          height: eyeR * 1.6);
      canvas.drawArc(rect1, pi, pi, false, p);
      canvas.drawArc(rect2, pi, pi, false, p);
    } else {
      final pupilR = s * 0.018;
      double dx = 0, dy = 0;
      if (mood == PetMood.pensando) {
        dx = sin(orbitT * 2 * pi) * eyeR * 0.4;
        dy = cos(orbitT * 2 * pi) * eyeR * 0.3;
      }
      final pupilHeight = 1.0 - blinkT * 0.85;
      final pupilPaint = Paint()..color = const Color(0xFF0A0A1A);
      for (final ex in [-eyeOffset, eyeOffset]) {
        canvas.save();
        canvas.translate(c.dx + ex + dx, eyeY + dy);
        canvas.scale(1.0, pupilHeight);
        canvas.drawCircle(Offset.zero, pupilR, pupilPaint);
        canvas.restore();
      }
    }

    final mouthPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF0A0A1A).withValues(alpha: 0.65)
      ..strokeWidth = s * 0.014;
    final mouthRect = Rect.fromCenter(
        center: Offset(c.dx, c.dy + s * mouthY),
        width: s * 0.11,
        height: s * 0.055);
    final isSmile = mood == PetMood.feliz || mood == PetMood.idle;
    canvas.drawArc(mouthRect, isSmile ? 0 : pi, pi, false, mouthPaint);
  }

  // ───────────────────────────── EVOLUCIÓN ─────────────────────────────
  void _drawEvolutionOrnaments(Canvas canvas, Offset c, double s) {
    if (stage >= 2) {
      final orbitR = s * 0.4;
      for (int i = 0; i < 5; i++) {
        final a = orbitT * 2 * pi + (i / 5) * 2 * pi;
        final p = c.translate(cos(a) * orbitR, sin(a) * orbitR * 0.5);
        canvas.drawCircle(
            p,
            s * 0.012,
            Paint()
              ..color = secondary.withValues(alpha: 0.85)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.01));
      }
    }
    if (stage >= 3) {
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.008
        ..shader = SweepGradient(
          colors: [
            primary.withValues(alpha: 0.0),
            secondary,
            primary.withValues(alpha: 0.0),
          ],
          startAngle: 0,
          endAngle: 2 * pi,
          transform: GradientRotation(orbitT * 2 * pi),
        ).createShader(Rect.fromCircle(center: c, radius: s * 0.46));
      canvas.drawCircle(c, s * 0.46, ring);

      final orbitR = s * 0.42;
      for (int i = 0; i < 3; i++) {
        final a = -orbitT * 2 * pi + (i / 3) * 2 * pi;
        final p = c.translate(cos(a) * orbitR * 0.6, sin(a) * orbitR);
        canvas.drawCircle(
            p,
            s * 0.015,
            Paint()
              ..color = primary.withValues(alpha: 0.9)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.012));
      }
    }
  }

  // ───────────────────────────── ACCESORIOS ─────────────────────────────
  void _drawAccessory(Canvas canvas, Offset c, double s) {
    if (accessoryId == null) return;
    switch (accessoryId) {
      case 'glasses':
        _drawGlasses(canvas, c, s);
        break;
      case 'hat':
        _drawHat(canvas, c, s);
        break;
      case 'halo':
        _drawHalo(canvas, c, s);
        break;
      case 'helmet':
        _drawHelmet(canvas, c, s);
        break;
    }
  }

  void _drawGlasses(Canvas canvas, Offset c, double s) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.012
      ..color = const Color(0xFF0A0A1A);
    final fill = Paint()
      ..color = const Color(0xFF0A0A1A).withValues(alpha: 0.55);
    final y = c.dy - s * 0.05;
    final dx = s * 0.085;
    final r = s * 0.055;
    canvas.drawCircle(Offset(c.dx - dx, y), r, fill);
    canvas.drawCircle(Offset(c.dx + dx, y), r, fill);
    canvas.drawCircle(Offset(c.dx - dx, y), r, paint);
    canvas.drawCircle(Offset(c.dx + dx, y), r, paint);
    canvas.drawLine(Offset(c.dx - dx + r, y), Offset(c.dx + dx - r, y), paint);
  }

  void _drawHat(Canvas canvas, Offset c, double s) {
    final hatPaint = Paint()
      ..shader = LinearGradient(
        colors: [primary, secondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromCenter(
          center: Offset(c.dx, c.dy - s * 0.34),
          width: s * 0.4,
          height: s * 0.2));
    final brim = Rect.fromCenter(
        center: Offset(c.dx, c.dy - s * 0.28),
        width: s * 0.5,
        height: s * 0.04);
    canvas.drawRRect(
        RRect.fromRectAndRadius(brim, Radius.circular(s * 0.02)), hatPaint);
    final cap = Path()
      ..moveTo(c.dx - s * 0.16, c.dy - s * 0.28)
      ..lineTo(c.dx, c.dy - s * 0.46)
      ..lineTo(c.dx + s * 0.16, c.dy - s * 0.28)
      ..close();
    canvas.drawPath(cap, hatPaint);
    canvas.drawCircle(Offset(c.dx, c.dy - s * 0.46), s * 0.025,
        Paint()..color = secondary);
  }

  void _drawHalo(Canvas canvas, Offset c, double s) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.014
      ..shader = SweepGradient(
        colors: [const Color(0xFFFFD700), secondary, const Color(0xFFFFD700)],
        startAngle: 0,
        endAngle: 2 * pi,
        transform: GradientRotation(orbitT * 2 * pi),
      ).createShader(Rect.fromCircle(
          center: Offset(c.dx, c.dy - s * 0.38), radius: s * 0.12));
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(c.dx, c.dy - s * 0.38),
            width: s * 0.24,
            height: s * 0.08),
        paint);
  }

  void _drawHelmet(Canvas canvas, Offset c, double s) {
    final paint = Paint()
      ..shader = LinearGradient(colors: [
        const Color(0xFF8E9AAF),
        const Color(0xFF4D5567),
      ]).createShader(Rect.fromCircle(center: c, radius: s * 0.34));
    final visorPaint = Paint()
      ..color = secondary.withValues(alpha: 0.6);
    canvas.drawArc(
        Rect.fromCircle(center: c, radius: s * 0.34), pi, pi, true, paint);
    final visor = Rect.fromLTWH(
        c.dx - s * 0.22, c.dy - s * 0.08, s * 0.44, s * 0.06);
    canvas.drawRRect(
        RRect.fromRectAndRadius(visor, Radius.circular(s * 0.02)),
        visorPaint);
  }

  // ───────────────────────────── DURMIENDO ─────────────────────────────
  void _drawSleepZ(Canvas canvas, Offset c, double s) {
    final t = (orbitT * 4) % 1.0;
    final base = c.translate(s * 0.28, -s * 0.28);
    for (int i = 0; i < 3; i++) {
      final localT = (t + i / 3) % 1.0;
      final pos =
          base.translate(localT * s * 0.18, -localT * s * 0.25);
      final alpha = (1.0 - localT).clamp(0.0, 1.0);
      final paint = TextPainter(
        textDirection: TextDirection.ltr,
        text: TextSpan(
          text: 'Z',
          style: TextStyle(
            fontSize: s * (0.08 + i * 0.015),
            color: secondary.withValues(alpha: alpha),
            fontWeight: FontWeight.bold,
          ),
        ),
      )..layout();
      paint.paint(canvas, pos);
    }
  }

  // ───────────────────────────── CHISPAS DOUBLE TAP ─────────────────────────────
  void _drawSparkles(Canvas canvas, Offset c, double s) {
    final n = 8;
    final p = Paint()..color = secondary.withValues(alpha: 1 - spinT);
    for (int i = 0; i < n; i++) {
      final a = (i / n) * 2 * pi;
      final dist = s * (0.18 + spinT * 0.32);
      final pos = c.translate(cos(a) * dist, sin(a) * dist);
      canvas.drawCircle(pos, s * 0.015 * (1 - spinT * 0.7), p);
    }
  }

  @override
  bool shouldRepaint(covariant _PetPainter old) =>
      old.breathT != breathT ||
      old.orbitT != orbitT ||
      old.pulseT != pulseT ||
      old.blinkT != blinkT ||
      old.mood != mood ||
      old.stage != stage ||
      old.tipo != tipo ||
      old.accessoryId != accessoryId ||
      old.isSleeping != isSleeping ||
      old.sparkles != sparkles ||
      old.spinT != spinT;
}
