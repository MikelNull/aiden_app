import 'package:flutter/material.dart';

enum AppThemeId { dataverse, matrix, synthwave, light }

class AppPalette {
  final Color background;
  final Color surface;
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color text;
  final Color success;
  final Color error;
  final Color navBar;
  final Color codeBlock;
  final LinearGradient primaryGradient;
  final AppThemeId id;

  const AppPalette({
    required this.background,
    required this.surface,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.text,
    required this.success,
    required this.error,
    required this.navBar,
    required this.codeBlock,
    required this.primaryGradient,
    required this.id,
  });

  static const dataverse = AppPalette(
    id: AppThemeId.dataverse,
    background: Color(0xFF0A0A1A),
    surface: Color(0xFF12122A),
    primary: Color(0xFF7B2FFF),
    secondary: Color(0xFF00E5FF),
    accent: Color(0xFFFF6B35),
    text: Color(0xFFF0F0FF),
    success: Color(0xFF39FF14),
    error: Color(0xFFFF3B3B),
    navBar: Color(0xFF0D0D22),
    codeBlock: Color(0xFF060612),
    primaryGradient:
        LinearGradient(colors: [Color(0xFF7B2FFF), Color(0xFF00E5FF)]),
  );

  static const matrix = AppPalette(
    id: AppThemeId.matrix,
    background: Color(0xFF000000),
    surface: Color(0xFF0D0D0D),
    primary: Color(0xFF00FF41),
    secondary: Color(0xFF003B00),
    accent: Color(0xFF00FF41),
    text: Color(0xFF00FF41),
    success: Color(0xFF00FF41),
    error: Color(0xFFFF3B3B),
    navBar: Color(0xFF050505),
    codeBlock: Color(0xFF001A00),
    primaryGradient:
        LinearGradient(colors: [Color(0xFF00FF41), Color(0xFF003B00)]),
  );

  static const synthwave = AppPalette(
    id: AppThemeId.synthwave,
    background: Color(0xFF0D0221),
    surface: Color(0xFF1A0533),
    primary: Color(0xFFFF00FF),
    secondary: Color(0xFF7700FF),
    accent: Color(0xFFFF71CE),
    text: Color(0xFFFF71CE),
    success: Color(0xFF39FF14),
    error: Color(0xFFFF3B3B),
    navBar: Color(0xFF12022A),
    codeBlock: Color(0xFF080018),
    primaryGradient:
        LinearGradient(colors: [Color(0xFFFF00FF), Color(0xFF7700FF)]),
  );

  static const light = AppPalette(
    id: AppThemeId.light,
    background: Color(0xFFF6F7FB),
    surface: Color(0xFFFFFFFF),
    primary: Color(0xFF5B2BD0),
    secondary: Color(0xFF0086A8),
    accent: Color(0xFFE25A1F),
    text: Color(0xFF14152B),
    success: Color(0xFF00A859),
    error: Color(0xFFD61F1F),
    navBar: Color(0xFFFFFFFF),
    codeBlock: Color(0xFFEAEAF4),
    primaryGradient:
        LinearGradient(colors: [Color(0xFF5B2BD0), Color(0xFF0086A8)]),
  );

  static AppPalette of(AppThemeId id) => switch (id) {
        AppThemeId.dataverse => dataverse,
        AppThemeId.matrix => matrix,
        AppThemeId.synthwave => synthwave,
        AppThemeId.light => light,
      };

  bool get isLight => id == AppThemeId.light;

  Color petColor(String tipo) => switch (tipo) {
        'lumis' => const Color(0xFF7B2FFF),
        'pixo' => const Color(0xFF00E5FF),
        'numo' => const Color(0xFFFF6B35),
        _ => primary,
      };

  Color categoryColor(String c) => switch (c) {
        'ciencia_datos' => primary,
        'ciberseguridad' => secondary,
        'agentes_ia' => accent,
        _ => primary,
      };
}
