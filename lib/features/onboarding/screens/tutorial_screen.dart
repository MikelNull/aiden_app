import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';

class _TutorialStep {
  final IconData icon;
  final String title;
  final String body;
  const _TutorialStep(this.icon, this.title, this.body);
}

const _steps = <_TutorialStep>[
  _TutorialStep(
    Icons.pets,
    'Tu DataPet',
    'Tu mascota digital evoluciona con lo que aprendes. Léela, juega y verás cambiar su forma, sus stats y su humor.',
  ),
  _TutorialStep(
    Icons.menu_book,
    'Biblioteca interactiva',
    'Artículos, quizzes, glosario y rutas de aprendizaje organizados en 3 categorías: Ciencia de Datos, Ciberseguridad y Agentes IA.',
  ),
  _TutorialStep(
    Icons.flag_outlined,
    'Campaña DataVerse',
    'Mundos narrativos con misiones. Cada misión te lleva a un artículo y te recompensa con XP, evolución y desbloqueos.',
  ),
  _TutorialStep(
    Icons.shield_outlined,
    'Minijuegos',
    'Defend the Network, simulador de phishing y de contraseñas: practica conceptos jugando.',
  ),
  _TutorialStep(
    Icons.local_fire_department_outlined,
    'Rachas y hábito',
    'Vuelve cada día para mantener tu racha y desbloquear contenidos especiales. Te lo recordamos con notificaciones suaves.',
  ),
];

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});
  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  final _ctrl = PageController();
  int _i = 0;

  Future<void> _finish() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('tutorial_seen', true);
    if (mounted) context.go('/');
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return AnimatedBackground(
      context: 'onboarding',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _finish,
                  child: Text('Saltar',
                      style: TextStyle(color: palette.text.withValues(alpha: 0.6))),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _ctrl,
                  itemCount: _steps.length,
                  onPageChanged: (i) => setState(() => _i = i),
                  itemBuilder: (ctx, i) => _slide(_steps[i], palette),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_steps.length, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _i ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _i
                          ? palette.primary
                          : palette.text.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      if (_i >= _steps.length - 1) {
                        _finish();
                      } else {
                        _ctrl.nextPage(
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeOut);
                      }
                    },
                    style: FilledButton.styleFrom(
                        backgroundColor: palette.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14)),
                    child: Text(_i >= _steps.length - 1
                        ? 'Empezar'
                        : 'Siguiente'),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _slide(_TutorialStep step, AppPalette palette) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [palette.primary, palette.secondary],
              ),
            ),
            child: Icon(step.icon, color: Colors.white, size: 70),
          ),
          const SizedBox(height: 32),
          Text(step.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: palette.text,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(step.body,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: palette.text.withValues(alpha: 0.7),
                  fontSize: 15,
                  height: 1.5)),
        ],
      ),
    );
  }
}
