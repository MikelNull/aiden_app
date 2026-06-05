import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../services/progress_service.dart';

class WeeklySummaryWidget extends StatefulWidget {
  const WeeklySummaryWidget({super.key});

  @override
  State<WeeklySummaryWidget> createState() => _WeeklySummaryWidgetState();
}

class _WeeklySummaryWidgetState extends State<WeeklySummaryWidget> {
  final _progress = ProgressService();
  bool _expanded = false;
  List<int> _xpDays = [];
  int _readThisWeek = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final xp = await _progress.getXpLast7Days();
    final read = await _progress.getReadArticles();
    if (!mounted) return;
    setState(() {
      _xpDays = xp;
      _readThisWeek = read.length;
    });
  }

  int get _totalXpWeek => _xpDays.fold(0, (a, b) => a + b);
  int get _xpPreviousWeek {
    if (_xpDays.length < 2) return 0;
    return _xpDays[_xpDays.length - 2];
  }

  double get _trend {
    final last = _xpDays.isNotEmpty ? _xpDays.last : 0;
    final prev = _xpPreviousWeek;
    if (prev == 0) return 0;
    return ((last - prev) / prev) * 100;
  }

  bool get _hasActivity => _totalXpWeek > 0;

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    if (!_hasActivity) return const SizedBox.shrink();
    final maxXp = _xpDays.fold<int>(0, (a, b) => b > a ? b : a);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: palette.surface,
        border: Border.all(color: palette.primary.withValues(alpha: 0.2)),
      ),
      child: Column(children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Icon(Icons.bar_chart, color: palette.primary, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppCopy.tuProgresoSemana,
                        style: TextStyle(
                            color: palette.text,
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
                    Text('$_totalXpWeek XP en 7 días',
                        style: TextStyle(
                            color: palette.text.withValues(alpha: 0.6),
                            fontSize: 12)),
                  ],
                ),
              ),
              if (_trend != 0) ...[
                Icon(
                    _trend > 0
                        ? Icons.trending_up
                        : Icons.trending_down,
                    color: _trend > 0 ? palette.success : palette.error,
                    size: 16),
                const SizedBox(width: 4),
                Text('${_trend.abs().toStringAsFixed(0)}%',
                    style: TextStyle(
                        color: _trend > 0
                            ? palette.success
                            : palette.error,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
              ],
              Icon(_expanded ? Icons.expand_less : Icons.expand_more,
                  color: palette.text.withValues(alpha: 0.6)),
            ]),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          child: !_expanded
              ? const SizedBox.shrink()
              : Padding(
                  padding:
                      const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(children: [
                    const Divider(height: 1),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 80,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(7, (i) {
                          final v =
                              i < _xpDays.length ? _xpDays[i] : 0;
                          final ratio = maxXp == 0
                              ? 0.0
                              : (v / maxXp).clamp(0.0, 1.0);
                          const labels = [
                            'L',
                            'M',
                            'X',
                            'J',
                            'V',
                            'S',
                            'D'
                          ];
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 3),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text('$v',
                                      style: TextStyle(
                                          color: palette.text
                                              .withValues(alpha: 0.5),
                                          fontSize: 9)),
                                  const SizedBox(height: 2),
                                  Container(
                                    height: 60 * ratio,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                        colors: [
                                          palette.primary,
                                          palette.secondary,
                                        ],
                                      ),
                                      borderRadius:
                                          BorderRadius.circular(4),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(labels[i],
                                      style: TextStyle(
                                          color: palette.text
                                              .withValues(alpha: 0.5),
                                          fontSize: 10)),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _stat(AppCopy.articulosLeidos,
                            '$_readThisWeek', palette),
                        _stat(
                            'XP medio',
                            '${(_totalXpWeek / 7).round()}',
                            palette),
                      ],
                    ),
                  ]),
                ),
        ),
      ]),
    );
  }

  Widget _stat(String label, String value, AppPalette palette) => Column(
        children: [
          Text(value,
              style: TextStyle(
                  color: palette.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          Text(label,
              style: TextStyle(
                  color: palette.text.withValues(alpha: 0.5),
                  fontSize: 11)),
        ],
      );
}
