import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/content_service.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';

class DailyLoopWidget extends StatefulWidget {
  const DailyLoopWidget({super.key});

  @override
  State<DailyLoopWidget> createState() => _DailyLoopWidgetState();
}

class _DailyLoopWidgetState extends State<DailyLoopWidget> {
  bool? _done;
  final _progress = ProgressService();

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? 'anon';

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final svc = context.read<ContentService>();
    final done = await svc.completoAccionHoy(_uid);
    if (!mounted) return;
    setState(() => _done = done);
  }

  Future<void> _complete() async {
    final svc = context.read<ContentService>();
    final petCtrl = context.read<PetController>();
    await svc.marcarAccionHoy(_uid);
    await _progress.addDailyXp(25);
    if (!mounted) return;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    await petCtrl.addXP(amount: 25, userId: uid);
    if (!mounted) return;
    setState(() => _done = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('+25 XP — Acción diaria completada')),
    );
  }

  _DailyAction _todayAction() {
    final weekday = DateTime.now().weekday;
    return switch (weekday) {
      1 || 3 || 5 => _DailyAction(
          icon: Icons.menu_book,
          titulo: 'Lee un párrafo',
          desc: 'Continúa donde lo dejaste',
          action: 'read'),
      2 || 4 => _DailyAction(
          icon: Icons.help_outline,
          titulo: 'Responde 1 pregunta',
          desc: 'Pon a prueba lo aprendido',
          action: 'quiz'),
      6 => _DailyAction(
          icon: Icons.science_outlined,
          titulo: 'Entrena a tu pet',
          desc: 'Visita el laboratorio',
          action: 'lab'),
      _ => _DailyAction(
          icon: Icons.lightbulb_outline,
          titulo: 'Recuerda algo',
          desc: 'Tarjeta de repaso',
          action: 'review'),
    };
  }

  void _execute(_DailyAction a) {
    switch (a.action) {
      case 'read':
      case 'quiz':
      case 'review':
        final svc = context.read<ContentService>();
        final progress = ProgressService();
        progress.getReadArticles().then((set) {
          if (!mounted) return;
          if (set.isNotEmpty) {
            final id = set.first;
            final art = svc.getById(id);
            if (art != null) {
              context.push('/article/${art.id}');
              _complete();
              return;
            }
          }
          context.go('/library');
          _complete();
        });
        break;
      case 'lab':
        context.go('/lab');
        _complete();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    if (_done == null) return const SizedBox.shrink();
    if (_done == true) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: palette.success.withValues(alpha: 0.1),
          border: Border.all(color: palette.success.withValues(alpha: 0.3)),
        ),
        child: Row(children: [
          Icon(Icons.check_circle, color: palette.success, size: 20),
          const SizedBox(width: 10),
          Text(AppCopy.yaEjercitaste,
              style: TextStyle(
                  color: palette.success, fontWeight: FontWeight.w600)),
        ]),
      );
    }
    final a = _todayAction();
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            palette.primary.withValues(alpha: 0.25),
            palette.secondary.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: palette.primary.withValues(alpha: 0.4)),
      ),
      child: Row(children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: palette.primary.withValues(alpha: 0.2)),
          child: Icon(a.icon, color: palette.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text('Reto diario',
                  style: TextStyle(
                      color: palette.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2)),
              const SizedBox(height: 2),
              Text(a.titulo,
                  style: TextStyle(
                      color: palette.text,
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
              Text(a.desc,
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.6),
                      fontSize: 12)),
            ])),
        FilledButton(
          onPressed: () => _execute(a),
          style: FilledButton.styleFrom(
              backgroundColor: palette.primary,
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10)),
          child: const Text('Empezar'),
        ),
      ]),
    );
  }
}

class _DailyAction {
  final IconData icon;
  final String titulo;
  final String desc;
  final String action;
  _DailyAction({
    required this.icon,
    required this.titulo,
    required this.desc,
    required this.action,
  });
}
