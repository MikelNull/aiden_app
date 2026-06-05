import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';

class PasswordSimulatorScreen extends StatefulWidget {
  const PasswordSimulatorScreen({super.key});
  @override
  State<PasswordSimulatorScreen> createState() =>
      _PasswordSimulatorScreenState();
}

class _PasswordSimulatorScreenState extends State<PasswordSimulatorScreen> {
  final _ctrl = TextEditingController();
  bool _hide = true;

  // Diccionario simple de palabras malas / muy comunes
  static const _common = {
    '123456', 'password', 'qwerty', 'admin', '111111', 'iloveyou',
    'abc123', 'letmein', 'monkey', 'dragon', 'football', 'qwerty123',
    '12345678', 'welcome', 'master', 'password1', '123123', 'soccer'
  };

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  /// Calcula entropía aproximada en bits.
  double _entropy(String p) {
    if (p.isEmpty) return 0;
    int pool = 0;
    if (RegExp(r'[a-z]').hasMatch(p)) pool += 26;
    if (RegExp(r'[A-Z]').hasMatch(p)) pool += 26;
    if (RegExp(r'\d').hasMatch(p)) pool += 10;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) pool += 33;
    if (pool == 0) return 0;
    return p.length * (log(pool) / log(2));
  }

  /// Tiempo estimado de crackeo offline asumiendo 10^11 intentos/segundo.
  String _crackTime(double entropy) {
    final combos = pow(2, entropy);
    final seconds = combos / 1e11;
    if (seconds < 1) return 'menos de 1 segundo';
    if (seconds < 60) return '${seconds.toStringAsFixed(0)} segundos';
    if (seconds < 3600) return '${(seconds / 60).toStringAsFixed(0)} minutos';
    if (seconds < 86400) return '${(seconds / 3600).toStringAsFixed(0)} horas';
    if (seconds < 31536000) return '${(seconds / 86400).toStringAsFixed(0)} días';
    final years = seconds / 31536000;
    if (years < 1000) return '${years.toStringAsFixed(0)} años';
    if (years < 1e6) return '${(years / 1000).toStringAsFixed(0)} mil años';
    if (years < 1e9) return '${(years / 1e6).toStringAsFixed(1)} millones de años';
    return '${(years / 1e9).toStringAsFixed(1)} mil millones de años';
  }

  String _label(double entropy, bool inDict) {
    if (inDict) return 'Pésima (en diccionarios)';
    if (entropy < 28) return 'Muy débil';
    if (entropy < 36) return 'Débil';
    if (entropy < 60) return 'Razonable';
    if (entropy < 80) return 'Fuerte';
    return 'Excelente';
  }

  Color _color(double entropy, bool inDict, AppPalette p) {
    if (inDict || entropy < 28) return p.error;
    if (entropy < 36) return const Color(0xFFFF9F1C);
    if (entropy < 60) return const Color(0xFFFFD60A);
    if (entropy < 80) return p.success;
    return p.secondary;
  }

  List<String> _suggestions(String pw, double entropy, bool inDict) {
    final out = <String>[];
    if (inDict) out.add('Está en listas de contraseñas filtradas.');
    if (pw.length < 12) out.add('Hazla de al menos 12 caracteres.');
    if (!RegExp(r'[A-Z]').hasMatch(pw)) out.add('Añade mayúsculas.');
    if (!RegExp(r'\d').hasMatch(pw)) out.add('Añade números.');
    if (!RegExp(r'[^A-Za-z0-9]').hasMatch(pw)) {
      out.add('Añade símbolos (!, #, @, etc.).');
    }
    if (RegExp(r'^[a-zA-Z]+$').hasMatch(pw)) {
      out.add('Solo letras es vulnerable a diccionario.');
    }
    if (entropy >= 80 && !inDict) out.add('¡Excelente! Sigue así.');
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final pw = _ctrl.text;
    final inDict = _common.contains(pw.toLowerCase());
    final entropy = _entropy(pw);
    final color = _color(entropy, inDict, palette);
    final label = _label(entropy, inDict);
    final crackTime = _crackTime(entropy);
    final sugg = _suggestions(pw, entropy, inDict);

    return AnimatedBackground(
      context: 'minijuego',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(color: palette.text),
          title: Text('Fortaleza de contraseña',
              style: TextStyle(color: palette.text)),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Prueba contraseñas (¡no uses una real!) y ve cuánto tardaría una máquina con 10¹¹ intentos/seg en romperla.',
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.7),
                      fontSize: 13),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _ctrl,
                  obscureText: _hide,
                  onChanged: (_) => setState(() {}),
                  style: TextStyle(
                      color: palette.text, fontFamily: 'monospace'),
                  decoration: InputDecoration(
                    hintText: 'Escribe una contraseña…',
                    suffixIcon: IconButton(
                      icon: Icon(_hide
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined),
                      onPressed: () => setState(() => _hide = !_hide),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _meter(entropy, color, palette),
                const SizedBox(height: 8),
                Center(
                  child: Text(label,
                      style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                ),
                const SizedBox(height: 16),
                _statRow('Longitud', '${pw.length}', palette),
                _statRow('Entropía aproximada',
                    '${entropy.toStringAsFixed(0)} bits', palette),
                _statRow('Tiempo de crackeo offline', crackTime, palette),
                if (sugg.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: palette.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: palette.primary.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Consejos',
                            style: TextStyle(
                                color: palette.text,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        ...sugg.map((s) => Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(children: [
                                Icon(Icons.arrow_right,
                                    color: palette.secondary, size: 18),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(s,
                                      style: TextStyle(
                                          color: palette.text
                                              .withValues(alpha: 0.85),
                                          fontSize: 13)),
                                ),
                              ]),
                            )),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                _disclaimer(palette),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _meter(double entropy, Color color, AppPalette p) {
    final pct = (entropy / 100).clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: LinearProgressIndicator(
        value: pct,
        minHeight: 14,
        backgroundColor: p.surface,
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }

  Widget _statRow(String label, String value, AppPalette p) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(color: p.text.withValues(alpha: 0.6))),
          Text(value,
              style: TextStyle(
                  color: p.text, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _disclaimer(AppPalette p) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: p.primary.withValues(alpha: 0.15)),
      ),
      child: Row(children: [
        Icon(Icons.info_outline, color: p.secondary, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
              'Tu contraseña NUNCA sale del dispositivo. El cálculo es 100% local.',
              style: TextStyle(
                  color: p.text.withValues(alpha: 0.7), fontSize: 12)),
        ),
      ]),
    );
  }
}
