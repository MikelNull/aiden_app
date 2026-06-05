import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/theme_provider.dart';

class ArticleCard extends StatelessWidget {
  final ArticleModel article;
  final VoidCallback onTap;
  const ArticleCard({super.key, required this.article, required this.onTap});

  IconData get _icon => switch (article.categoria) {
        'ciencia_datos' => Icons.analytics_outlined,
        'ciberseguridad' => Icons.security_outlined,
        'agentes_ia' => Icons.smart_toy_outlined,
        _ => Icons.article_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final catColor = palette.categoryColor(article.categoria);
    return Hero(
      tag: 'article_${article.id}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: palette.surface,
              border: Border.all(color: catColor.withValues(alpha: 0.2)),
              boxShadow: [
                BoxShadow(
                    color: catColor.withValues(alpha: 0.06), blurRadius: 12),
              ],
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18)),
                      gradient: LinearGradient(
                        colors: [
                          catColor.withValues(alpha: 0.3),
                          catColor.withValues(alpha: 0.05),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(children: [
                        Icon(_icon, color: catColor, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(article.titulo,
                              style: TextStyle(
                                  color: palette.text,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis),
                        ),
                      ]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (article.resumen.isNotEmpty)
                            Text(article.resumen,
                                style: TextStyle(
                                    color:
                                        palette.text.withValues(alpha: 0.6),
                                    fontSize: 13),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 10),
                          Row(children: [
                            Icon(Icons.access_time,
                                size: 14,
                                color: palette.text
                                    .withValues(alpha: 0.4)),
                            const SizedBox(width: 4),
                            Text(
                                '${article.tiempoLecturaMin} ${AppCopy.tiempoLectura}',
                                style: TextStyle(
                                    color: palette.text
                                        .withValues(alpha: 0.4),
                                    fontSize: 12)),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: palette.primary
                                    .withValues(alpha: 0.15),
                              ),
                              child: Text('+${article.xpReward} XP',
                                  style: TextStyle(
                                      color: palette.primary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ]),
                        ]),
                  ),
                ]),
          ),
        ),
      ),
    );
  }
}
