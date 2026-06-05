import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/achievements_service.dart';
import '../../../services/content_service.dart';
import '../../../services/level_gates.dart';
import '../../../services/progress_service.dart';
import '../../../services/user_service.dart';
import '../../pet/controllers/pet_controller.dart';
import '../../pet/widgets/animated_datapet.dart';
import '../../auth/controllers/auth_controller.dart';
import '../widgets/pet_display.dart';
import '../widgets/dato_del_dia_card.dart';
import '../widgets/weekly_summary_widget.dart';
import '../widgets/daily_loop_widget.dart';
import '../widgets/remote_banner_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _progress = ProgressService();
  final _achievements = AchievementsService();
  int _streak = 0;
  int _shields = 0;
  List<String> _readIds = [];
  int _tapCount = 0;
  bool _checkedPet = false;
  bool _checkedWowMoments = false;

  @override
  void initState() {
    super.initState();
    _load();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ensurePetExists();
      _checkWowMoments();
    });
  }

  Future<void> _ensurePetExists() async {
    if (_checkedPet) return;
    _checkedPet = true;
    final petCtrl = context.read<PetController>();
    if (petCtrl.isLoading) {
      await Future.delayed(const Duration(milliseconds: 600));
    }
    if (!mounted) return;
    if (petCtrl.pet == null && FirebaseAuth.instance.currentUser != null) {
      context.go('/pet-selection');
    }
  }

  Future<void> _checkWowMoments() async {
    if (_checkedWowMoments) return;
    _checkedWowMoments = true;
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    final pet = context.read<PetController>().pet;
    if (pet == null) return;
    final streak = await _progress.getStreak();
    final unlocked = await _achievements.checkAll(pet: pet, streak: streak);
    if (!mounted) return;
    if (unlocked.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Insignia desbloqueada: ${unlocked.first.label}'),
        duration: const Duration(seconds: 3),
      ));
    }
    if (pet.nivel >= 5 && !(await _progress.wasShown('letter_level_5'))) {
      await _progress.markShown('letter_level_5');
      if (!mounted) return;
      context.push('/pet-letter/level_5');
      return;
    }
    if (streak >= 7 && !(await _progress.wasShown('letter_streak_7'))) {
      await _progress.markShown('letter_streak_7');
      if (!mounted) return;
      context.push('/pet-letter/streak_7');
    }
  }

  Future<void> _load() async {
    final streak = await _progress.getStreak();
    final shields = await _progress.getShields();
    final read = await _progress.getReadArticles();
    if (!mounted) return;
    setState(() {
      _streak = streak;
      _shields = shields;
      _readIds = read.toList();
    });
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      try {
        final userService = context.read<UserService>();
        final result = await userService.checkAndUpdateStreak(uid);
        if (!mounted) return;
        setState(() {
          _streak = result.streak;
          _shields = result.shields;
        });
        await _progress.setShields(result.shields);
      } catch (_) {}
    }
  }

  void _onPetTap() {
    _tapCount++;
    if (_tapCount >= 5) {
      _tapCount = 0;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Tu DataPet te guiña un ojo'),
            duration: Duration(seconds: 2)),
      );
    }
  }

  IconData _catIcon(String c) => switch (c) {
        'ciencia_datos' => Icons.analytics_outlined,
        'ciberseguridad' => Icons.security_outlined,
        'agentes_ia' => Icons.smart_toy_outlined,
        _ => Icons.article_outlined,
      };

  String _saludoEstado() {
    final h = DateTime.now().hour;
    if (h < 12) return 'saludo_manana';
    if (h < 19) return 'saludo_tarde';
    return 'saludo_noche';
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final authCtrl = context.watch<AuthController>();
    final petCtrl = context.watch<PetController>();
    final content = context.read<ContentService>();
    final nombre = authCtrl.nombre ?? '';
    final pet = petCtrl.pet;

    final frase = pet != null
        ? content.getFrase(_saludoEstado(), pet.nivel, pet.tipo)
        : '';
    final saludoBase = AppCopy.saludo;
    final saludo = frase.isNotEmpty
        ? frase
        : (nombre.isEmpty ? saludoBase : '$saludoBase, $nombre');

    final recomendados =
        content.getRecomendados(pet?.tipo ?? 'lumis', _readIds);
    final unread = recomendados.take(3).toList();
    final recent = content
        .getAll()
        .where((a) => _readIds.contains(a.id))
        .take(2)
        .toList();

    return AnimatedBackground(
      context: 'home',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 16),
                  child: Row(children: [
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(saludo,
                                style: TextStyle(
                                    color: palette.text,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold)),
                            if (pet != null)
                              Text('Nivel ${pet.nivel} — ${pet.nombre}',
                                  style: TextStyle(
                                      color: palette.text
                                          .withValues(alpha: 0.6),
                                      fontSize: 13)),
                          ]),
                    ),
                    _StreakChip(streak: _streak, shields: _shields),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => context.push('/settings'),
                      icon: Icon(Icons.settings_outlined,
                          color: palette.text.withValues(alpha: 0.8)),
                    ),
                  ]),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: PetDisplay(controller: petCtrl, onPetTap: _onPetTap),
                ),
              ),
              const SliverToBoxAdapter(child: RemoteBannerWidget()),
              const SliverToBoxAdapter(child: DatoDelDiaCard()),
              const SliverToBoxAdapter(child: DailyLoopWidget()),
              const SliverToBoxAdapter(child: WeeklySummaryWidget()),
              SliverToBoxAdapter(
                child: _campaignTile(palette, pet?.nivel ?? 1),
              ),
              SliverToBoxAdapter(
                child: _minigamesRow(palette),
              ),
              if (recent.isNotEmpty) ...[
                _SectionHeader(
                    title: AppCopy.continuarAprendiendo,
                    palette: palette,
                    onSeeAll: () => context.go('/library')),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: recent.length,
                      itemBuilder: (ctx, i) {
                        final a = recent[i];
                        return GestureDetector(
                          onTap: () => context.push('/article/${a.id}'),
                          child: Container(
                            width: 200,
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: palette.surface,
                              border: Border.all(
                                  color: palette.primary
                                      .withValues(alpha: 0.2)),
                            ),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(_catIcon(a.categoria),
                                      color: palette
                                          .categoryColor(a.categoria),
                                      size: 20),
                                  const SizedBox(height: 8),
                                  Text(a.titulo,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: palette.text,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600)),
                                ]),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
              _SectionHeader(
                  title: AppCopy.recomendadoParaTi,
                  palette: palette,
                  onSeeAll: () => context.go('/library')),
              if (unread.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: palette.surface,
                        border: Border.all(
                            color: palette.primary.withValues(alpha: 0.1)),
                      ),
                      child: Row(children: [
                        Icon(Icons.menu_book_outlined,
                            color: palette.text.withValues(alpha: 0.4)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(AppCopy.sinActividad,
                                style: TextStyle(
                                    color:
                                        palette.text.withValues(alpha: 0.6),
                                    fontSize: 13))),
                      ]),
                    ),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) {
                      final a = unread[i];
                      return GestureDetector(
                        onTap: () => context.push('/article/${a.id}'),
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 6),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: palette.surface,
                            border: Border.all(
                                color: palette.primary
                                    .withValues(alpha: 0.15)),
                          ),
                          child: Row(children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: palette
                                    .categoryColor(a.categoria)
                                    .withValues(alpha: 0.15),
                              ),
                              child: Icon(_catIcon(a.categoria),
                                  color:
                                      palette.categoryColor(a.categoria)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                  Text(a.titulo,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: palette.text,
                                          fontWeight: FontWeight.w600)),
                                  Text(a.resumen,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: palette.text
                                              .withValues(alpha: 0.5),
                                          fontSize: 12)),
                                ])),
                            Text('+${a.xpReward}XP',
                                style: TextStyle(
                                    color: palette.primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold)),
                          ]),
                        ),
                      );
                    },
                    childCount: unread.length,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 80)),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/chat'),
          backgroundColor: palette.primary,
          child: AnimatedDataPet(
              tipo: petCtrl.pet?.tipo ?? 'lumis', size: 40),
        ),
      ),
    );
  }

  Widget _campaignTile(AppPalette palette, int petLevel) {
    final unlocked = LevelGates.isUnlocked('campaign', petLevel);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
      child: GestureDetector(
        onTap: unlocked ? () => context.push('/campaign') : null,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: unlocked
                  ? [
                      const Color(0xFF7B2FFF).withValues(alpha: 0.3),
                      const Color(0xFF00E5FF).withValues(alpha: 0.2),
                    ]
                  : [palette.surface, palette.surface],
            ),
            border: Border.all(
                color: unlocked
                    ? palette.primary.withValues(alpha: 0.4)
                    : palette.text.withValues(alpha: 0.1)),
          ),
          child: Row(children: [
            const Text('🌌', style: TextStyle(fontSize: 32)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Campaña DataVerse',
                        style: TextStyle(
                            color: palette.text,
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                    Text(
                        unlocked
                            ? 'Explora 3 mundos con misiones progresivas'
                            : LevelGates.lockMessage('campaign'),
                        style: TextStyle(
                            color: palette.text.withValues(alpha: 0.6),
                            fontSize: 12)),
                  ]),
            ),
            Icon(unlocked ? Icons.arrow_forward_ios : Icons.lock,
                color: palette.text.withValues(alpha: 0.5), size: 16),
          ]),
        ),
      ),
    );
  }

  Widget _minigamesRow(AppPalette palette) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      child: Row(children: [
        Expanded(
          child: _miniCard(
              palette,
              icon: Icons.shield_outlined,
              title: 'Phishing',
              color: const Color(0xFF00E5FF),
              onTap: () => context.push('/minigames/phishing')),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _miniCard(
              palette,
              icon: Icons.password_outlined,
              title: 'Contraseñas',
              color: const Color(0xFFFF6B35),
              onTap: () => context.push('/minigames/password')),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _miniCard(
              palette,
              icon: Icons.sports_esports_outlined,
              title: 'Arena',
              color: const Color(0xFF7B2FFF),
              onTap: () => context.go('/challenges')),
        ),
      ]),
    );
  }

  Widget _miniCard(AppPalette palette,
      {required IconData icon,
      required String title,
      required Color color,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: palette.surface,
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Column(children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 6),
          Text(title,
              style: TextStyle(
                  color: palette.text,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final AppPalette palette;
  final VoidCallback? onSeeAll;
  const _SectionHeader(
      {required this.title, required this.palette, this.onSeeAll});

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 12, 8),
          child: Row(children: [
            Expanded(
                child: Text(title,
                    style: TextStyle(
                        color: palette.text,
                        fontSize: 16,
                        fontWeight: FontWeight.bold))),
            if (onSeeAll != null)
              TextButton(
                  onPressed: onSeeAll,
                  child: Text('Ver todo',
                      style:
                          TextStyle(color: palette.primary, fontSize: 12))),
          ]),
        ),
      );
}

class _StreakChip extends StatelessWidget {
  final int streak, shields;
  const _StreakChip({required this.streak, required this.shields});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color(0xFFFF6B35).withValues(alpha: 0.15),
          border: Border.all(
              color: const Color(0xFFFF6B35).withValues(alpha: 0.3)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.local_fire_department,
              color: Color(0xFFFF6B35), size: 14),
          const SizedBox(width: 4),
          Text('$streak',
              style: const TextStyle(
                  color: Color(0xFFFF6B35), fontWeight: FontWeight.bold)),
          if (shields > 0) ...[
            const SizedBox(width: 6),
            const Icon(Icons.shield, color: Colors.blue, size: 12),
            Text('$shields',
                style: const TextStyle(color: Colors.blue, fontSize: 11)),
          ],
        ]),
      );
}
