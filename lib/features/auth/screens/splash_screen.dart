import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../pet/controllers/pet_controller.dart';
import '../../pet/widgets/animated_datapet.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _fade;
  late final AnimationController _pulse;
  late final AnimationController _orbit;
  late final AnimationController _progress;
  double _loadProgress = 0;

  @override
  void initState() {
    super.initState();
    _fade = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..forward();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _orbit = AnimationController(
        vsync: this, duration: const Duration(seconds: 8))
      ..repeat();
    _progress = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2200))
      ..forward();
    _progress.addListener(() {
      if (mounted) setState(() => _loadProgress = _progress.value);
    });
    _decide();
  }

  Future<void> _decide() async {
    await Future.delayed(const Duration(milliseconds: 2400));
    if (!mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final seenTutorial = prefs.getBool('tutorial_seen') ?? false;
    final user = FirebaseAuth.instance.currentUser;
    if (!mounted) return;
    if (user == null) {
      context.go(!seenTutorial ? '/tutorial' : '/onboarding');
      return;
    }
    final petCtrl = context.read<PetController>();
    await petCtrl.loadPet(user.uid);
    if (!mounted) return;
    context.go(petCtrl.pet == null ? '/pet-selection' : '/home');
  }

  @override
  void dispose() {
    _fade.dispose();
    _pulse.dispose();
    _orbit.dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _orbit,
            builder: (context, child) => CustomPaint(
              painter: _SplashBgPainter(_orbit.value),
            ),
          ),
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (context, child) {
                      final s = 1.0 + _pulse.value * 0.06;
                      return Transform.scale(
                        scale: s,
                        child: Container(
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF7B2FFF)
                                    .withValues(alpha: 0.35 + _pulse.value * 0.2),
                                blurRadius: 40 + _pulse.value * 20,
                                spreadRadius: 4,
                              ),
                            ],
                            gradient: const RadialGradient(colors: [
                              Color(0xFF7B2FFF),
                              Color(0xFF3A1078),
                            ]),
                          ),
                          child: const Icon(Icons.hub_outlined,
                              color: Colors.white, size: 48),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 28),
                  ShaderMask(
                    shaderCallback: (r) => const LinearGradient(
                            colors: [Color(0xFF7B2FFF), Color(0xFF00E5FF)])
                        .createShader(r),
                    child: const Text('AIDEN',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 52,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 10)),
                  ),
                  const SizedBox(height: 8),
                  const Text('Awake. Adapt. Advance.',
                      style: TextStyle(
                          color: Color(0xFF9090B0),
                          fontSize: 11,
                          letterSpacing: 5)),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: 200,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: _loadProgress,
                        minHeight: 3,
                        backgroundColor: const Color(0xFF1A1A3A),
                        valueColor: const AlwaysStoppedAnimation(
                            Color(0xFF00E5FF)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _loadProgress < 1
                        ? 'Inicializando DataVerse…'
                        : 'Conectando con tu DataPet…',
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.45),
                        fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Consumer<PetController>(
              builder: (context, ctrl, child) {
                final pet = ctrl.pet;
                if (pet == null) return const SizedBox.shrink();
                return Center(
                  child: AnimatedDataPet(
                    tipo: pet.tipo,
                    size: 56,
                    evolutionStage: pet.etapaEvolucion,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashBgPainter extends CustomPainter {
  final double t;
  _SplashBgPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = Random(13);
    for (int i = 0; i < 40; i++) {
      final bx = rnd.nextDouble() * size.width;
      final by = (rnd.nextDouble() * size.height +
              sin(t * 2 * pi + i) * 30) %
          size.height;
      canvas.drawCircle(
          Offset(bx, by),
          1.5 + rnd.nextDouble(),
          Paint()
            ..color = Color.lerp(
                const Color(0xFF7B2FFF),
                const Color(0xFF00E5FF),
                rnd.nextDouble())!
                .withValues(alpha: 0.25));
    }
  }

  @override
  bool shouldRepaint(covariant _SplashBgPainter old) => old.t != t;
}
