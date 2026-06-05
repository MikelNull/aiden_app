import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';

/// Mini-juego sencillo de ciberseguridad.
/// Caen "paquetes" desde arriba: los verdes deben dejarse pasar (datos legítimos),
/// los rojos son atacantes y hay que tocarlos para bloquearlos antes de que
/// lleguen al suelo (la red).
class DefendNetworkScreen extends StatefulWidget {
  const DefendNetworkScreen({super.key});
  @override
  State<DefendNetworkScreen> createState() => _DefendNetworkScreenState();
}

class _DefendNetworkScreenState extends State<DefendNetworkScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _animCtrl;
  Timer? _spawnTimer;
  final _rng = Random();
  final _progress = ProgressService();

  final List<_Packet> _packets = [];
  int _score = 0;
  int _lives = 5;
  bool _running = false;
  bool _paused = false;
  int _highScore = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _animCtrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..addListener(_tick)
          ..repeat();
    _loadHs();
  }

  Future<void> _loadHs() async {
    final hs = await _progress.getDefendNetworkHighScore();
    if (mounted) setState(() => _highScore = hs);
  }

  void _start() {
    setState(() {
      _packets.clear();
      _score = 0;
      _lives = 5;
      _running = true;
      _paused = false;
    });
    _spawnTimer?.cancel();
    _spawnTimer = Timer.periodic(
        const Duration(milliseconds: 800), (_) => _spawn());
  }

  void _spawn() {
    if (!_running || _paused) return;
    final isAttack = _rng.nextDouble() < 0.55;
    setState(() {
      _packets.add(_Packet(
        x: 0.1 + _rng.nextDouble() * 0.8,
        y: 0,
        isAttack: isAttack,
        speed: 0.005 + _rng.nextDouble() * 0.005,
        type: isAttack
            ? ['MALWARE', 'PHISH', 'DDoS', 'XSS'][_rng.nextInt(4)]
            : ['HTTPS', 'OK', 'DNS', 'API'][_rng.nextInt(4)],
      ));
    });
  }

  void _tick() {
    if (!_running || _paused) return;
    final toRemove = <_Packet>[];
    for (final p in _packets) {
      p.y += p.speed;
      if (p.y >= 1) {
        toRemove.add(p);
        if (p.isAttack) {
          _lives--;
          HapticFeedback.heavyImpact();
        }
      }
    }
    if (toRemove.isNotEmpty || _lives <= 0) {
      setState(() => _packets.removeWhere(toRemove.contains));
      if (_lives <= 0) _end();
    }
  }

  void _tap(_Packet p) {
    if (!_running) return;
    HapticFeedback.lightImpact();
    setState(() {
      _packets.remove(p);
      if (p.isAttack) {
        _score += 10;
      } else {
        _lives--;
        if (_lives <= 0) _end();
      }
    });
  }

  Future<void> _end() async {
    _running = false;
    _spawnTimer?.cancel();
    await _progress.markExperimentDone('defend_network');
    await _progress.setDefendNetworkHighScore(_score);
    await _progress.addDailyXp(_score);
    if (!mounted) return;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    await context.read<PetController>().addXP(amount: _score ~/ 2, userId: uid);
    if (!mounted) return;
    final newHs = await _progress.getDefendNetworkHighScore();
    if (!mounted) return;
    setState(() => _highScore = newHs);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Defensa terminada'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Puntuación: $_score',
              style: const TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Record: $newHs'),
          Text('+${_score ~/ 2} XP para tu pet'),
        ]),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                _start();
              },
              child: const Text('Jugar otra vez')),
          TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                if (mounted) context.pop();
              },
              child: const Text('Salir')),
        ],
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      setState(() => _paused = true);
    } else if (state == AppLifecycleState.resumed) {
      setState(() => _paused = false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _spawnTimer?.cancel();
    _animCtrl.dispose();
    super.dispose();
  }

  Widget _packetWidget(_Packet p) {
    return Positioned.fill(
      child: Align(
        alignment: Alignment(p.x * 2 - 1, p.y * 2 - 1),
        child: GestureDetector(
          onTap: () => _tap(p),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: p.isAttack ? Colors.red : Colors.green,
              boxShadow: [
                BoxShadow(
                    color: (p.isAttack ? Colors.red : Colors.green)
                        .withValues(alpha: 0.5),
                    blurRadius: 8)
              ],
            ),
            child: Text(p.type,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12)),
          ),
        ),
      ),
    );
  }

  Widget _intro(AppPalette palette) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Defiende tu red',
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 28,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(
                  'Caen paquetes desde arriba. '
                  'Toca los ROJOS (atacantes) antes de que lleguen a la red. '
                  'Deja pasar los VERDES (tráfico legítimo). '
                  'Si tocas uno verde por error, pierdes una vida.',
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.8),
                      height: 1.5)),
              const SizedBox(height: 24),
              Row(children: [
                _legend(Colors.red, 'Atacante: tócalo', palette),
                const SizedBox(width: 16),
                _legend(Colors.green, 'Legítimo: déjalo', palette),
              ]),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _start,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Empezar partida'),
                  style: FilledButton.styleFrom(
                      backgroundColor: palette.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14)),
                ),
              ),
            ]),
      ),
    );
  }

  Widget _legend(Color color, String text, AppPalette palette) {
    return Row(children: [
      Container(
          width: 14,
          height: 14,
          decoration:
              BoxDecoration(shape: BoxShape.circle, color: color)),
      const SizedBox(width: 6),
      Text(text, style: TextStyle(color: palette.text, fontSize: 12)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return AnimatedBackground(
      context: 'minigame',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('Defend the Network'),
          leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios)),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                  child: Text('🏆 $_highScore',
                      style: TextStyle(color: palette.text))),
            ),
          ],
        ),
        body: !_running
            ? _intro(palette)
            : Stack(children: [
                ..._packets.map(_packetWidget),
                Positioned(
                  top: 8,
                  left: 16,
                  right: 16,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: palette.surface),
                          child: Text('Puntos: $_score',
                              style: TextStyle(color: palette.text)),
                        ),
                        Row(
                            children: List.generate(
                                5,
                                (i) => Icon(Icons.shield,
                                    color: i < _lives
                                        ? Colors.cyan
                                        : palette.text
                                            .withValues(alpha: 0.2),
                                    size: 18))),
                      ]),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 4,
                    color: palette.primary,
                  ),
                ),
              ]),
      ),
    );
  }
}

class _Packet {
  double x;
  double y;
  final bool isAttack;
  final double speed;
  final String type;
  _Packet(
      {required this.x,
      required this.y,
      required this.isAttack,
      required this.speed,
      required this.type});
}
