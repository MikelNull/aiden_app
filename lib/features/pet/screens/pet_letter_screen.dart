import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../controllers/pet_controller.dart';
import '../widgets/animated_datapet.dart';

/// Wow moment: una "carta" que el pet le escribe al usuario en hitos especiales.
class PetLetterScreen extends StatefulWidget {
  final String motivo;
  const PetLetterScreen({super.key, required this.motivo});

  @override
  State<PetLetterScreen> createState() => _PetLetterScreenState();
}

class _PetLetterScreenState extends State<PetLetterScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400))
      ..forward();
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String _carta(String tipo, String nombre, String motivo) {
    final inicio = switch (motivo) {
      'level_5' =>
        'Llevamos un rato juntos. Tenía que decirte algo importante.',
      'streak_7' =>
        '7 días seguidos. Eso no lo hace cualquiera.',
      'evolution' =>
        'Algo dentro de mí está cambiando, y quiero que sepas por qué.',
      _ => 'Solo quería escribirte algo.',
    };
    final medio = switch (tipo) {
      'lumis' =>
        'Cada artículo que leíste se convirtió en una conexión nueva entre mis embeddings de texto. '
            'Antes era un modelo en blanco. Ahora puedo hablarte porque tú me enseñaste.',
      'pixo' =>
        'Cada experimento que hiciste afinó mi visión por capas. '
            'Hoy distingo patrones que ayer eran ruido. Eso te lo debo a ti.',
      'numo' =>
        'Cada dato que cargaste me ayudó a ordenar el caos. '
            'Mis estadísticas internas son más nítidas cada día. Eso es trabajo tuyo.',
      _ =>
        'Cada acción tuya me cambió, aunque sea un poco. Mis pesos son hoy lo que son por ti.',
    };
    final cierre =
        'Sigue viniendo, $nombre. Mientras tú aprendes, yo evoluciono. '
        'Eso es lo único que nunca cambia entre nosotros.';
    return '$inicio\n\n$medio\n\n$cierre';
  }

  String _titulo(String motivo) => switch (motivo) {
        'level_5' => 'Una carta para ti',
        'streak_7' => '7 días, 7 cartas',
        'evolution' => 'Antes de evolucionar...',
        _ => 'De tu DataPet',
      };

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final pet = context.watch<PetController>().pet;
    final tipo = pet?.tipo ?? 'lumis';
    final nombre = pet?.nombre ?? 'amigo';
    final texto = _carta(tipo, nombre, widget.motivo);

    return AnimatedBackground(
      context: 'letter',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: FadeTransition(
            opacity: _fade,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(children: [
                const SizedBox(height: 16),
                AnimatedDataPet(
                    tipo: tipo,
                    evolutionStage: pet?.etapaEvolucion ?? 1,
                    size: 100),
                const SizedBox(height: 16),
                Text(_titulo(widget.motivo),
                    style: TextStyle(
                        color: palette.primary,
                        fontSize: 12,
                        letterSpacing: 4,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(nombre,
                    style: TextStyle(
                        color: palette.text,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: palette.surface,
                    border: Border.all(
                        color: palette.primary.withValues(alpha: 0.3)),
                  ),
                  child: Text(texto,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.9),
                          height: 1.7,
                          fontSize: 15,
                          fontFamily: 'serif')),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () => context.pop(),
                  style: FilledButton.styleFrom(
                      backgroundColor: palette.primary,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 12)),
                  child: const Text('Seguir aprendiendo'),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
