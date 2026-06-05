import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/data/glossary_data.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/progress_service.dart';
import '../../../services/spaced_repetition_service.dart';

/// Pantalla de repaso espaciado tipo Anki: muestra término, el usuario piensa
/// la definición, da vuelta, y se autocalifica (Otra vez / Bien / Fácil).
class SpacedReviewScreen extends StatefulWidget {
  const SpacedReviewScreen({super.key});
  @override
  State<SpacedReviewScreen> createState() => _SpacedReviewScreenState();
}

class _SpacedReviewScreenState extends State<SpacedReviewScreen> {
  final _srs = SpacedRepetitionService();
  final _progress = ProgressService();
  List<GlosarioItem> _queue = [];
  int _idx = 0;
  bool _revealed = false;
  bool _loading = true;
  int _doneInSession = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final unlocked = await _progress.getUnlockedGlossary();
    // Repasamos terminos desbloqueados o iniciales.
    final candidates = allTerminos
        .where((t) => t.estaDesbloqueado || unlocked.contains(t.id))
        .toList();
    final dueIds = await _srs.dueIds(candidates.map((c) => c.id));
    final queue = candidates.where((c) => dueIds.contains(c.id)).toList();
    queue.shuffle();
    setState(() {
      _queue = queue.take(20).toList();
      _idx = 0;
      _revealed = false;
      _loading = false;
    });
  }

  Future<void> _grade(int quality) async {
    if (_idx >= _queue.length) return;
    HapticFeedback.selectionClick();
    final card = _queue[_idx];
    await _srs.review(card.id, quality);
    setState(() {
      _doneInSession++;
      _idx++;
      _revealed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return AnimatedBackground(
      context: 'glosario',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Repaso espaciado',
              style: TextStyle(color: palette.text)),
          iconTheme: IconThemeData(color: palette.text),
        ),
        body: SafeArea(
          child: _loading
              ? Center(
                  child: CircularProgressIndicator(color: palette.primary))
              : _queue.isEmpty
                  ? _emptyState(palette)
                  : _idx >= _queue.length
                      ? _doneState(palette)
                      : _cardView(palette),
        ),
      ),
    );
  }

  Widget _emptyState(AppPalette palette) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.check_circle_outline,
              size: 80, color: palette.success.withValues(alpha: 0.6)),
          const SizedBox(height: 20),
          Text('Sin tarjetas pendientes',
              style: TextStyle(
                  color: palette.text,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
              'Has repasado todo lo programado. Vuelve más tarde, las tarjetas reaparecerán según el algoritmo.',
              textAlign: TextAlign.center,
              style: TextStyle(color: palette.text.withValues(alpha: 0.7))),
        ]),
      ),
    );
  }

  Widget _doneState(AppPalette palette) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.celebration, size: 80, color: palette.primary),
          const SizedBox(height: 20),
          Text('¡Sesión completa!',
              style: TextStyle(
                  color: palette.text,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Repasaste $_doneInSession tarjetas. Tu cerebro te lo agradece.',
              textAlign: TextAlign.center,
              style: TextStyle(color: palette.text.withValues(alpha: 0.7))),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            style: FilledButton.styleFrom(backgroundColor: palette.primary),
            child: const Text('Volver'),
          ),
        ]),
      ),
    );
  }

  Widget _cardView(AppPalette palette) {
    final card = _queue[_idx];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        LinearProgressIndicator(
          value: (_idx) / _queue.length,
          backgroundColor: palette.surface,
          valueColor: AlwaysStoppedAnimation(palette.primary),
        ),
        const SizedBox(height: 8),
        Text('${_idx + 1} / ${_queue.length}',
            style: TextStyle(color: palette.text.withValues(alpha: 0.5))),
        const SizedBox(height: 16),
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _revealed = !_revealed),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _revealed
                  ? _back(card, palette)
                  : _front(card, palette),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (!_revealed)
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => setState(() => _revealed = true),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Mostrar definición'),
              style: FilledButton.styleFrom(
                  backgroundColor: palette.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14)),
            ),
          )
        else
          Row(children: [
            Expanded(
                child: _gradeBtn('Otra vez', palette.error, () => _grade(0))),
            const SizedBox(width: 6),
            Expanded(
                child: _gradeBtn(
                    'Regular', const Color(0xFFFFB300), () => _grade(1))),
            const SizedBox(width: 6),
            Expanded(
                child: _gradeBtn('Bien', palette.success, () => _grade(2))),
          ]),
      ]),
    );
  }

  Widget _front(GlosarioItem card, AppPalette palette) {
    return Container(
      key: const ValueKey('front'),
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.primary.withValues(alpha: 0.25)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(card.termino,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: palette.text,
                  fontSize: 30,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(card.terminoIngles,
              style: TextStyle(
                  color: palette.text.withValues(alpha: 0.5),
                  fontStyle: FontStyle.italic)),
          const SizedBox(height: 20),
          Text('Toca para revelar',
              style: TextStyle(color: palette.text.withValues(alpha: 0.4))),
        ],
      ),
    );
  }

  Widget _back(GlosarioItem card, AppPalette palette) {
    return Container(
      key: const ValueKey('back'),
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.primary.withValues(alpha: 0.25)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(card.termino,
                style: TextStyle(
                    color: palette.text,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(card.definicionCompleta,
                style: TextStyle(
                    color: palette.text.withValues(alpha: 0.9), height: 1.5)),
            const SizedBox(height: 12),
            _section('Analogía', card.analogia, palette.secondary, palette),
            _section('Ejemplo', card.ejemplo, palette.accent, palette),
          ],
        ),
      ),
    );
  }

  Widget _section(String label, String body, Color color, AppPalette palette) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(body,
            style: TextStyle(
                color: palette.text.withValues(alpha: 0.9), fontSize: 13)),
      ]),
    );
  }

  Widget _gradeBtn(String label, Color color, VoidCallback onTap) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color),
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
