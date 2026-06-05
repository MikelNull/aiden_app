import 'package:shared_preferences/shared_preferences.dart';

class PetAccessory {
  final String id;
  final String name;
  final String description;
  final int unlockLevel;
  const PetAccessory(this.id, this.name, this.description, this.unlockLevel);
}

/// Servicio que gestiona el accesorio activo del DataPet y devuelve qué
/// accesorios están disponibles según el nivel.
class PetCustomizationService {
  static const _key = 'pet_accessory';

  static const List<PetAccessory> catalog = [
    PetAccessory('none', 'Sin accesorio', 'Tu DataPet en su forma natural.', 1),
    PetAccessory('glasses', 'Gafas de hacker',
        'Para los que viven a base de pantallas.', 3),
    PetAccessory(
        'hat', 'Sombrero mago', 'Predice las salidas de tu modelo.', 6),
    PetAccessory('halo', 'Halo dorado',
        'Para DataPets con racha de meditación de datos.', 10),
    PetAccessory('helmet', 'Casco de exploración',
        'Listo para entrar al DataVerse profundo.', 15),
  ];

  Future<String> getActive() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_key) ?? 'none';
  }

  Future<void> setActive(String id) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_key, id);
  }

  static List<PetAccessory> availableFor(int petLevel) =>
      catalog.where((a) => a.unlockLevel <= petLevel).toList();

  /// Heurística simple para modo nocturno automático: entre 23:00 y 06:00.
  static bool shouldSleepNow() {
    final h = DateTime.now().hour;
    return h >= 23 || h < 6;
  }
}
