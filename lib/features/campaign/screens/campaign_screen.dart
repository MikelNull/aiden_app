import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/campaign_data.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';

class CampaignScreen extends StatefulWidget {
  const CampaignScreen({super.key});
  @override
  State<CampaignScreen> createState() => _CampaignScreenState();
}

class _CampaignScreenState extends State<CampaignScreen> {
  final _progress = ProgressService();
  Set<String> _completedMissions = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final m = await _progress.getCompletedMissions();
    if (mounted) setState(() => _completedMissions = m);
  }

  double _progressOf(CampaignWorld w) {
    if (w.misiones.isEmpty) return 0;
    final done =
        w.misiones.where((m) => _completedMissions.contains(m.id)).length;
    return done / w.misiones.length;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final pet = context.watch<PetController>().pet;
    final level = pet?.nivel ?? 1;

    return AnimatedBackground(
      context: 'campaign',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('Campaña DataVerse'),
          leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios)),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          itemCount: campaignWorlds.length,
          itemBuilder: (ctx, i) {
            final w = campaignWorlds[i];
            final unlocked = level >= w.nivelRequerido;
            final p = _progressOf(w);
            return _worldCard(w, palette, unlocked, p, level);
          },
        ),
      ),
    );
  }

  Widget _worldCard(CampaignWorld w, AppPalette palette, bool unlocked,
      double progress, int level) {
    final color = Color(int.parse('FF${w.colorHex}', radix: 16));
    return GestureDetector(
      onTap: unlocked
          ? () async {
              await context.push('/campaign/world/${w.id}');
              if (mounted) _load();
            }
          : null,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: unlocked
                ? [
                    color.withValues(alpha: 0.25),
                    palette.surface,
                  ]
                : [
                    palette.surface,
                    palette.surface,
                  ],
          ),
          border: Border.all(
              color: unlocked
                  ? color.withValues(alpha: 0.5)
                  : palette.text.withValues(alpha: 0.1),
              width: 1.5),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: color.withValues(alpha: unlocked ? 0.25 : 0.05),
                  ),
                  child: Text(w.icono,
                      style: const TextStyle(fontSize: 28)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mundo ${w.numero}',
                            style: TextStyle(
                                color: color,
                                fontSize: 11,
                                letterSpacing: 2,
                                fontWeight: FontWeight.bold)),
                        Text(w.titulo,
                            style: TextStyle(
                                color: palette.text,
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                      ]),
                ),
                if (!unlocked)
                  Icon(Icons.lock,
                      color: palette.text.withValues(alpha: 0.4)),
              ]),
              const SizedBox(height: 12),
              Text(
                  unlocked
                      ? w.subtitulo
                      : 'Desbloquea al nivel ${w.nivelRequerido} de tu DataPet.',
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.7),
                      fontSize: 13,
                      height: 1.4)),
              if (unlocked) ...[
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: palette.surface,
                    valueColor: AlwaysStoppedAnimation(color),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                    '${(progress * 100).round()}% — '
                    '${w.misiones.where((m) => _completedMissions.contains(m.id)).length}/${w.misiones.length} misiones',
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.55),
                        fontSize: 11)),
              ],
            ]),
      ),
    );
  }
}
