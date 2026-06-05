import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/i18n/app_locale.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../auth/controllers/auth_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final locale = context.watch<AppLocale>();
    final palette = theme.palette;
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(AppCopy.configTitulo),
          leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _section(AppCopy.configPersonalizacion, palette),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: palette.surface),
            child: Column(children: [
              ListTile(
                title: Text(AppCopy.configTema,
                    style: TextStyle(color: palette.text)),
                subtitle: Text(_themeLabel(theme.themeId),
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.5))),
                trailing: PopupMenuButton<AppThemeId>(
                  initialValue: theme.themeId,
                  onSelected: theme.setTheme,
                  itemBuilder: (ctx) => [
                    PopupMenuItem(
                        value: AppThemeId.dataverse,
                        child: Text(AppCopy.configTemaDataverse)),
                    PopupMenuItem(
                        value: AppThemeId.matrix,
                        child: Text(AppCopy.configTemaMatrix)),
                    PopupMenuItem(
                        value: AppThemeId.synthwave,
                        child: Text(AppCopy.configTemaSynthwave)),
                    const PopupMenuItem(
                        value: AppThemeId.light,
                        child: Text('DataVerse Light (claro)')),
                  ],
                  child: const Icon(Icons.palette_outlined),
                ),
              ),
              ListTile(
                title: Text(locale.t('language'),
                    style: TextStyle(color: palette.text)),
                subtitle: Text(
                    locale.lang == AppLang.en
                        ? locale.t('english')
                        : locale.t('spanish'),
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.5))),
                trailing: PopupMenuButton<AppLang>(
                  initialValue: locale.lang,
                  onSelected: locale.setLang,
                  itemBuilder: (ctx) => [
                    PopupMenuItem(
                        value: AppLang.es,
                        child: Text(locale.t('spanish'))),
                    PopupMenuItem(
                        value: AppLang.en,
                        child: Text(locale.t('english'))),
                  ],
                  child: const Icon(Icons.language_outlined),
                ),
              ),
              SwitchListTile(
                value: theme.reduceMotion,
                onChanged: theme.setReduceMotion,
                title: Text(AppCopy.configReducirAnimaciones,
                    style: TextStyle(color: palette.text)),
                subtitle: Text(AppCopy.configReducirAnimacionesDesc,
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.5))),
              ),
              SwitchListTile(
                value: theme.soundOn,
                onChanged: theme.setSoundOn,
                title: Text(AppCopy.configSonidos,
                    style: TextStyle(color: palette.text)),
                subtitle: Text(AppCopy.configSonidosDesc,
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.5))),
              ),
              SwitchListTile(
                value: theme.hapticOn,
                onChanged: theme.setHapticOn,
                title: Text(AppCopy.configHaptico,
                    style: TextStyle(color: palette.text)),
                subtitle: Text(AppCopy.configHapticoDesc,
                    style: TextStyle(
                        color: palette.text.withValues(alpha: 0.5))),
              ),
            ]),
          ),
          const SizedBox(height: 20),
          _section(AppCopy.configCuenta, palette),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: palette.surface),
            child: ListTile(
              leading: Icon(Icons.logout, color: palette.error),
              title: Text(AppCopy.botonCerrarSesion,
                  style: TextStyle(color: palette.error)),
              onTap: () => _logout(context),
            ),
          ),
          const SizedBox(height: 20),
          _section(AppCopy.configSobre, palette),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: palette.surface),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppCopy.configDescripcion,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.8),
                          height: 1.5)),
                  const SizedBox(height: 12),
                  Text(AppCopy.configDesarrollador,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.6),
                          fontSize: 12)),
                  Text(AppCopy.configEscuela,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.6),
                          fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(AppCopy.configVersion,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.4),
                          fontSize: 11)),
                ]),
          ),
        ],
      ),
    );
  }

  String _themeLabel(AppThemeId id) => switch (id) {
        AppThemeId.dataverse => AppCopy.configTemaDataverse,
        AppThemeId.matrix => AppCopy.configTemaMatrix,
        AppThemeId.synthwave => AppCopy.configTemaSynthwave,
        AppThemeId.light => 'DataVerse Light (claro)',
      };

  Widget _section(String title, AppPalette p) => Text(title,
      style: TextStyle(
          color: p.primary,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1));

  Future<void> _logout(BuildContext context) async {
    final palette = context.read<ThemeProvider>().palette;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: palette.surface,
        title: Text(AppCopy.botonCerrarSesion,
            style: TextStyle(color: palette.text)),
        content: Text(AppCopy.cerrarSesion,
            style: TextStyle(color: palette.text.withValues(alpha: 0.7))),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: FilledButton.styleFrom(backgroundColor: palette.error),
              child: const Text('Salir')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await context.read<AuthController>().signOut();
      if (context.mounted) context.go('/onboarding');
    }
  }
}
