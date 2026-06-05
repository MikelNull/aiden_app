import 'package:flutter/material.dart';
import '../models/pet_model.dart';
import 'animated_datapet.dart';

/// Tarjeta lista para capturar como imagen y compartir el DataPet.
class PetShareCard extends StatelessWidget {
  final PetModel pet;
  final String ownerName;

  const PetShareCard({super.key, required this.pet, required this.ownerName});

  @override
  Widget build(BuildContext context) {
    final color = _colorFor(pet.tipo);
    return Container(
      width: 380,
      height: 600,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0A0A1A),
            color.withValues(alpha: 0.4),
            const Color(0xFF0A0A1A),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(children: [
              const Text('AIDEN',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 8)),
              Text('DataPet de $ownerName',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 13,
                      letterSpacing: 2)),
            ]),
            AnimatedDataPet(
                tipo: pet.tipo,
                evolutionStage: pet.etapaEvolucion,
                size: 160),
            Column(children: [
              Text(pet.nombre,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(
                  '${pet.tipo.toUpperCase()} · Nivel ${pet.nivel} · Etapa ${pet.etapaEvolucion}',
                  style: TextStyle(
                      color: color,
                      fontSize: 12,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold)),
            ]),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.white.withValues(alpha: 0.08),
                border: Border.all(
                    color: Colors.white.withValues(alpha: 0.15)),
              ),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _stat('Conoc.', pet.stats['conocimiento'] ?? 50),
                    _stat('Precis.', pet.stats['precision'] ?? 50),
                    _stat('Datos', pet.stats['datos'] ?? 50),
                  ]),
            ),
            Text('aiden.app',
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 11,
                    letterSpacing: 3)),
          ]),
    );
  }

  Widget _stat(String label, int value) {
    return Column(children: [
      Text('$value',
          style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold)),
      Text(label,
          style: TextStyle(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 10,
              letterSpacing: 1)),
    ]);
  }

  Color _colorFor(String tipo) => switch (tipo) {
        'lumis' => const Color(0xFF7B2FFF),
        'pixo' => const Color(0xFF00E5FF),
        'numo' => const Color(0xFF00FF94),
        _ => const Color(0xFF7B2FFF),
      };
}
