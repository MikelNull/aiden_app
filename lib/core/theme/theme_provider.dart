import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_palette.dart';

class ThemeProvider extends ChangeNotifier {
  AppThemeId _themeId = AppThemeId.dataverse;
  bool _reduceMotion = false;
  double _textScale = 1.0;
  bool _soundOn = true;
  bool _hapticOn = true;

  AppThemeId get themeId => _themeId;
  AppPalette get palette => AppPalette.of(_themeId);
  bool get reduceMotion => _reduceMotion;
  double get textScale => _textScale;
  bool get soundOn => _soundOn;
  bool get hapticOn => _hapticOn;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    final t = p.getString('theme_id');
    if (t != null) {
      _themeId = AppThemeId.values.firstWhere(
          (e) => e.name == t,
          orElse: () => AppThemeId.dataverse);
    }
    _reduceMotion = p.getBool('reduce_motion') ?? false;
    _textScale = p.getDouble('text_scale') ?? 1.0;
    _soundOn = p.getBool('sound_on') ?? true;
    _hapticOn = p.getBool('haptic_on') ?? true;
    notifyListeners();
  }

  Future<void> setTheme(AppThemeId id) async {
    _themeId = id;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString('theme_id', id.name);
  }

  Future<void> setReduceMotion(bool v) async {
    _reduceMotion = v;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setBool('reduce_motion', v);
  }

  Future<void> setTextScale(double v) async {
    _textScale = v;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setDouble('text_scale', v);
  }

  Future<void> setSoundOn(bool v) async {
    _soundOn = v;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setBool('sound_on', v);
  }

  Future<void> setHapticOn(bool v) async {
    _hapticOn = v;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setBool('haptic_on', v);
  }

  ThemeData buildTheme() {
    final pal = palette;
    final isLight = pal.isLight;
    return ThemeData(
      brightness: isLight ? Brightness.light : Brightness.dark,
      scaffoldBackgroundColor: pal.background,
      colorScheme: isLight
          ? ColorScheme.light(
              primary: pal.primary,
              secondary: pal.secondary,
              surface: pal.surface,
              error: pal.error,
            )
          : ColorScheme.dark(
              primary: pal.primary,
              secondary: pal.secondary,
              surface: pal.surface,
              error: pal.error,
            ),
      useMaterial3: true,
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: pal.text),
        bodyLarge: TextStyle(color: pal.text),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: pal.text,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: pal.surface,
        labelStyle: TextStyle(color: pal.text.withValues(alpha: 0.7)),
        hintStyle: TextStyle(color: pal.text.withValues(alpha: 0.5)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: pal.primary.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: pal.primary, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: pal.primary.withValues(alpha: 0.2)),
        ),
      ),
    );
  }
}
