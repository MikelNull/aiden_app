import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';

class BinaryBlitzScreen extends StatefulWidget {
  const BinaryBlitzScreen({super.key});
  @override
  State<BinaryBlitzScreen> createState() => _BinaryBlitzScreenState();
}

class _BinaryBlitzScreenState extends State<BinaryBlitzScreen> {
  final _rng = Random();
  int _score = 0;
  int _target = 0;
  late List<String> _options;
  int _timeLeft = 30;
  bool _running = false;

  String _toBin(int n) => n.toRadixString(2).padLeft(8, '0');

  void _nextRound() {
    _target = _rng.nextInt(128) + 1;
    final correct = _toBin(_target);
    final wrong = <String>{};
    while (wrong.length < 3) {
      wrong.add(_toBin(_rng.nextInt(256)));
    }
    wrong.remove(correct);
    while (wrong.length < 3) {
      wrong.add(_toBin(_rng.nextInt(256)));
    }
    _options = [correct, ...wrong]..shuffle(_rng);
  }

  Future<void> _start() async {
    setState(() {
      _score = 0;
      _timeLeft = 30;
      _running = true;
    });
    _nextRound();
    while (_running && _timeLeft > 0) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted || !_running) return;
      setState(() => _timeLeft--);
    }
    if (mounted) setState(() => _running = false);
  }

  void _pick(String choice) {
    if (!_running) return;
    final ok = choice == _toBin(_target);
    HapticFeedback.lightImpact();
    setState(() {
      if (ok) _score += 10 + _timeLeft ~/ 5;
      _nextRound();
    });
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return AnimatedBackground(
      context: 'minijuego',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Binary Blitz', style: TextStyle(color: palette.text)),
          iconTheme: IconThemeData(color: palette.text),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: _running
              ? _game(palette)
              : _intro(palette),
        ),
      ),
    );
  }

  Widget _intro(AppPalette palette) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.memory, size: 72, color: palette.primary),
        const SizedBox(height: 16),
        Text('Convierte decimal a binario',
            style: TextStyle(
                color: palette.text,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('30 segundos. Cada acierto suma puntos.',
            textAlign: TextAlign.center,
            style: TextStyle(color: palette.text.withValues(alpha: 0.7))),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: _start,
          style: FilledButton.styleFrom(backgroundColor: palette.primary),
          child: const Text('Empezar'),
        ),
      ]),
    );
  }

  Widget _game(AppPalette palette) {
    return Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        _chip('Puntos: $_score', palette.primary, palette),
        _chip('⏱ $_timeLeft s', palette.secondary, palette),
      ]),
      const SizedBox(height: 32),
      Text('Decimal',
          style: TextStyle(color: palette.text.withValues(alpha: 0.5))),
      Text('$_target',
          style: TextStyle(
              color: palette.text, fontSize: 64, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text('¿Cuál es su representación binaria (8 bits)?',
          style: TextStyle(color: palette.text.withValues(alpha: 0.7))),
      const SizedBox(height: 24),
      ..._options.map((o) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _pick(o),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: palette.primary.withValues(alpha: 0.5)),
                ),
                child: Text(o,
                    style: TextStyle(
                        fontFamily: 'monospace',
                        color: palette.success,
                        fontSize: 16)),
              ),
            ),
          )),
    ]);
  }

  Widget _chip(String t, Color c, AppPalette p) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(t, style: TextStyle(color: c, fontWeight: FontWeight.bold)),
    );
  }
}
