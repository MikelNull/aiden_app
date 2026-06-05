import 'progress_service.dart';
import '../features/pet/models/pet_model.dart';
import '../core/data/articles_data.dart';

class AchievementUnlock {
  final String id;
  final String label;
  final String description;
  const AchievementUnlock(this.id, this.label, this.description);
}

class AchievementsService {
  final _progress = ProgressService();

  static const _all = <AchievementUnlock>[
    AchievementUnlock('first_article', 'Primer artículo',
        'Lee tu primer artículo completo'),
    AchievementUnlock('streak_7', 'Racha 7 días',
        'Mantén una racha de 7 días seguidos'),
    AchievementUnlock('streak_30', 'Racha 30 días',
        'Mantén una racha de 30 días seguidos'),
    AchievementUnlock('level_5', 'Nivel 5', 'Lleva a tu DataPet al nivel 5'),
    AchievementUnlock('level_10', 'Nivel 10', 'Lleva a tu DataPet al nivel 10'),
    AchievementUnlock('evolution_2', 'Evolución II',
        'Activa la primera evolución de tu DataPet'),
    AchievementUnlock('evolution_3', 'Evolución III',
        'Alcanza la forma final de tu DataPet'),
    AchievementUnlock('pioneer', 'Pionero',
        'Explora todos los Pioneros de la IA'),
    AchievementUnlock('data_master', 'Data Master',
        'Completa 5 artículos de Ciencia de Datos'),
    AchievementUnlock('cyber_guardian', 'Guardián cibernético',
        'Completa 5 artículos de Ciberseguridad'),
    AchievementUnlock('ai_explorer', 'Explorador IA',
        'Completa 5 artículos de Agentes IA'),
  ];

  static List<AchievementUnlock> get catalog => _all;
  static AchievementUnlock? find(String id) =>
      _all.where((a) => a.id == id).firstOrNull;

  /// Comprueba el estado actual y desbloquea las insignias que correspondan.
  /// Devuelve la lista de insignias recién desbloqueadas (vacía si ninguna).
  Future<List<AchievementUnlock>> checkAll({
    required PetModel? pet,
    required int streak,
  }) async {
    final unlocked = await _progress.getBadges();
    final read = await _progress.getReadArticles();
    final newly = <AchievementUnlock>[];

    Future<void> grant(String id) async {
      if (unlocked.contains(id)) return;
      await _progress.unlockBadge(id);
      unlocked.add(id);
      final ach = find(id);
      if (ach != null) newly.add(ach);
    }

    if (read.isNotEmpty) await grant('first_article');
    if (streak >= 7) await grant('streak_7');
    if (streak >= 30) await grant('streak_30');
    if (pet != null) {
      if (pet.nivel >= 5) await grant('level_5');
      if (pet.nivel >= 10) await grant('level_10');
      if (pet.etapaEvolucion >= 2) await grant('evolution_2');
      if (pet.etapaEvolucion >= 3) await grant('evolution_3');
    }

    final byCat = <String, int>{};
    for (final id in read) {
      final art = allArticles.where((a) => a.id == id).firstOrNull;
      if (art != null) {
        byCat[art.categoria] = (byCat[art.categoria] ?? 0) + 1;
      }
    }
    if ((byCat['ciencia_datos'] ?? 0) >= 5) await grant('data_master');
    if ((byCat['ciberseguridad'] ?? 0) >= 5) await grant('cyber_guardian');
    if ((byCat['agentes_ia'] ?? 0) >= 5) await grant('ai_explorer');

    return newly;
  }
}
