import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/progress_service.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../pet/controllers/pet_controller.dart';
import '../../pet/widgets/animated_datapet.dart';
import '../../pet/widgets/pet_share_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _progress = ProgressService();
  final _shareKey = GlobalKey();
  int _streak = 0;
  int _readCount = 0;
  Set<String> _badges = {};
  String _learningMode = 'explorador';
  bool _sharingPet = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await _progress.getStreak();
    final r = await _progress.getReadArticles();
    final b = await _progress.getBadges();
    final m = await _progress.getLearningMode();
    if (!mounted) return;
    setState(() {
      _streak = s;
      _readCount = r.length;
      _badges = b;
      _learningMode = m;
    });
  }

  Future<void> _sharePet() async {
    if (_sharingPet) return;
    final petCtrl = context.read<PetController>();
    final pet = petCtrl.pet;
    if (pet == null) return;
    setState(() => _sharingPet = true);
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      final boundary = _shareKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3);
      final byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final bytes = byteData.buffer.asUint8List();
      final dir = await getTemporaryDirectory();
      final file = File(
          '${dir.path}/aiden_pet_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes);
      await Share.shareXFiles([XFile(file.path)],
          text:
              'Mira a mi DataPet ${pet.nombre} (Nivel ${pet.nivel}) en AIDEN.');
    } catch (_) {
      if (mounted) {
        await Share.share(
            'Mi DataPet ${pet.nombre} (Nivel ${pet.nivel}) entrena conmigo en AIDEN.');
      }
    } finally {
      if (mounted) setState(() => _sharingPet = false);
    }
  }

  Future<void> _changeLearningMode() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _LearningModeSheet(current: _learningMode),
    );
    if (selected == null) return;
    await _progress.setLearningMode(selected);
    if (!mounted) return;
    setState(() => _learningMode = selected);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Modo cambiado a: ${_modeLabel(selected)}'),
    ));
  }

  String _modeLabel(String id) => switch (id) {
        'explorador' => 'Explorador',
        'estudiante' => 'Estudiante',
        'intensivo' => 'Intensivo (30 días)',
        _ => id,
      };

  Future<void> _renamePet(String actual) async {
    final controller = TextEditingController(text: actual);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cambiar nombre de tu DataPet'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 20,
          decoration: const InputDecoration(
            hintText: 'Nuevo nombre',
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () =>
                  Navigator.pop(ctx, controller.text.trim()),
              child: const Text('Guardar')),
        ],
      ),
    );
    controller.dispose();
    if (result == null || result.isEmpty || result == actual) return;
    if (!mounted) return;
    final ok = await context.read<PetController>().renamePet(result);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok
          ? 'Nombre actualizado: $result'
          : 'No se pudo actualizar el nombre'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final auth = context.watch<AuthController>();
    final petCtrl = context.watch<PetController>();
    final pet = petCtrl.pet;

    return AnimatedBackground(
      context: 'perfil',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(AppCopy.perfilTitulo,
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 24,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: palette.surface),
                child: Column(children: [
                  if (pet != null)
                    AnimatedDataPet(
                        tipo: pet.tipo,
                        evolutionStage: pet.etapaEvolucion,
                        size: 80),
                  const SizedBox(height: 12),
                  Text(auth.nombre ?? 'Sin nombre',
                      style: TextStyle(
                          color: palette.text,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  if (pet != null)
                    GestureDetector(
                      onTap: () => _renamePet(pet.nombre),
                      child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('${pet.nombre} — Nivel ${pet.nivel}',
                                style: TextStyle(
                                    color: palette.text
                                        .withValues(alpha: 0.6))),
                            const SizedBox(width: 6),
                            Icon(Icons.edit,
                                size: 14,
                                color: palette.text
                                    .withValues(alpha: 0.4)),
                          ]),
                    ),
                ]),
              ),
              const SizedBox(height: 16),
              Row(children: [
                _statCard(AppCopy.xpTotal, '${pet?.xp ?? 0}',
                    Icons.bolt, palette),
                const SizedBox(width: 8),
                _statCard(AppCopy.rachaActual, '$_streak',
                    Icons.local_fire_department, palette),
                const SizedBox(width: 8),
                _statCard(AppCopy.articulosLeidos, '$_readCount',
                    Icons.menu_book, palette),
              ]),
              const SizedBox(height: 24),
              Text(AppCopy.misInsignias,
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _badges.isEmpty
                  ? Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: palette.surface),
                      child: Text(AppCopy.sinInsignias,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color:
                                  palette.text.withValues(alpha: 0.6))),
                    )
                  : Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _badges
                          .map((b) => Tooltip(
                                message: _badgeTooltip(b),
                                triggerMode: TooltipTriggerMode.longPress,
                                showDuration: const Duration(seconds: 4),
                                child: Chip(
                                  avatar: Icon(_badgeIcon(b),
                                      size: 16, color: palette.primary),
                                  label: Text(_badgeLabel(b)),
                                  backgroundColor: palette.primary
                                      .withValues(alpha: 0.15),
                                  labelStyle:
                                      TextStyle(color: palette.text),
                                ),
                              ))
                          .toList(),
                    ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: palette.surface),
                child: Row(children: [
                  Icon(Icons.school_outlined, color: palette.primary),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text('Modo de aprendizaje',
                            style: TextStyle(
                                color: palette.text.withValues(alpha: 0.6),
                                fontSize: 11)),
                        Text(_modeLabel(_learningMode),
                            style: TextStyle(
                                color: palette.text,
                                fontWeight: FontWeight.bold)),
                      ])),
                  TextButton(
                      onPressed: _changeLearningMode,
                      child: const Text('Cambiar')),
                ]),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => context.push('/notes'),
                  icon: const Icon(Icons.sticky_note_2_outlined),
                  label: Text(AppCopy.misNotas),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => context.push('/pet-customize'),
                  icon: const Icon(Icons.face_retouching_natural_outlined),
                  label: const Text('Personalizar DataPet'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: (pet == null || _sharingPet) ? null : _sharePet,
                  icon: Icon(_sharingPet ? Icons.hourglass_empty : Icons.share),
                  label: Text(_sharingPet
                      ? 'Generando imagen...'
                      : AppCopy.botonCompartirPet),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () => context.push('/settings'),
                  icon: const Icon(Icons.settings),
                  label: Text(AppCopy.configTitulo),
                ),
              ),
              if (pet != null)
                Offstage(
                  offstage: true,
                  child: RepaintBoundary(
                    key: _shareKey,
                    child: PetShareCard(
                        pet: pet, ownerName: auth.nombre ?? 'Estudiante'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _badgeLabel(String id) => switch (id) {
        'first_article' => 'Primer artículo',
        'streak_7' => 'Racha 7 días',
        'streak_30' => 'Racha 30 días',
        'level_5' => 'Nivel 5',
        'level_10' => 'Nivel 10',
        'evolution_2' => 'Evolución II',
        'evolution_3' => 'Evolución III',
        'pioneer' => 'Pionero',
        'data_master' => 'Data Master',
        'cyber_guardian' => 'Guardián cibernético',
        'ai_explorer' => 'Explorador IA',
        _ => id,
      };

  IconData _badgeIcon(String id) => switch (id) {
        'first_article' => Icons.menu_book,
        'streak_7' || 'streak_30' => Icons.local_fire_department,
        'level_5' || 'level_10' => Icons.star,
        'evolution_2' || 'evolution_3' => Icons.auto_awesome,
        'pioneer' => Icons.history_edu,
        'data_master' => Icons.analytics,
        'cyber_guardian' => Icons.shield,
        'ai_explorer' => Icons.smart_toy,
        _ => Icons.emoji_events,
      };

  String _badgeTooltip(String id) => switch (id) {
        'first_article' => 'Lee tu primer artículo completo',
        'streak_7' => 'Mantén una racha de 7 días seguidos',
        'streak_30' => 'Mantén una racha de 30 días seguidos',
        'level_5' => 'Lleva a tu DataPet al nivel 5',
        'level_10' => 'Lleva a tu DataPet al nivel 10',
        'evolution_2' => 'Activa la primera evolución de tu DataPet',
        'evolution_3' => 'Alcanza la forma final de tu DataPet',
        'pioneer' => 'Explora todos los Pioneros de la IA',
        'data_master' => 'Completa 5 artículos de Ciencia de Datos',
        'cyber_guardian' => 'Completa 5 artículos de Ciberseguridad',
        'ai_explorer' => 'Completa 5 artículos de Agentes IA',
        _ => 'Insignia secreta del DataVerse',
      };

  Widget _statCard(
      String label, String value, IconData icon, AppPalette palette) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: palette.surface,
            border:
                Border.all(color: palette.primary.withValues(alpha: 0.2))),
        child: Column(children: [
          Icon(icon, color: palette.primary, size: 22),
          const SizedBox(height: 6),
          Text(value,
              style: TextStyle(
                  color: palette.text,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          Text(label,
              style: TextStyle(
                  color: palette.text.withValues(alpha: 0.5),
                  fontSize: 11)),
        ]),
      ),
    );
  }
}

class _LearningModeSheet extends StatelessWidget {
  final String current;
  const _LearningModeSheet({required this.current});

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return Padding(
      padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Modo de aprendizaje',
                style: TextStyle(
                    color: palette.text,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('Decide cómo quieres avanzar en AIDEN.',
                style: TextStyle(
                    color: palette.text.withValues(alpha: 0.6),
                    fontSize: 13)),
            const SizedBox(height: 16),
            _option(context, palette, 'explorador', 'Explorador',
                'Sin presión. Tú decides qué leer y cuándo.',
                Icons.explore_outlined),
            const SizedBox(height: 10),
            _option(context, palette, 'estudiante', 'Estudiante',
                'Plan semanal sugerido + bonus de XP al cumplirlo.',
                Icons.calendar_today_outlined),
            const SizedBox(height: 10),
            _option(context, palette, 'intensivo',
                'Intensivo (30 días)',
                'Contenido diario obligatorio. Para preparar entrevista o examen.',
                Icons.bolt_outlined),
            const SizedBox(height: 12),
          ]),
    );
  }

  Widget _option(BuildContext ctx, palette, String id, String label,
      String desc, IconData icon) {
    final isSel = current == id;
    return InkWell(
      onTap: () => Navigator.pop(ctx, id),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: isSel
                  ? palette.primary
                  : palette.text.withValues(alpha: 0.12)),
          color: isSel
              ? palette.primary.withValues(alpha: 0.08)
              : Colors.transparent,
        ),
        child: Row(children: [
          Icon(icon, color: palette.primary),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(label,
                    style: TextStyle(
                        color: palette.text,
                        fontWeight: FontWeight.bold)),
                Text(desc,
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.6),
                        fontSize: 12)),
              ])),
          if (isSel) Icon(Icons.check, color: palette.primary),
        ]),
      ),
    );
  }
}

