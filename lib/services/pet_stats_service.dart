import '../features/pet/controllers/pet_controller.dart';
import '../features/pet/models/pet_model.dart';
import 'firebase_service.dart';

/// Servicio que mantiene "vivos" los stats del pet (conocimiento, precisi\u00f3n, datos)
/// reflejando el comportamiento real del usuario.
class PetStatsService {
  final FirebaseService _fb;
  PetStatsService(this._fb);

  Future<void> _bump(PetController ctrl,
      {int conocimiento = 0, int precision = 0, int datos = 0}) async {
    final pet = ctrl.pet;
    if (pet == null) return;
    final stats = Map<String, int>.from(pet.stats);
    int clamp01_100(int v) => v.clamp(0, 100);
    stats['conocimiento'] =
        clamp01_100((stats['conocimiento'] ?? 50) + conocimiento);
    stats['precision'] =
        clamp01_100((stats['precision'] ?? 50) + precision);
    stats['datos'] = clamp01_100((stats['datos'] ?? 50) + datos);
    final updated = PetModel(
      id: pet.id,
      userId: pet.userId,
      tipo: pet.tipo,
      nombre: pet.nombre,
      nivel: pet.nivel,
      xp: pet.xp,
      xpParaSiguienteNivel: pet.xpParaSiguienteNivel,
      etapaEvolucion: pet.etapaEvolucion,
      stats: stats,
      historialEntrenamiento: pet.historialEntrenamiento,
      ultimaActividad: DateTime.now(),
    );
    ctrl.setPet(updated);
    try {
      await _fb.updatePet(updated);
    } catch (_) {}
  }

  Future<void> onArticleRead(PetController ctrl) =>
      _bump(ctrl, conocimiento: 2, datos: 1);

  Future<void> onQuizCorrect(PetController ctrl) =>
      _bump(ctrl, conocimiento: 1, precision: 2);

  Future<void> onQuizWrong(PetController ctrl) =>
      _bump(ctrl, precision: -1);

  Future<void> onLabExperiment(PetController ctrl) =>
      _bump(ctrl, datos: 3);

  Future<void> onChatMessage(PetController ctrl) =>
      _bump(ctrl, conocimiento: 1);
}
