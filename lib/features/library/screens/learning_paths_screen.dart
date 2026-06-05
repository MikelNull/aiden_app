import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/content_service.dart';
import '../../../services/progress_service.dart';

class LearningPathsScreen extends StatefulWidget {
  const LearningPathsScreen({super.key});

  @override
  State<LearningPathsScreen> createState() => _LearningPathsScreenState();
}

class _LearningPathsScreenState extends State<LearningPathsScreen> {
  final _progress = ProgressService();
  Set<String> _completados = {};

  @override
  void initState() {
    super.initState();
    _progress.getReadArticles().then((s) {
      if (mounted) setState(() => _completados = s);
    });
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final svc = context.read<ContentService>();
    final paths = svc.getAllPaths();

    if (paths.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.route,
                size: 64, color: palette.text.withValues(alpha: 0.3)),
            const SizedBox(height: 16),
            Text(AppCopy.sinActividad,
                style:
                    TextStyle(color: palette.text.withValues(alpha: 0.6))),
          ]),
        ),
      );
    }

    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
        child: Align(
            alignment: Alignment.centerLeft,
            child: Text(AppCopy.pathsSubtitulo,
                style: TextStyle(
                    color: palette.text.withValues(alpha: 0.6),
                    fontSize: 12))),
      ),
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          itemCount: paths.length,
          itemBuilder: (ctx, i) {
            final path = paths[i];
            final progress =
                svc.getPathProgress(path.id, _completados.toList());
            return _PathCard(
                path: path,
                progress: progress,
                palette: palette,
                onTap: () => _showPath(path));
          },
        ),
      ),
    ]);
  }

  void _showPath(LearningPath path) {
    final palette = context.read<ThemeProvider>().palette;
    final svc = context.read<ContentService>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: palette.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.95,
        minChildSize: 0.4,
        expand: false,
        builder: (ctx, scroll) {
          final progress =
              svc.getPathProgress(path.id, _completados.toList());
          final complete = progress >= 1.0;
          return ListView(
            controller: scroll,
            padding: const EdgeInsets.all(24),
            children: [
              Center(
                  child: Text(path.icono,
                      style: const TextStyle(fontSize: 48))),
              const SizedBox(height: 12),
              Text(path.titulo,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(path.descripcion,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.7),
                      height: 1.5)),
              const SizedBox(height: 12),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                _chip('${path.tiempoTotalMin} min', palette.secondary,
                    palette),
                const SizedBox(width: 6),
                _chip('${path.articulosEnOrden.length} artículos',
                    palette.primary, palette),
              ]),
              const SizedBox(height: 20),
              LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: palette.background,
                valueColor: AlwaysStoppedAnimation(path.color),
              ),
              const SizedBox(height: 24),
              ...path.articulosEnOrden.asMap().entries.map((e) {
                final art = svc.getById(e.value);
                final done = _completados.contains(e.value);
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor:
                        done ? palette.success : palette.surface,
                    child: done
                        ? const Icon(Icons.check, color: Colors.white)
                        : Text('${e.key + 1}',
                            style: TextStyle(color: palette.text)),
                  ),
                  title: Text(art?.titulo ?? e.value,
                      style: TextStyle(color: palette.text)),
                  subtitle: art != null
                      ? Text('${art.tiempoLecturaMin} min',
                          style: TextStyle(
                              color: palette.text.withValues(alpha: 0.5),
                              fontSize: 12))
                      : null,
                  trailing: art != null
                      ? const Icon(Icons.chevron_right)
                      : null,
                  onTap: art == null
                      ? null
                      : () {
                          Navigator.pop(ctx);
                          context.push('/article/${art.id}');
                        },
                );
              }),
              if (complete) ...[
                const SizedBox(height: 24),
                _Certificate(path: path, palette: palette),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      _progress.markPathDone(path.id);
                      context.push('/certificate/${path.id}');
                    },
                    icon: const Icon(Icons.workspace_premium),
                    label: const Text('Ver y compartir certificado'),
                    style: FilledButton.styleFrom(
                        backgroundColor: path.color,
                        padding:
                            const EdgeInsets.symmetric(vertical: 14)),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _chip(String label, Color color, AppPalette palette) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: color.withValues(alpha: 0.15),
        ),
        child: Text(label,
            style: TextStyle(
                color: color, fontSize: 11, fontWeight: FontWeight.bold)),
      );
}

class _PathCard extends StatelessWidget {
  final LearningPath path;
  final double progress;
  final AppPalette palette;
  final VoidCallback onTap;
  const _PathCard({
    required this.path,
    required this.progress,
    required this.palette,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (progress * 100).round();
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: palette.surface,
            border:
                Border.all(color: path.color.withValues(alpha: 0.3)),
          ),
          child: Row(children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: path.color.withValues(alpha: 0.15)),
              child: Center(
                  child: Text(path.icono,
                      style: const TextStyle(fontSize: 24))),
            ),
            const SizedBox(width: 14),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(path.titulo,
                      style: TextStyle(
                          color: palette.text,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                  if (path.descripcion.isNotEmpty)
                    Text(path.descripcion,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: palette.text.withValues(alpha: 0.5),
                            fontSize: 12)),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      minHeight: 5,
                      backgroundColor: palette.background,
                      valueColor: AlwaysStoppedAnimation(path.color),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                      '$pct% — ${path.articulosEnOrden.length} artículos',
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.5),
                          fontSize: 11)),
                ])),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right,
                color: palette.text.withValues(alpha: 0.3)),
          ]),
        ),
      ),
    );
  }
}

class _Certificate extends StatelessWidget {
  final LearningPath path;
  final AppPalette palette;
  const _Certificate({required this.path, required this.palette});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(colors: [
          path.color.withValues(alpha: 0.3),
          path.color.withValues(alpha: 0.1),
        ]),
        border: Border.all(color: path.color),
      ),
      child: Column(children: [
        Icon(Icons.workspace_premium, size: 48, color: path.color),
        const SizedBox(height: 8),
        Text('CERTIFICADO',
            style: TextStyle(
                color: path.color,
                fontWeight: FontWeight.bold,
                letterSpacing: 2)),
        const SizedBox(height: 8),
        Text(path.certificadoTitulo,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: palette.text,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      ]),
    );
  }
}
