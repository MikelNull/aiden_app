import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Servicio de internacionalización ligero.
///
/// AIDEN nace en español, pero esta capa permite ya activar inglés básico
/// (UI principal) y mantener todo el contenido educativo en español por defecto.
/// Si en el futuro se traduce el contenido, sólo hay que extender `_en`/`_es`.
enum AppLang { es, en }

class AppLocale extends ChangeNotifier {
  AppLang _lang = AppLang.es;
  AppLang get lang => _lang;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    final s = p.getString('app_lang');
    if (s == 'en') _lang = AppLang.en;
    notifyListeners();
  }

  Future<void> setLang(AppLang l) async {
    _lang = l;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString('app_lang', l == AppLang.en ? 'en' : 'es');
  }

  String t(String key) {
    final map = _lang == AppLang.en ? _en : _es;
    return map[key] ?? _es[key] ?? key;
  }
}

const Map<String, String> _es = {
  'home': 'Inicio',
  'library': 'Biblioteca',
  'lab': 'Laboratorio',
  'chat': 'Chat',
  'profile': 'Perfil',
  'settings': 'Ajustes',
  'glossary': 'Glosario',
  'campaign': 'Campaña DataVerse',
  'level': 'Nivel',
  'xp': 'XP',
  'streak': 'Racha',
  'badges': 'Insignias',
  'language': 'Idioma',
  'spanish': 'Español',
  'english': 'Inglés',
  'theme': 'Tema',
  'reduce_motion': 'Reducir movimiento',
  'sound': 'Sonido',
  'haptic': 'Vibración',
  'notifications': 'Notificaciones',
  'logout': 'Cerrar sesión',
  'search_placeholder': 'Buscar artículos, tags, conceptos…',
  'no_results': 'Sin resultados',
  'phishing_sim': 'Simulador de phishing',
  'password_sim': 'Fortaleza de contraseña',
  'spaced_review': 'Repaso espaciado',
  'defend_network': 'Defend the Network',
  'customize_pet': 'Personalizar DataPet',
  'rename_pet': 'Cambiar nombre',
  'share_pet': 'Compartir DataPet',
  'mark_done': 'Marcar como hecho',
  'continue': 'Continuar',
  'next': 'Siguiente',
  'skip': 'Saltar',
  'cancel': 'Cancelar',
  'save': 'Guardar',
};

const Map<String, String> _en = {
  'home': 'Home',
  'library': 'Library',
  'lab': 'Lab',
  'chat': 'Chat',
  'profile': 'Profile',
  'settings': 'Settings',
  'glossary': 'Glossary',
  'campaign': 'DataVerse Campaign',
  'level': 'Level',
  'xp': 'XP',
  'streak': 'Streak',
  'badges': 'Badges',
  'language': 'Language',
  'spanish': 'Spanish',
  'english': 'English',
  'theme': 'Theme',
  'reduce_motion': 'Reduce motion',
  'sound': 'Sound',
  'haptic': 'Haptic feedback',
  'notifications': 'Notifications',
  'logout': 'Log out',
  'search_placeholder': 'Search articles, tags, concepts…',
  'no_results': 'No results',
  'phishing_sim': 'Phishing simulator',
  'password_sim': 'Password strength',
  'spaced_review': 'Spaced review',
  'defend_network': 'Defend the Network',
  'customize_pet': 'Customize DataPet',
  'rename_pet': 'Rename',
  'share_pet': 'Share DataPet',
  'mark_done': 'Mark as done',
  'continue': 'Continue',
  'next': 'Next',
  'skip': 'Skip',
  'cancel': 'Cancel',
  'save': 'Save',
};
