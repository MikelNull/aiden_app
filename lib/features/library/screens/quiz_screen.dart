import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';
import '../../pet/widgets/animated_datapet.dart';
import '../../pet/widgets/pet_mood.dart';

class QuizScreen extends StatefulWidget {
  final List<QuizPregunta> preguntas;
  final int xpBase;
  const QuizScreen({super.key, required this.preguntas, this.xpBase = 50});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _idx = 0;
  int _correctas = 0;
  int? _selected;
  bool _showFeedback = false;
  bool _finished = false;
  bool _skipped = false;

  bool get _isCorrect =>
      _selected != null && _selected == widget.preguntas[_idx].correcta;

  void _selectOption(int i) {
    if (_showFeedback) return;
    setState(() {
      _selected = i;
      _showFeedback = true;
      if (_isCorrect) _correctas++;
    });
  }

  void _next() {
    if (_idx >= widget.preguntas.length - 1) {
      _finish();
    } else {
      setState(() {
        _idx++;
        _selected = null;
        _showFeedback = false;
      });
    }
  }

  Future<void> _finish() async {
    setState(() => _finished = true);
    final bonusXp = _correctas * 10;
    final total = widget.xpBase + bonusXp;
    final progress = ProgressService();
    await progress.addDailyXp(total);
    if (!mounted) return;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final petCtrl = context.read<PetController>();
    petCtrl.setEmotion(
        _correctas == widget.preguntas.length ? 'feliz' : 'idle');
    await petCtrl.addXP(amount: total, userId: uid);
  }

  Future<void> _skip() async {
    setState(() => _skipped = true);
    final progress = ProgressService();
    await progress.addDailyXp(widget.xpBase);
    if (!mounted) return;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    await context
        .read<PetController>()
        .addXP(amount: widget.xpBase, userId: uid);
    if (!mounted) return;
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final petCtrl = context.watch<PetController>();
    final pet = petCtrl.pet;

    if (widget.preguntas.isEmpty) {
      return Scaffold(
        backgroundColor: palette.background,
        appBar: AppBar(backgroundColor: Colors.transparent),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.quiz_outlined,
                size: 64, color: palette.text.withValues(alpha: 0.4)),
            const SizedBox(height: 16),
            Text('Sin preguntas',
                style: TextStyle(color: palette.text, fontSize: 16)),
            const SizedBox(height: 24),
            FilledButton(
                onPressed: _skip,
                child: Text(AppCopy.quizBotonContinuar)),
          ]),
        ),
      );
    }

    if (_finished) {
      final total = widget.xpBase + (_correctas * 10);
      final perfect = _correctas == widget.preguntas.length;
      return Scaffold(
        backgroundColor: palette.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (pet != null)
                  AnimatedDataPet(
                      tipo: pet.tipo,
                      mood: perfect ? PetMood.feliz : PetMood.idle,
                      evolutionStage: pet.etapaEvolucion,
                      size: 140),
                const SizedBox(height: 24),
                Text(perfect ? '¡Perfecto!' : AppCopy.quizResultado,
                    style: TextStyle(
                        color: palette.text,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('$_correctas/${widget.preguntas.length} correctas',
                    style: TextStyle(
                        color: palette.primary,
                        fontSize: 32,
                        fontWeight: FontWeight.w900)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: palette.success.withValues(alpha: 0.15),
                  ),
                  child: Text('+$total XP',
                      style: TextStyle(
                          color: palette.success,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => context.pop(),
                    style: FilledButton.styleFrom(
                        backgroundColor: palette.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: Text(AppCopy.quizBotonContinuar,
                        style: const TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final pregunta = widget.preguntas[_idx];

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        title: Text('Pregunta ${_idx + 1}/${widget.preguntas.length}'),
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.close)),
        actions: [
          TextButton(
              onPressed: _skipped ? null : _skip,
              child: Text(AppCopy.botonSaltarQuiz,
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.7)))),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_idx + 1) / widget.preguntas.length,
              minHeight: 4,
              backgroundColor: palette.surface,
              valueColor: AlwaysStoppedAnimation(palette.primary),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: palette.surface,
              ),
              child: Text(pregunta.texto,
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 17,
                      height: 1.4,
                      fontWeight: FontWeight.w500)),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: pregunta.opciones.length,
                itemBuilder: (ctx, i) {
                  final isSelected = _selected == i;
                  final isAnswer = pregunta.correcta == i;
                  Color borderColor =
                      palette.text.withValues(alpha: 0.15);
                  Color bgColor = palette.surface;
                  if (_showFeedback) {
                    if (isAnswer) {
                      borderColor = palette.success;
                      bgColor = palette.success.withValues(alpha: 0.15);
                    } else if (isSelected) {
                      borderColor = palette.error;
                      bgColor = palette.error.withValues(alpha: 0.15);
                    }
                  } else if (isSelected) {
                    borderColor = palette.primary;
                    bgColor = palette.primary.withValues(alpha: 0.1);
                  }
                  return GestureDetector(
                    onTap: () => _selectOption(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: bgColor,
                        border: Border.all(color: borderColor, width: 1.5),
                      ),
                      child: Row(children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: borderColor),
                          ),
                          child: Center(
                            child: Text(String.fromCharCode(65 + i),
                                style: TextStyle(
                                    color: palette.text,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(pregunta.opciones[i],
                                style: TextStyle(
                                    color: palette.text, fontSize: 14))),
                        if (_showFeedback && isAnswer)
                          Icon(Icons.check_circle, color: palette.success),
                        if (_showFeedback && isSelected && !isAnswer)
                          Icon(Icons.cancel, color: palette.error),
                      ]),
                    ),
                  );
                },
              ),
            ),
            if (_showFeedback) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: (_isCorrect ? palette.success : palette.error)
                      .withValues(alpha: 0.1),
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          _isCorrect
                              ? AppCopy.quizCorrecto
                              : AppCopy.quizIncorrecto,
                          style: TextStyle(
                              color: _isCorrect
                                  ? palette.success
                                  : palette.error,
                              fontWeight: FontWeight.bold)),
                      if (pregunta.explicacion.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(pregunta.explicacion,
                            style: TextStyle(
                                color: palette.text, fontSize: 13)),
                      ],
                    ]),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _next,
                  style: FilledButton.styleFrom(
                      backgroundColor: palette.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: Text(_idx >= widget.preguntas.length - 1
                      ? AppCopy.quizBotonTerminar
                      : AppCopy.quizBotonSiguiente),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
