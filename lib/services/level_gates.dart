/// Define qu\u00e9 features se desbloquean a qu\u00e9 nivel del pet.
/// Permite tanto comprobar acceso como mostrar candados con el nivel requerido.
class LevelGates {
  static const Map<String, int> _gates = {
    'lab': 3,
    'chat': 5,
    'campaign': 5,
    'defend_network': 7,
    'modes': 8,
    'world_0': 25,
  };

  static int requiredLevel(String featureId) => _gates[featureId] ?? 1;

  static bool isUnlocked(String featureId, int petLevel) =>
      petLevel >= requiredLevel(featureId);

  static String lockMessage(String featureId) {
    final lvl = requiredLevel(featureId);
    return 'Desbloquea esta funci\u00f3n al nivel $lvl de tu DataPet.';
  }

  static const Map<String, String> labels = {
    'lab': 'Laboratorio',
    'chat': 'Chat con tu pet',
    'campaign': 'Campa\u00f1a DataVerse',
    'defend_network': 'Defend the Network',
    'modes': 'Modos de aprendizaje',
    'world_0': 'Mundo 0 \u2014 El Origen',
  };
}
