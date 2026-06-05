import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const _readKey = 'read_articles';
  static const _progressKey = 'article_progress';
  static const _activityKey = 'activity_log';
  static const _badgesKey = 'badges';
  static const _glossaryKey = 'glossary_unlocked';
  static const _experimentsKey = 'experiments_done';
  static const _challengesKey = 'challenges_done';
  static const _lastOpenKey = 'last_open';
  static const _streakKey = 'streak_days';
  static const _shieldsKey = 'streak_shields';
  static const _easterEggsKey = 'easter_eggs';
  static const _favoritesKey = 'favorites';

  Future<SharedPreferences> get _p async =>
      SharedPreferences.getInstance();

  Future<Set<String>> getReadArticles() async =>
      ((await _p).getStringList(_readKey) ?? []).toSet();

  Future<void> markArticleRead(String id) async {
    final p = await _p;
    final set = (p.getStringList(_readKey) ?? []).toSet()..add(id);
    await p.setStringList(_readKey, set.toList());
    await logActivity('Leyó artículo: $id');
  }

  Future<double> getArticleProgress(String id) async =>
      (await _p).getDouble('$_progressKey$id') ?? 0;

  Future<void> setArticleProgress(String id, double v) async =>
      (await _p).setDouble('$_progressKey$id', v);

  Future<void> addDailyXp(int amount) async {
    final p = await _p;
    final key =
        'xp_${DateTime.now().toIso8601String().substring(0, 10)}';
    await p.setInt(key, (p.getInt(key) ?? 0) + amount);
    await _updateLocalStreak();
  }

  Future<List<int>> getXpLast7Days() async {
    final p = await _p;
    return List.generate(7, (i) {
      final d = DateTime.now().subtract(Duration(days: 6 - i));
      final key = 'xp_${d.toIso8601String().substring(0, 10)}';
      return p.getInt(key) ?? 0;
    });
  }

  Future<List<bool>> getWeekActivity() async {
    final p = await _p;
    return List.generate(7, (i) {
      final d = DateTime.now().subtract(Duration(days: 6 - i));
      final key = 'active_${d.toIso8601String().substring(0, 10)}';
      return p.getBool(key) ?? false;
    });
  }

  Future<void> _updateLocalStreak() async {
    final p = await _p;
    final today =
        DateTime.now().toIso8601String().substring(0, 10);
    await p.setBool('active_$today', true);
    final last = p.getString(_lastOpenKey);
    var streak = p.getInt(_streakKey) ?? 0;
    if (last != null) {
      final diff = DateTime.parse(today)
          .difference(DateTime.parse(last))
          .inDays;
      if (diff == 1) {
        streak++;
      } else if (diff > 1) {
        streak = 1;
      }
    } else {
      streak = 1;
    }
    await p.setString(_lastOpenKey, today);
    await p.setInt(_streakKey, streak);
  }

  Future<int> getStreak() async => (await _p).getInt(_streakKey) ?? 0;

  Future<void> logActivity(String text) async {
    final p = await _p;
    final list = p.getStringList(_activityKey) ?? [];
    list.insert(0, '${DateTime.now().toIso8601String()}|$text');
    if (list.length > 20) list.removeRange(20, list.length);
    await p.setStringList(_activityKey, list);
  }

  Future<List<MapEntry<String, String>>> getActivityLog() async {
    final list = (await _p).getStringList(_activityKey) ?? [];
    return list.take(10).map((e) {
      final parts = e.split('|');
      return MapEntry(parts[0], parts.sublist(1).join('|'));
    }).toList();
  }

  Future<Set<String>> getUnlockedGlossary() async =>
      ((await _p).getStringList(_glossaryKey) ?? []).toSet();

  Future<void> unlockGlossary(String id) async {
    final p = await _p;
    final set = (p.getStringList(_glossaryKey) ?? []).toSet()..add(id);
    await p.setStringList(_glossaryKey, set.toList());
  }

  Future<void> markExperimentDone(String name) async {
    final p = await _p;
    final set =
        (p.getStringList(_experimentsKey) ?? []).toSet()..add(name);
    await p.setStringList(_experimentsKey, set.toList());
    await logActivity('Completó: $name');
  }

  Future<Set<String>> getExperimentsDone() async =>
      ((await _p).getStringList(_experimentsKey) ?? []).toSet();

  Future<void> markChallengeDone(String id) async {
    final p = await _p;
    final set =
        (p.getStringList(_challengesKey) ?? []).toSet()..add(id);
    await p.setStringList(_challengesKey, set.toList());
    await logActivity('Completó reto: $id');
  }

  Future<Set<String>> getChallengesDone() async =>
      ((await _p).getStringList(_challengesKey) ?? []).toSet();

  Future<Set<String>> getBadges() async =>
      ((await _p).getStringList(_badgesKey) ?? []).toSet();

  Future<void> unlockBadge(String id) async {
    final p = await _p;
    final set = (p.getStringList(_badgesKey) ?? []).toSet()..add(id);
    await p.setStringList(_badgesKey, set.toList());
  }

  Future<int> getShields() async =>
      (await _p).getInt(_shieldsKey) ?? 0;
  Future<void> setShields(int n) async =>
      (await _p).setInt(_shieldsKey, n.clamp(0, 3));

  Future<Set<String>> getEasterEggs() async =>
      ((await _p).getStringList(_easterEggsKey) ?? []).toSet();

  Future<void> unlockEasterEgg(String id) async {
    final p = await _p;
    final set =
        (p.getStringList(_easterEggsKey) ?? []).toSet()..add(id);
    await p.setStringList(_easterEggsKey, set.toList());
    await unlockBadge('egg_$id');
  }

  Future<Set<String>> getCompletedMissions() async =>
      ((await _p).getStringList('missions_done') ?? []).toSet();

  Future<void> markMissionDone(String id) async {
    final p = await _p;
    final set = (p.getStringList('missions_done') ?? []).toSet()..add(id);
    await p.setStringList('missions_done', set.toList());
    await logActivity('Misión: $id');
  }

  Future<Set<String>> getCompletedPaths() async =>
      ((await _p).getStringList('paths_done') ?? []).toSet();

  Future<void> markPathDone(String id) async {
    final p = await _p;
    final set = (p.getStringList('paths_done') ?? []).toSet()..add(id);
    await p.setStringList('paths_done', set.toList());
  }

  Future<String> getLearningMode() async =>
      (await _p).getString('learning_mode') ?? 'explorador';

  Future<void> setLearningMode(String mode) async =>
      (await _p).setString('learning_mode', mode);

  Future<bool> wasShown(String key) async =>
      (await _p).getBool('shown_$key') ?? false;

  Future<void> markShown(String key) async =>
      (await _p).setBool('shown_$key', true);

  Future<int> getDefendNetworkHighScore() async =>
      (await _p).getInt('defend_hs') ?? 0;

  Future<void> setDefendNetworkHighScore(int score) async {
    final p = await _p;
    final cur = p.getInt('defend_hs') ?? 0;
    if (score > cur) await p.setInt('defend_hs', score);
  }

  Future<Set<String>> getFavorites() async =>
      ((await _p).getStringList(_favoritesKey) ?? []).toSet();

  Future<bool> isFavorite(String articleId) async {
    final set = await getFavorites();
    return set.contains(articleId);
  }

  Future<bool> toggleFavorite(String articleId) async {
    final p = await _p;
    final set = (p.getStringList(_favoritesKey) ?? []).toSet();
    final added = set.add(articleId);
    if (!added) set.remove(articleId);
    await p.setStringList(_favoritesKey, set.toList());
    return added;
  }

  Future<String> exportProgress() async {
    final read = await getReadArticles();
    final streak = await getStreak();
    final badges = await getBadges();
    return 'AIDEN — Exportación de progreso\n'
        'Artículos leídos: ${read.length}\n'
        'Racha: $streak días\n'
        'Insignias: ${badges.length}\n'
        'Fecha: ${DateTime.now()}';
  }
}
