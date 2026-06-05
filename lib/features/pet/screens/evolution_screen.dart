import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/theme_provider.dart';
import '../widgets/animated_datapet.dart';

class EvolutionScreen extends StatelessWidget {
  final int fromStage;
  final int toStage;
  final String petTipo;
  const EvolutionScreen({
    super.key,
    required this.fromStage,
    required this.toStage,
    required this.petTipo,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ShaderMask(
                  shaderCallback: (r) => palette.primaryGradient.createShader(r),
                  child: Text(AppCopy.evolucionTitulo,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 4)),
                ),
                const SizedBox(height: 8),
                Text(AppCopy.evolucionSubtitulo,
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.7))),
                const SizedBox(height: 32),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      AnimatedDataPet(
                          tipo: petTipo,
                          evolutionStage: fromStage,
                          size: 100),
                      const Icon(Icons.arrow_forward,
                          color: Colors.white, size: 32),
                      AnimatedDataPet(
                          tipo: petTipo,
                          evolutionStage: toStage,
                          size: 140),
                    ]),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => context.pop(),
                    style: FilledButton.styleFrom(
                        backgroundColor: palette.primary,
                        padding:
                            const EdgeInsets.symmetric(vertical: 16)),
                    child: Text(AppCopy.evolucionBoton,
                        style: const TextStyle(fontSize: 16)),
                  ),
                ),
              ]),
        ),
      ),
    );
  }
}
