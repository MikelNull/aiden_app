import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/campaign_data.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/progress_service.dart';

class WorldScreen extends StatefulWidget {
  final String worldId;
  const WorldScreen({super.key, required this.worldId});
  @override
  State<WorldScreen> createState() => _WorldScreenState();
}

class _WorldScreenState extends State<WorldScreen> {
  final _progress = ProgressService();
  Set<String> _done = {};
  Set<String> _readArticles = {};
  Set<String> _doneExperiments = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final m = await _progress.getCompletedMissions();
    final r = await _progress.getReadArticles();
    final e = await _progress.getExperimentsDone();
    if (mounted) {
      setState(() {
        _done = m;
        _readArticles = r;
        _doneExperiments = e;
      });
    }
  }

  bool _isMissionDoable(CampaignMission m) {
    final readOk = _readArticles.contains(m.articuloId);
    final expOk = m.experimentoId == null
        ? true
        : _doneExperiments.contains(m.experimentoId);
    return readOk && expOk;
  }

  Future<void> _claim(CampaignMission m) async {
    if (_done.contains(m.id)) return;
    if (!_isMissionDoable(m)) return;
    await _progress.markMissionDone(m.id);
    await _progress.addDailyXp(m.xpRecompensa);
    if (!mounted) return;
    setState(() => _done.add(m.id));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Misión cumplida: +${m.xpRecompensa} XP'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final world = campaignWorlds.where((w) => w.id == widget.worldId).firstOrNull;
    if (world == null) {
      return Scaffold(
        backgroundColor: palette.background,
        appBar: AppBar(),
        body: const Center(child: Text('Mundo no encontrado')),
      );
    }
    final color = Color(int.parse('FF${world.colorHex}', radix: 16));

    return AnimatedBackground(
      context: 'campaign',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Mundo ${world.numero}'),
          leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios)),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            Text(world.titulo,
                style: TextStyle(
                    color: palette.text,
                    fontSize: 26,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(world.subtitulo,
                style: TextStyle(
                    color: color,
                    fontStyle: FontStyle.italic,
                    fontSize: 14)),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: palette.surface,
                border: Border(left: BorderSide(color: color, width: 3)),
              ),
              child: Text(world.narrativa,
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.85),
                      height: 1.5,
                      fontSize: 13)),
            ),
            const SizedBox(height: 22),
            ...world.misiones.asMap().entries.map((entry) {
              final idx = entry.key;
              final m = entry.value;
              return _missionTile(m, idx + 1, palette, color);
            }),
          ],
        ),
      ),
    );
  }

  Widget _missionTile(CampaignMission m, int number, AppPalette palette,
      Color worldColor) {
    final done = _done.contains(m.id);
    final doable = _isMissionDoable(m);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: palette.surface,
        border: Border.all(
            color: done
                ? Colors.green.withValues(alpha: 0.5)
                : palette.text.withValues(alpha: 0.08)),
      ),
      child: Row(children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done
                  ? Colors.green.withValues(alpha: 0.2)
                  : worldColor.withValues(alpha: 0.15)),
          child: done
              ? const Icon(Icons.check, color: Colors.green, size: 18)
              : Text('$number',
                  style: TextStyle(
                      color: worldColor, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(m.titulo,
                    style: TextStyle(
                        color: palette.text,
                        fontWeight: FontWeight.bold,
                        decoration: done
                            ? TextDecoration.lineThrough
                            : TextDecoration.none)),
                const SizedBox(height: 2),
                Text(m.descripcion,
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.6),
                        fontSize: 12)),
                const SizedBox(height: 6),
                Wrap(spacing: 6, children: [
                  _miniChip(
                      'Artículo',
                      _readArticles.contains(m.articuloId),
                      palette,
                      onTap: () =>
                          context.push('/article/${m.articuloId}')),
                  if (m.experimentoId != null)
                    _miniChip(
                        'Experimento',
                        _doneExperiments.contains(m.experimentoId),
                        palette,
                        onTap: () {
                          if (m.experimentoId == 'defend_network') {
                            context.push('/defend-network');
                          } else {
                            context.push(
                                '/lab-experiment/${m.experimentoId}?name=Experimento');
                          }
                        }),
                  _miniChip('+${m.xpRecompensa} XP', false, palette,
                      highlight: true),
                ]),
              ]),
        ),
        if (!done && doable)
          IconButton(
            onPressed: () => _claim(m),
            icon: const Icon(Icons.emoji_events, color: Colors.amber),
            tooltip: 'Reclamar recompensa',
          ),
      ]),
    );
  }

  Widget _miniChip(String label, bool ok, AppPalette palette,
      {bool highlight = false, VoidCallback? onTap}) {
    final color =
        ok ? Colors.green : (highlight ? palette.primary : palette.text);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: color.withValues(alpha: 0.12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (ok) ...[
            Icon(Icons.check, size: 12, color: color),
            const SizedBox(width: 3),
          ],
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 10, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}
