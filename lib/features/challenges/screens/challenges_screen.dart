import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/progress_service.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});
  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  final _progress = ProgressService();
  Set<String> _done = {};

  @override
  void initState() {
    super.initState();
    _progress.getChallengesDone().then((s) {
      if (mounted) setState(() => _done = s);
    });
  }

  Future<void> _complete(String id) async {
    await _progress.markChallengeDone(id);
    await _progress.addDailyXp(60);
    final s = await _progress.getChallengesDone();
    if (!mounted) return;
    setState(() => _done = s);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppCopy.retoCumplido)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final retos = const [
      (
        'reto_lectura',
        'Lee 3 artículos esta semana',
        'Avanza en cualquier categoría',
        Icons.menu_book_outlined
      ),
      (
        'reto_quiz',
        'Acierta 5 preguntas seguidas',
        'Demuestra tu conocimiento',
        Icons.quiz_outlined
      ),
      (
        'reto_lab',
        'Completa 2 experimentos',
        'Toca, prueba, aprende',
        Icons.science_outlined
      ),
    ];

    return AnimatedBackground(
      context: 'retos',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppCopy.retosTitulo,
                      style: TextStyle(
                          color: palette.text,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(AppCopy.retoActivo,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.6))),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: retos.length,
                      itemBuilder: (ctx, i) {
                        final r = retos[i];
                        final done = _done.contains(r.$1);
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: palette.surface,
                            border: Border.all(
                                color: (done
                                        ? palette.success
                                        : palette.primary)
                                    .withValues(alpha: 0.25)),
                          ),
                          child: Row(children: [
                            Icon(r.$4,
                                color: done
                                    ? palette.success
                                    : palette.primary,
                                size: 28),
                            const SizedBox(width: 14),
                            Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                  Text(r.$2,
                                      style: TextStyle(
                                          color: palette.text,
                                          fontWeight: FontWeight.bold)),
                                  Text(r.$3,
                                      style: TextStyle(
                                          color: palette.text
                                              .withValues(alpha: 0.6),
                                          fontSize: 12)),
                                ])),
                            done
                                ? Icon(Icons.check_circle,
                                    color: palette.success)
                                : FilledButton(
                                    onPressed: () => _complete(r.$1),
                                    style: FilledButton.styleFrom(
                                        backgroundColor: palette.primary,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8)),
                                    child: Text(AppCopy.botonParticipar),
                                  ),
                          ]),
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
