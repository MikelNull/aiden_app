import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';

class _SqlChallenge {
  final String code;
  final bool vulnerable;
  final String explanation;
  const _SqlChallenge(this.code, this.vulnerable, this.explanation);
}

const _challenges = [
  _SqlChallenge(
    "query = f\"SELECT * FROM users WHERE id = {user_id}\"",
    true,
    'Interpolación directa: clásica SQL Injection. Usa parámetros.',
  ),
  _SqlChallenge(
    'cursor.execute("SELECT * FROM users WHERE id = ?", (user_id,))',
    false,
    'Consulta parametrizada: datos separados del SQL. Seguro.',
  ),
  _SqlChallenge(
    "db.raw(f\"DELETE FROM logs WHERE user = '{name}'\")",
    true,
    'f-string en DELETE es peligroso. Un atacante podría borrar todo.',
  ),
  _SqlChallenge(
    'ORM.filter(User.email == email).first()',
    false,
    'ORM bien usado parametriza internamente.',
  ),
  _SqlChallenge(
    "sql = \"SELECT * FROM products WHERE name LIKE '%\" + search + \"%'\"",
    true,
    'Concatenación de strings en LIKE: vulnerable a inyección.',
  ),
];

class SqlSpotterScreen extends StatefulWidget {
  const SqlSpotterScreen({super.key});
  @override
  State<SqlSpotterScreen> createState() => _SqlSpotterScreenState();
}

class _SqlSpotterScreenState extends State<SqlSpotterScreen> {
  int _i = 0;
  int _score = 0;
  bool? _answered;

  void _answer(bool saysVulnerable) {
    if (_answered != null) return;
    final c = _challenges[_i];
    final ok = saysVulnerable == c.vulnerable;
    HapticFeedback.lightImpact();
    setState(() {
      _answered = true;
      if (ok) _score++;
    });
  }

  void _next() {
    if (_i >= _challenges.length - 1) {
      setState(() => _i++);
      return;
    }
    setState(() {
      _i++;
      _answered = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    if (_i >= _challenges.length) {
      return AnimatedBackground(
        context: 'minijuego',
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('$_score/${_challenges.length}',
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 48,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver'),
              ),
            ]),
          ),
        ),
      );
    }

    final c = _challenges[_i];
    return AnimatedBackground(
      context: 'minijuego',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('SQL Spotter', style: TextStyle(color: palette.text)),
          iconTheme: IconThemeData(color: palette.text),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Reto ${_i + 1}/${_challenges.length}',
                  style: TextStyle(color: palette.text.withValues(alpha: 0.6))),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: palette.codeBlock,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: palette.primary.withValues(alpha: 0.25)),
                ),
                child: Text(c.code,
                    style: TextStyle(
                        fontFamily: 'monospace',
                        color: palette.success,
                        fontSize: 13,
                        height: 1.5)),
              ),
              const SizedBox(height: 24),
              if (_answered == null) ...[
                FilledButton.icon(
                  onPressed: () => _answer(true),
                  icon: const Icon(Icons.warning_amber),
                  label: const Text('Vulnerable'),
                  style: FilledButton.styleFrom(
                      backgroundColor: palette.error,
                      padding: const EdgeInsets.symmetric(vertical: 14)),
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: () => _answer(false),
                  icon: const Icon(Icons.verified_outlined),
                  label: const Text('Seguro'),
                  style: FilledButton.styleFrom(
                      backgroundColor: palette.success,
                      padding: const EdgeInsets.symmetric(vertical: 14)),
                ),
              ] else ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(c.explanation,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.9))),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _next,
                  style:
                      FilledButton.styleFrom(backgroundColor: palette.primary),
                  child: Text(_i >= _challenges.length - 1
                      ? 'Ver resultado'
                      : 'Siguiente'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
