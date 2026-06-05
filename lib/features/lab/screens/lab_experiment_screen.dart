import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/pet_stats_service.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';

class LabExperimentScreen extends StatefulWidget {
  final String experimentId;
  final String name;
  const LabExperimentScreen(
      {super.key, required this.experimentId, required this.name});

  @override
  State<LabExperimentScreen> createState() => _LabExperimentScreenState();
}

class _LabExperimentScreenState extends State<LabExperimentScreen> {
  final _input = TextEditingController();
  final _input2 = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _chatInput = TextEditingController();
  String _output = '';
  int _caesarShift = 3;
  final List<(bool, String)> _chatLog = [];

  static const _playgroundExamples = [
    (
      'Hola mundo',
      'print("Hola, soy tu DataPet")\nprint(2 + 2)',
      'Hola, soy tu DataPet\n4',
    ),
    (
      'Lista 1-5',
      'for i in range(1, 6):\n    print(i)',
      '1\n2\n3\n4\n5',
    ),
    (
      'Promedio',
      'datos = [10, 20, 30]\nprint(sum(datos)/len(datos))',
      '20.0',
    ),
  ];

  @override
  void dispose() {
    _input.dispose();
    _input2.dispose();
    _codeCtrl.dispose();
    _chatInput.dispose();
    super.dispose();
  }

  Future<void> _grantXp() async {
    final progress = ProgressService();
    await progress.markExperimentDone(widget.experimentId);
    await progress.addDailyXp(20);
    if (!mounted) return;
    final petCtrl = context.read<PetController>();
    await context.read<PetStatsService>().onLabExperiment(petCtrl);
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    await petCtrl.addXP(amount: 20, userId: uid);
  }

  String _caesar(String input, int shift, {bool encode = true}) {
    final s = encode ? shift : -shift;
    return input.runes.map((r) {
      if (r >= 65 && r <= 90) {
        return String.fromCharCode((r - 65 + s) % 26 + 65);
      }
      if (r >= 97 && r <= 122) {
        return String.fromCharCode((r - 97 + s) % 26 + 97);
      }
      return String.fromCharCode(r);
    }).join();
  }

  Map<String, int> _letterFreq(String text) {
    final m = <String, int>{};
    for (final c in text.toLowerCase().runes) {
      if (c >= 97 && c <= 122) {
        final ch = String.fromCharCode(c);
        m[ch] = (m[ch] ?? 0) + 1;
      }
    }
    return m;
  }

  void _runHash(String algo) {
    final bytes = utf8.encode(_input.text);
    final hash = switch (algo) {
      'md5' => md5.convert(bytes).toString(),
      'sha1' => sha1.convert(bytes).toString(),
      _ => sha256.convert(bytes).toString(),
    };
    setState(() => _output = '$algo:\n$hash');
    _grantXp();
  }

  void _runFreq() {
    final freq = _letterFreq(_input.text);
    if (freq.isEmpty) {
      setState(() => _output = 'Escribe texto con letras.');
      return;
    }
    final sorted = freq.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final buf = StringBuffer('Frecuencia (top 10):\n');
    for (final e in sorted.take(10)) {
      final bar = '█' * e.value.clamp(0, 20);
      buf.writeln('${e.key.toUpperCase()}: $bar (${e.value})');
    }
    setState(() => _output = buf.toString());
    _grantXp();
  }

  void _runClassifier() {
    const spamWords = {
      'gratis', 'urgente', 'gana', 'click', 'premio', 'oferta', 'bitcoin'
    };
    const hamWords = {'reunión', 'proyecto', 'informe', 'equipo', 'fecha'};
    final t = _input.text.toLowerCase();
    int spam = 0, ham = 0;
    for (final w in spamWords) {
      if (t.contains(w)) spam += 2;
    }
    for (final w in hamWords) {
      if (t.contains(w)) ham += 2;
    }
    final label = spam > ham ? 'SPAM 🚨' : 'LEGÍTIMO ✓';
    setState(() => _output =
        'Clasificación: $label\nPuntuación spam: $spam | legítimo: $ham');
    _grantXp();
  }

  void _runRegression() {
    final xs = _parseNumbers(_input.text);
    final ys = _parseNumbers(_input2.text);
    if (xs.length < 2 || xs.length != ys.length) {
      setState(() => _output = 'Introduce dos listas del mismo tamaño (≥2).\nEj: 1,2,3,4 y 2,4,5,4');
      return;
    }
    final n = xs.length;
    double sumX = 0, sumY = 0, sumXY = 0, sumX2 = 0;
    for (int i = 0; i < n; i++) {
      sumX += xs[i];
      sumY += ys[i];
      sumXY += xs[i] * ys[i];
      sumX2 += xs[i] * xs[i];
    }
    final denom = n * sumX2 - sumX * sumX;
    if (denom == 0) {
      setState(() => _output = 'No se puede calcular (denominador 0).');
      return;
    }
    final m = (n * sumXY - sumX * sumY) / denom;
    final b = (sumY - m * sumX) / n;
    setState(() => _output =
        'Regresión lineal:\ny = ${m.toStringAsFixed(3)}x + ${b.toStringAsFixed(3)}\n\nPredicción x=5 → y=${(m * 5 + b).toStringAsFixed(2)}');
    _grantXp();
  }

  List<double> _parseNumbers(String s) {
    return s
        .split(RegExp(r'[,;\s]+'))
        .where((e) => e.isNotEmpty)
        .map((e) => double.tryParse(e.trim()))
        .whereType<double>()
        .toList();
  }

  void _breakCaesar() {
    final cipher = _input.text;
    if (cipher.isEmpty) return;
    final results = <String>[];
    int bestShift = 0;
    int bestScore = -1;
    for (int shift = 0; shift < 26; shift++) {
      final plain = _caesar(cipher, shift, encode: false);
      final freq = _letterFreq(plain);
      final eCount = freq['e'] ?? 0;
      if (eCount > bestScore) {
        bestScore = eCount;
        bestShift = shift;
      }
      if (shift < 5) results.add('Shift $shift: $plain');
    }
    setState(() => _output =
        'Mejor shift probable: $bestShift (más \'e\' en español)\n\n${results.join('\n')}\n...\n\nTexto: ${_caesar(cipher, bestShift, encode: false)}');
    _grantXp();
  }

  void _labChatSend() {
    final t = _chatInput.text.trim().toLowerCase();
    if (t.isEmpty) return;
    String reply;
    if (t.contains('hola')) {
      reply = '¡Hola! Soy el bot del laboratorio.';
    } else if (t.contains('hora')) {
      reply = 'Son las ${TimeOfDay.now().format(context)}.';
    } else if (t.contains('césar') || t.contains('cesar')) {
      reply = 'César desplaza letras N posiciones. Prueba el experimento de cifrado.';
    } else if (t.contains('hash')) {
      reply = 'Un hash es una huella digital irreversible del texto.';
    } else {
      reply = 'No entiendo "$t". Prueba: hola, hora, césar, hash.';
    }
    setState(() {
      _chatLog.add((false, _chatInput.text));
      _chatLog.add((true, reply));
      _chatInput.clear();
    });
    _grantXp();
  }

  Future<void> _runPlayground() async {
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) return;
    String simulated = '';
    for (final ex in _playgroundExamples) {
      if (code == ex.$2) {
        simulated = ex.$3;
        break;
      }
    }
    simulated = simulated.isEmpty
        ? 'Simulación local.\nSalida aproximada para código Python básico.\nTip: carga una plantilla primero.'
        : simulated;
    setState(() => _output = simulated);
    await _grantXp();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return AnimatedBackground(
      context: 'lab',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(widget.name, style: TextStyle(color: palette.text)),
          leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: switch (widget.experimentId) {
            'playground' => _playground(palette),
            'hash' => _hashPanel(palette),
            'frecuencia' => _freqPanel(palette),
            'clasificador' => _classifierPanel(palette),
            'regresion' => _regressionPanel(palette),
            'caesar_break' => _breakPanel(palette),
            'chatbot' => _chatbotPanel(palette),
            _ => _caesarPanel(palette),
          },
        ),
      ),
    );
  }

  Widget _outputBox(AppPalette palette) {
    if (_output.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: palette.codeBlock,
      ),
      child: SelectableText(_output,
          style: TextStyle(
              color: palette.success, fontFamily: 'monospace', fontSize: 13)),
    );
  }

  Widget _caesarPanel(AppPalette palette) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(AppCopy.labModoCientifico,
          style: TextStyle(color: palette.primary, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      TextField(
        controller: _input,
        maxLines: 3,
        style: TextStyle(color: palette.text),
        decoration: const InputDecoration(labelText: 'Texto'),
      ),
      const SizedBox(height: 8),
      Text('Desplazamiento: $_caesarShift',
          style: TextStyle(color: palette.text)),
      Slider(
        value: _caesarShift.toDouble(),
        min: 1,
        max: 25,
        divisions: 24,
        activeColor: palette.primary,
        onChanged: (v) => setState(() => _caesarShift = v.round()),
      ),
      Row(children: [
        Expanded(
          child: FilledButton(
            onPressed: () {
              setState(() =>
                  _output = _caesar(_input.text, _caesarShift, encode: true));
              _grantXp();
            },
            child: Text(AppCopy.cifrarBoton),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              setState(() =>
                  _output = _caesar(_input.text, _caesarShift, encode: false));
              _grantXp();
            },
            child: Text(AppCopy.descifrarBoton),
          ),
        ),
      ]),
      _outputBox(palette),
    ]);
  }

  Widget _hashPanel(AppPalette palette) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      TextField(
          controller: _input,
          maxLines: 2,
          decoration: const InputDecoration(labelText: 'Texto a hashear')),
      const SizedBox(height: 12),
      Wrap(spacing: 8, children: [
        FilledButton(onPressed: () => _runHash('md5'), child: const Text('MD5')),
        FilledButton(
            onPressed: () => _runHash('sha256'), child: const Text('SHA-256')),
        FilledButton(
            onPressed: () => _runHash('sha1'), child: const Text('SHA-1')),
      ]),
      _outputBox(palette),
    ]);
  }

  Widget _freqPanel(AppPalette palette) {
    return Column(children: [
      TextField(
          controller: _input,
          maxLines: 4,
          decoration: const InputDecoration(
              labelText: 'Texto en español para analizar')),
      const SizedBox(height: 12),
      FilledButton(
          onPressed: _runFreq, child: const Text('Analizar frecuencia')),
      Expanded(child: SingleChildScrollView(child: _outputBox(palette))),
    ]);
  }

  Widget _classifierPanel(AppPalette palette) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text(
          'Clasificador spam vs legítimo (palabras clave). Prueba: "OFERTA URGENTE gana GRATIS" vs "Reunión del equipo el lunes".'),
      const SizedBox(height: 12),
      TextField(
          controller: _input,
          maxLines: 4,
          decoration: const InputDecoration(labelText: 'Mensaje')),
      const SizedBox(height: 12),
      FilledButton(
          onPressed: _runClassifier, child: const Text('Clasificar')),
      _outputBox(palette),
    ]);
  }

  Widget _regressionPanel(AppPalette palette) {
    return Column(children: [
      TextField(
          controller: _input,
          decoration: const InputDecoration(
              labelText: 'X (ej: 1,2,3,4,5)')),
      TextField(
          controller: _input2,
          decoration: const InputDecoration(
              labelText: 'Y (ej: 2,4,5,4,5)')),
      const SizedBox(height: 12),
      FilledButton(
          onPressed: _runRegression,
          child: const Text('Calcular regresión')),
      _outputBox(palette),
    ]);
  }

  Widget _breakPanel(AppPalette palette) {
    return Column(children: [
      TextField(
          controller: _input,
          maxLines: 3,
          decoration: const InputDecoration(
              labelText: 'Texto cifrado (César)')),
      const SizedBox(height: 12),
      FilledButton(
          onPressed: _breakCaesar, child: const Text('Romper cifrado')),
      Expanded(child: SingleChildScrollView(child: _outputBox(palette))),
    ]);
  }

  Widget _chatbotPanel(AppPalette palette) {
    return Column(children: [
      Expanded(
        child: ListView.builder(
          itemCount: _chatLog.length,
          itemBuilder: (_, i) {
            final m = _chatLog[i];
            return Align(
              alignment: m.$1 ? Alignment.centerLeft : Alignment.centerRight,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: m.$1 ? palette.surface : palette.primary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(m.$2),
              ),
            );
          },
        ),
      ),
      Row(children: [
        Expanded(
            child: TextField(
                controller: _chatInput,
                decoration: const InputDecoration(hintText: 'Escribe al bot…'),
                onSubmitted: (_) => _labChatSend())),
        IconButton(onPressed: _labChatSend, icon: const Icon(Icons.send)),
      ]),
    ]);
  }

  Widget _playground(AppPalette palette) {
    return SingleChildScrollView(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(
          spacing: 8,
          children: List.generate(_playgroundExamples.length, (i) {
            return ActionChip(
              label: Text(_playgroundExamples[i].$1),
              onPressed: () {
                _codeCtrl.text = _playgroundExamples[i].$2;
                setState(() => _output = '');
              },
            );
          }),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _codeCtrl,
          maxLines: 8,
          style: TextStyle(
              fontFamily: 'monospace', color: palette.success, fontSize: 13),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _runPlayground,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Ejecutar'),
        ),
        _outputBox(palette),
      ]),
    );
  }
}
