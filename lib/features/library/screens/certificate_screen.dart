import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/data/learning_paths_data.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/theme_provider.dart';
import '../../auth/controllers/auth_controller.dart';

class CertificateScreen extends StatefulWidget {
  final String pathId;
  const CertificateScreen({super.key, required this.pathId});

  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen> {
  final _shotKey = GlobalKey();
  bool _sharing = false;

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      final boundary = _shotKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3);
      final byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final bytes = byteData.buffer.asUint8List();
      final dir = await getTemporaryDirectory();
      final file = File(
          '${dir.path}/aiden_cert_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes);
      await Share.shareXFiles([XFile(file.path)],
          text: 'Acabo de completar un path en AIDEN');
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No se pudo compartir')));
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final auth = context.watch<AuthController>();
    final path = learningPaths
        .where((p) => p.id == widget.pathId)
        .firstOrNull;
    if (path == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Path no encontrado')),
      );
    }
    final color = Color(int.parse('FF${path.colorHex}', radix: 16));
    final fecha =
        '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Tu certificado'),
        leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios)),
      ),
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: RepaintBoundary(
                  key: _shotKey,
                  child: AspectRatio(
                    aspectRatio: 0.7,
                    child: _certificateBody(
                        path, color, palette, auth.nombre ?? 'Estudiante',
                        fecha),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _sharing ? null : _share,
                icon: const Icon(Icons.share),
                label: Text(_sharing ? 'Generando...' : 'Compartir certificado'),
                style: FilledButton.styleFrom(
                    backgroundColor: palette.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _certificateBody(LearningPath path, Color color, palette,
      String nombre, String fecha) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette.background,
            color.withValues(alpha: 0.3),
            palette.background,
          ],
        ),
        border: Border.all(color: color, width: 2),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(children: [
              Text('CERTIFICADO',
                  style: TextStyle(
                      color: color,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 6)),
              Text('AIDEN',
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4)),
              const SizedBox(height: 4),
              Text('Awake. Adapt. Advance.',
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.5),
                      fontSize: 10,
                      letterSpacing: 3)),
            ]),
            Column(children: [
              Text('Otorgado a',
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.6),
                      fontSize: 12)),
              const SizedBox(height: 6),
              Text(nombre,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 24,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 18),
              Text('por completar el path',
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.6),
                      fontSize: 12)),
              const SizedBox(height: 6),
              Text(path.certificadoTitulo.isEmpty
                      ? path.titulo
                      : path.certificadoTitulo,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic)),
            ]),
            Column(children: [
              Container(width: 100, height: 1, color: color),
              const SizedBox(height: 4),
              Text('Firma DataVerse',
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.5),
                      fontSize: 10)),
              const SizedBox(height: 10),
              Text(fecha,
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.7),
                      fontSize: 12)),
            ]),
          ]),
    );
  }
}
