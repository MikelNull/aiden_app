import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/content_service.dart';

class PersonasScreen extends StatelessWidget {
  const PersonasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final svc = context.read<ContentService>();
    final lista = svc.getAllPersonajes();

    if (lista.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.people_alt_outlined,
                size: 64, color: palette.text.withValues(alpha: 0.3)),
            const SizedBox(height: 16),
            Text(AppCopy.sinActividad,
                style:
                    TextStyle(color: palette.text.withValues(alpha: 0.6))),
          ]),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: lista.length,
      itemBuilder: (ctx, i) {
        final p = lista[i];
        return _PersonaCard(
            persona: p,
            palette: palette,
            onTap: () => _showPersona(context, p, palette));
      },
    );
  }

  void _showPersona(
      BuildContext context, PersonajeHistorico p, AppPalette palette) {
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
        builder: (ctx, scroll) => ListView(
          controller: scroll,
          padding: const EdgeInsets.all(24),
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: p.color.withValues(alpha: 0.2)),
              child: Text(p.periodo,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: p.color,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1)),
            ),
            const SizedBox(height: 16),
            Text(p.nombre,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: palette.text,
                    fontSize: 26,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(p.areaContribucion,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: p.color,
                    fontSize: 14,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 20),
            Text(p.descripcionCompleta,
                style: TextStyle(
                    color: palette.text.withValues(alpha: 0.85),
                    fontSize: 14,
                    height: 1.6)),
            if (p.logros.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text('Logros principales',
                  style: TextStyle(
                      color: p.color,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1)),
              const SizedBox(height: 8),
              ...p.logros.map((l) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.circle, size: 6, color: p.color),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(l,
                                  style: TextStyle(
                                      color: palette.text, height: 1.4))),
                        ]),
                  )),
            ],
            if (p.fraseIconica.isNotEmpty) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: p.color.withValues(alpha: 0.1),
                  border: Border(
                      left: BorderSide(color: p.color, width: 3)),
                ),
                child: Text(p.fraseIconica,
                    style: TextStyle(
                        color: palette.text,
                        fontStyle: FontStyle.italic,
                        height: 1.5)),
              ),
            ],
            if (p.articuloRelacionado.isNotEmpty) ...[
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.push('/article/${p.articuloRelacionado}');
                  },
                  icon: const Icon(Icons.menu_book),
                  label: Text(AppCopy.verEnArticulo),
                  style: FilledButton.styleFrom(backgroundColor: p.color),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PersonaCard extends StatelessWidget {
  final PersonajeHistorico persona;
  final AppPalette palette;
  final VoidCallback onTap;
  const _PersonaCard(
      {required this.persona,
      required this.palette,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                persona.color.withValues(alpha: 0.35),
                palette.surface,
              ],
            ),
            border: Border.all(
                color: persona.color.withValues(alpha: 0.4)),
          ),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: persona.color.withValues(alpha: 0.25)),
                  child: Text(persona.periodo,
                      style: TextStyle(
                          color: persona.color,
                          fontSize: 10,
                          fontWeight: FontWeight.bold)),
                ),
                const Spacer(),
                Text(persona.nombre,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: palette.text,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(persona.areaContribucion,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: persona.color,
                        fontSize: 11,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Text(persona.descripcionCorta,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.7),
                        fontSize: 11,
                        height: 1.3)),
              ]),
        ),
      ),
    );
  }
}
