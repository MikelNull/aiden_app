import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/remote_banner_service.dart';

class RemoteBannerWidget extends StatefulWidget {
  const RemoteBannerWidget({super.key});
  @override
  State<RemoteBannerWidget> createState() => _RemoteBannerWidgetState();
}

class _RemoteBannerWidgetState extends State<RemoteBannerWidget> {
  RemoteBanner? _banner;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final b = await context.read<RemoteBannerService>().getActive();
    if (mounted) {
      setState(() {
        _banner = b;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading || _banner == null) return const SizedBox.shrink();
    final palette = context.watch<ThemeProvider>().palette;
    final b = _banner!;
    final color = b.colorHex != null
        ? Color(int.parse('FF${b.colorHex}', radix: 16))
        : palette.secondary;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
      child: GestureDetector(
        onTap: b.articuloId == null
            ? null
            : () => context.push('/article/${b.articuloId}'),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: LinearGradient(colors: [
              color.withValues(alpha: 0.3),
              palette.surface,
            ]),
            border: Border.all(color: color.withValues(alpha: 0.4)),
          ),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: 0.2)),
              child: Icon(Icons.campaign, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b.titulo,
                        style: TextStyle(
                            color: palette.text,
                            fontSize: 14,
                            fontWeight: FontWeight.bold)),
                    Text(b.descripcion,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: palette.text.withValues(alpha: 0.7),
                            fontSize: 12)),
                  ]),
            ),
            if (b.articuloId != null)
              Icon(Icons.arrow_forward_ios,
                  size: 14, color: palette.text.withValues(alpha: 0.5)),
          ]),
        ),
      ),
    );
  }
}
