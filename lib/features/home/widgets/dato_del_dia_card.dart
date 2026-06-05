import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/content_service.dart';

class DatoDelDiaCard extends StatelessWidget {
  const DatoDelDiaCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final service = context.read<ContentService>();
    final dato = service.getDatoDelDia();
    if (dato == null) return const SizedBox.shrink();
    final catColor = palette.categoryColor(dato.categoria);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: palette.surface,
        border: Border.all(color: catColor.withValues(alpha: 0.25)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [catColor.withValues(alpha: 0.08), palette.surface],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: catColor.withValues(alpha: 0.15),
              ),
              child: Text(
                dato.categoria.replaceAll('_', ' ').toUpperCase(),
                style: TextStyle(
                    color: catColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1),
              ),
            ),
            const Spacer(),
            Text('Dato del día',
                style: TextStyle(
                    color: palette.text.withValues(alpha: 0.4),
                    fontSize: 11)),
          ]),
          const SizedBox(height: 14),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(dato.emoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(dato.texto,
                  style: TextStyle(
                      color: palette.text, fontSize: 15, height: 1.4)),
            ),
          ]),
          if (dato.articuloRelacionado != null &&
              dato.articuloRelacionado!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () =>
                    context.push('/article/${dato.articuloRelacionado}'),
                icon: Icon(Icons.arrow_forward, size: 16, color: catColor),
                label: Text('Ver artículo',
                    style: TextStyle(color: catColor)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
