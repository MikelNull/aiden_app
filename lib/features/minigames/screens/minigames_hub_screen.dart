import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/device_tilt_service.dart';
import '../../pet/controllers/pet_controller.dart';
import '../../pet/widgets/animated_datapet.dart';
import '../../pet/widgets/pet_mood.dart';

class MinigameEntry {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final String gateKey;
  final int minLevel;
  const MinigameEntry(this.id, this.title, this.subtitle, this.icon,
      this.route, this.gateKey, this.minLevel);
}

const _games = [
  MinigameEntry('phishing', 'Simulador Phishing', 'Detecta correos falsos',
      Icons.mark_email_read_outlined, '/minigames/phishing', 'chat', 5),
  MinigameEntry('password', 'Fortaleza de contraseña',
      'Entropía y tiempo de crackeo', Icons.password_outlined,
      '/minigames/password', 'chat', 5),
  MinigameEntry('defend', 'Defend the Network', 'Bloquea paquetes maliciosos',
      Icons.shield_outlined, '/defend-network', 'defend_network', 7),
  MinigameEntry('binary', 'Binary Blitz', 'Decimal → binario contra reloj',
      Icons.memory_outlined, '/minigames/binary', 'lab', 3),
  MinigameEntry('sql', 'SQL Spotter', '¿Vulnerable o seguro?',
      Icons.code_off_outlined, '/minigames/sql', 'lab', 4),
];

class MinigamesHubScreen extends StatelessWidget {
  const MinigamesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final pet = context.watch<PetController>().pet;
    final level = pet?.nivel ?? 1;
    final tilt = context.watch<DeviceTiltService>();

    return AnimatedBackground(
      context: 'minijuego',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: CustomScrollView(slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Arena DataVerse',
                        style: TextStyle(
                            color: palette.text,
                            fontSize: 26,
                            fontWeight: FontWeight.bold)),
                    Text('Entrena con tu DataPet · Nivel $level',
                        style: TextStyle(
                            color: palette.text.withValues(alpha: 0.6))),
                    const SizedBox(height: 16),
                    if (pet != null)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(colors: [
                            palette.primary.withValues(alpha: 0.2),
                            palette.surface,
                          ]),
                          border: Border.all(
                              color: palette.primary.withValues(alpha: 0.3)),
                        ),
                        child: Row(children: [
                          AnimatedDataPet(
                            tipo: pet.tipo,
                            size: 90,
                            evolutionStage: pet.etapaEvolucion,
                            mood: PetMood.feliz,
                            tiltX: tilt.tiltX,
                            tiltY: tilt.tiltY,
                            interactive: true,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              '${pet.nombre} te acompaña en cada reto. Sube de nivel para desbloquear más juegos.',
                              style: TextStyle(
                                  color: palette.text.withValues(alpha: 0.85),
                                  fontSize: 13,
                                  height: 1.4),
                            ),
                          ),
                        ]),
                      ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((ctx, i) {
                  final g = _games[i];
                  final unlocked = level >= g.minLevel;
                  return _gameCard(context, g, unlocked, palette, level);
                }, childCount: _games.length),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ]),
        ),
      ),
    );
  }

  Widget _gameCard(BuildContext context, MinigameEntry g, bool unlocked,
      AppPalette palette, int level) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: unlocked ? () => context.push(g.route) : null,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: unlocked
                      ? palette.primary.withValues(alpha: 0.35)
                      : palette.text.withValues(alpha: 0.1)),
            ),
            child: Row(children: [
              CircleAvatar(
                backgroundColor: unlocked
                    ? palette.primary.withValues(alpha: 0.18)
                    : palette.background,
                child: Icon(g.icon,
                    color: unlocked
                        ? palette.primary
                        : palette.text.withValues(alpha: 0.35)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(g.title,
                        style: TextStyle(
                            color: unlocked
                                ? palette.text
                                : palette.text.withValues(alpha: 0.45),
                            fontWeight: FontWeight.bold)),
                    Text(
                        unlocked
                            ? g.subtitle
                            : 'Desbloquea al nivel ${g.minLevel} (tienes $level)',
                        style: TextStyle(
                            color: palette.text.withValues(alpha: 0.55),
                            fontSize: 12)),
                  ],
                ),
              ),
              Icon(
                  unlocked ? Icons.play_circle_fill : Icons.lock_outline,
                  color: unlocked ? palette.secondary : palette.text.withValues(alpha: 0.3)),
            ]),
          ),
        ),
      ),
    );
  }
}
