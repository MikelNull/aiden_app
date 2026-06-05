import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';

class LabScreen extends StatelessWidget {
  const LabScreen({super.key});

  static const _experiments = [
    ('playground', 'Playground Python', Icons.terminal, 'ciencia_datos'),
    ('cifrado', 'Cifrado César', Icons.lock_outline, 'ciberseguridad'),
    ('hash', 'Hash MD5/SHA', Icons.fingerprint, 'ciberseguridad'),
    ('clasificador', 'Mini clasificador', Icons.smart_toy_outlined, 'agentes_ia'),
    ('regresion', 'Regresión lineal', Icons.show_chart, 'ciencia_datos'),
    ('frecuencia', 'Frecuencia de letras', Icons.bar_chart, 'ciencia_datos'),
    ('caesar_break', 'Romper César', Icons.key, 'ciberseguridad'),
    ('chatbot', 'Mini chatbot', Icons.chat_bubble_outline, 'agentes_ia'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return AnimatedBackground(
      context: 'lab',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppCopy.labTitulo,
                      style: TextStyle(
                          color: palette.text,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  Text(AppCopy.labSubtitulo,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.6))),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12),
                      itemCount: _experiments.length,
                      itemBuilder: (ctx, i) {
                        final e = _experiments[i];
                        final color = palette.categoryColor(e.$4);
                        return GestureDetector(
                          onTap: () => context
                              .push('/lab-experiment/${e.$1}?name=${e.$2}'),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: palette.surface,
                              border: Border.all(
                                  color: color.withValues(alpha: 0.3)),
                            ),
                            child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Icon(e.$3, size: 36, color: color),
                                  const SizedBox(height: 8),
                                  Text(e.$2,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: palette.text,
                                          fontWeight: FontWeight.w600)),
                                ]),
                          ),
                        );
                      },
                    ),
                  ),
                ]),
          ),
        ),
      ),
    );
  }
}
