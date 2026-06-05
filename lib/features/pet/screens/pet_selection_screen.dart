import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../controllers/pet_controller.dart';
import '../widgets/animated_datapet.dart';

class PetSelectionScreen extends StatelessWidget {
  const PetSelectionScreen({super.key});

  static const _options = [
    ('lumis', 'LUMIS', 'Lenguaje & Texto', Color(0xFF7B2FFF)),
    ('pixo', 'PIXO', 'Visión & Imágenes', Color(0xFF00E5FF)),
    ('numo', 'NUMO', 'Datos & Patrones', Color(0xFFFF6B35)),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final petCtrl = context.watch<PetController>();
    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            Text('Elige tu DataPet',
                style: TextStyle(
                    color: palette.text,
                    fontSize: 26,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Cada uno tiene una afinidad distinta.',
                style: TextStyle(
                    color: palette.text.withValues(alpha: 0.6))),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: _options.length,
                itemBuilder: (ctx, i) {
                  final o = _options[i];
                  final selected = petCtrl.selectedTipo == o.$1;
                  return GestureDetector(
                    onTap: () => petCtrl.selectTipo(o.$1),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: palette.surface,
                          border: Border.all(
                              color: selected
                                  ? o.$4
                                  : palette.primary
                                      .withValues(alpha: 0.15),
                              width: selected ? 2 : 1)),
                      child: Row(children: [
                        AnimatedDataPet(tipo: o.$1, size: 80),
                        const SizedBox(width: 16),
                        Expanded(
                            child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                              Text(o.$2,
                                  style: TextStyle(
                                      color: o.$4,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                              Text(o.$3,
                                  style: TextStyle(
                                      color: palette.text
                                          .withValues(alpha: 0.7))),
                            ])),
                        if (selected)
                          Icon(Icons.check_circle, color: o.$4),
                      ]),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: petCtrl.selectedTipo == null
                    ? null
                    : () => context.push('/pet-name'),
                style: FilledButton.styleFrom(
                    backgroundColor: palette.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                child: const Text('Continuar',
                    style: TextStyle(fontSize: 16)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
