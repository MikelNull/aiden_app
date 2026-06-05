import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/pet_customization_service.dart';
import '../../../services/device_tilt_service.dart';
import '../../pet/controllers/pet_controller.dart';
import '../../pet/widgets/animated_datapet.dart';
import '../../pet/widgets/pet_mood.dart';

class PetDisplay extends StatefulWidget {
  final PetController controller;
  final VoidCallback? onPetTap;
  const PetDisplay({super.key, required this.controller, this.onPetTap});

  @override
  State<PetDisplay> createState() => _PetDisplayState();
}

class _PetDisplayState extends State<PetDisplay> {
  final _custom = PetCustomizationService();
  String? _accessory;

  @override
  void initState() {
    super.initState();
    _loadAccessory();
  }

  Future<void> _loadAccessory() async {
    final a = await _custom.getActive();
    if (mounted) {
      setState(() => _accessory = a == 'none' ? null : a);
    }
  }

  PetMood _mood() {
    if (widget.controller.isThinking) return PetMood.pensando;
    if (widget.controller.showHappy || widget.controller.emotion == 'feliz') {
      return PetMood.feliz;
    }
    return PetMood.idle;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final tilt = context.watch<DeviceTiltService>();
    final pet = widget.controller.pet;
    if (pet == null) {
      return Container(
        height: 220,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: palette.surface,
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    final progress = pet.xpParaSiguienteNivel == 0
        ? 0.0
        : (pet.xp / pet.xpParaSiguienteNivel).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            palette.surface,
            palette.surface.withValues(alpha: 0.6),
          ],
        ),
        border: Border.all(
            color: palette.petColor(pet.tipo).withValues(alpha: 0.3)),
      ),
      child: Column(children: [
        AnimatedDataPet(
            tipo: pet.tipo,
            mood: _mood(),
            evolutionStage: pet.etapaEvolucion,
            size: 140,
            accessoryId: _accessory,
            isSleeping: PetCustomizationService.shouldSleepNow(),
            interactive: true,
            tiltX: tilt.tiltX,
            tiltY: tilt.tiltY,
            onTap: widget.onPetTap),
        const SizedBox(height: 12),
        Text(pet.nombre,
            style: TextStyle(
                color: palette.text,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        Text('Nivel ${pet.nivel} — Etapa ${pet.etapaEvolucion}',
            style: TextStyle(
                color: palette.text.withValues(alpha: 0.6),
                fontSize: 12)),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: palette.background,
            valueColor: AlwaysStoppedAnimation(palette.petColor(pet.tipo)),
          ),
        ),
        const SizedBox(height: 4),
        Text('${pet.xp} / ${pet.xpParaSiguienteNivel} XP',
            style: TextStyle(
                color: palette.text.withValues(alpha: 0.5),
                fontSize: 11)),
      ]),
    );
  }
}
