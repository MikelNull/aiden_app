import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/content_service.dart';
import '../../../services/progress_service.dart';

class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});
  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  Set<String> _unlocked = {};
  final _progress = ProgressService();

  @override
  void initState() {
    super.initState();
    _progress.getUnlockedGlossary().then((u) {
      if (mounted) setState(() => _unlocked = u);
    });
  }

  void _showTerm(GlosarioItem term) {
    final palette = context.read<ThemeProvider>().palette;
    final isLocked = !_unlocked.contains(term.id);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: palette.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (ctx, scroll) => Padding(
          padding: const EdgeInsets.all(24),
          child: isLocked
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                      Icon(Icons.lock,
                          size: 64,
                          color: palette.primary.withValues(alpha: 0.5)),
                      const SizedBox(height: 16),
                      Text('Término bloqueado',
                          style: TextStyle(
                              color: palette.text,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(AppCopy.terminoBloqueado,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: palette.text
                                  .withValues(alpha: 0.6))),
                    ])
              : ListView(controller: scroll, children: [
                  if (term.terminoIngles.isNotEmpty)
                    Text(term.terminoIngles,
                        style: TextStyle(
                            color: palette.primary,
                            fontSize: 12,
                            letterSpacing: 1)),
                  Text(term.termino,
                      style: TextStyle(
                          color: palette.text,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  if (term.definicionCompleta.isNotEmpty)
                    Text(term.definicionCompleta,
                        style: TextStyle(
                            color:
                                palette.text.withValues(alpha: 0.85),
                            height: 1.6)),
                  if (term.ejemplo.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    _Section('Ejemplo', term.ejemplo, palette),
                  ],
                  if (term.analogia.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _Section('Analogía', term.analogia, palette),
                  ],
                ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final svc = context.read<ContentService>();
    final terms = svc.getGlosario();

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        title: Text(AppCopy.glosarioTitulo),
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios)),
        actions: [
          IconButton(
            tooltip: 'Repaso espaciado',
            onPressed: () => context.push('/glossary/review'),
            icon: Icon(Icons.psychology_alt_outlined,
                color: palette.primary),
          ),
        ],
      ),
      body: terms.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.menu_book_outlined,
                      size: 64,
                      color: palette.text.withValues(alpha: 0.3)),
                  const SizedBox(height: 16),
                  Text(AppCopy.sinActividad,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.6))),
                ]),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.4,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12),
              itemCount: terms.length,
              itemBuilder: (ctx, i) {
                final term = terms[i];
                final isLocked = !_unlocked.contains(term.id);
                final catColor = palette.categoryColor(term.categoria);
                return GestureDetector(
                  onTap: () => _showTerm(term),
                  child: Stack(children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: palette.surface,
                        border: Border.all(
                            color: catColor.withValues(alpha: 0.2)),
                      ),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(term.termino,
                                style: TextStyle(
                                    color: palette.text,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 4),
                            Text(term.definicionCorta,
                                style: TextStyle(
                                    color: palette.text
                                        .withValues(alpha: 0.5),
                                    fontSize: 11),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(6),
                                  color:
                                      catColor.withValues(alpha: 0.15)),
                              child: Text(
                                  term.categoria.replaceAll('_', ' '),
                                  style: TextStyle(
                                      color: catColor,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ]),
                    ),
                    if (isLocked)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          decoration: BoxDecoration(
                              color: palette.background
                                  .withValues(alpha: 0.7)),
                          child: Center(
                              child: Icon(Icons.lock,
                                  color: palette.primary
                                      .withValues(alpha: 0.5),
                                  size: 28)),
                        ),
                      ),
                  ]),
                );
              },
            ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title, content;
  final AppPalette palette;
  const _Section(this.title, this.content, this.palette);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: palette.primary.withValues(alpha: 0.08),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      color: palette.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 13)),
              const SizedBox(height: 4),
              Text(content,
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.8),
                      fontSize: 13,
                      height: 1.5)),
            ]),
      );
}
