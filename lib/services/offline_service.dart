import 'package:shared_preferences/shared_preferences.dart';

/// Servicio que marca qué artículos están "descargados" para uso offline.
/// Como el contenido vive empaquetado en el binario (assets dart), aquí lo único
/// que persistimos es la marca de descarga; así el usuario sabe qué tiene
/// disponible sin red en su biblioteca.
class OfflineService {
  static const _key = 'offline_articles';

  Future<Set<String>> getDownloaded() async {
    final p = await SharedPreferences.getInstance();
    return (p.getStringList(_key) ?? []).toSet();
  }

  Future<bool> isDownloaded(String id) async {
    final set = await getDownloaded();
    return set.contains(id);
  }

  Future<void> markDownloaded(String id) async {
    final p = await SharedPreferences.getInstance();
    final set = (p.getStringList(_key) ?? []).toSet()..add(id);
    await p.setStringList(_key, set.toList());
  }

  Future<void> remove(String id) async {
    final p = await SharedPreferences.getInstance();
    final set = (p.getStringList(_key) ?? []).toSet()..remove(id);
    await p.setStringList(_key, set.toList());
  }

  Future<void> clear() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_key);
  }
}
