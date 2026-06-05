import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Implementa una variante muy ligera del algoritmo SM-2 (Anki).
/// Cada tarjeta tiene un nivel (box 0..6) y un timestamp de próximo repaso.
/// - Si el usuario acierta: sube de box, próximo repaso más lejano.
/// - Si falla: vuelve a box 0, próximo repaso 10 minutos.
class CardSchedule {
  final int box; // 0..6
  final DateTime due;
  final int repeats;
  final int fails;
  const CardSchedule({
    required this.box,
    required this.due,
    required this.repeats,
    required this.fails,
  });

  Map<String, dynamic> toJson() => {
        'box': box,
        'due': due.toIso8601String(),
        'repeats': repeats,
        'fails': fails,
      };

  factory CardSchedule.fromJson(Map<String, dynamic> j) => CardSchedule(
        box: j['box'] ?? 0,
        due: DateTime.tryParse(j['due'] ?? '') ?? DateTime.now(),
        repeats: j['repeats'] ?? 0,
        fails: j['fails'] ?? 0,
      );

  static CardSchedule initial() => CardSchedule(
      box: 0, due: DateTime.now(), repeats: 0, fails: 0);
}

class SpacedRepetitionService {
  static const _key = 'srs_schedule_v1';

  Future<Map<String, CardSchedule>> _load() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_key);
    if (raw == null || raw.isEmpty) return {};
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return m.map(
          (k, v) => MapEntry(k, CardSchedule.fromJson(v as Map<String, dynamic>)));
    } catch (_) {
      return {};
    }
  }

  Future<void> _save(Map<String, CardSchedule> schedule) async {
    final p = await SharedPreferences.getInstance();
    final m = schedule.map((k, v) => MapEntry(k, v.toJson()));
    await p.setString(_key, jsonEncode(m));
  }

  Future<Map<String, CardSchedule>> getAll() => _load();

  /// Devuelve los IDs de tarjeta que están en o antes de "ahora".
  Future<List<String>> dueIds(Iterable<String> allIds) async {
    final s = await _load();
    final now = DateTime.now();
    final due = <String>[];
    for (final id in allIds) {
      final sched = s[id] ?? CardSchedule.initial();
      if (!sched.due.isAfter(now)) due.add(id);
    }
    return due;
  }

  /// Marca una tarjeta como vista, con resultado bien/regular/mal.
  /// quality: 0=mal, 1=regular, 2=bien.
  Future<void> review(String id, int quality) async {
    final s = await _load();
    final cur = s[id] ?? CardSchedule.initial();
    int newBox;
    int newFails = cur.fails;
    if (quality == 0) {
      newBox = 0;
      newFails++;
    } else if (quality == 1) {
      newBox = (cur.box).clamp(0, 6);
    } else {
      newBox = (cur.box + 1).clamp(0, 6);
    }
    final next = _intervalForBox(newBox, quality);
    s[id] = CardSchedule(
      box: newBox,
      due: DateTime.now().add(next),
      repeats: cur.repeats + 1,
      fails: newFails,
    );
    await _save(s);
  }

  Duration _intervalForBox(int box, int q) {
    if (q == 0) return const Duration(minutes: 10);
    switch (box) {
      case 0:
        return const Duration(minutes: 30);
      case 1:
        return const Duration(hours: 8);
      case 2:
        return const Duration(days: 1);
      case 3:
        return const Duration(days: 3);
      case 4:
        return const Duration(days: 7);
      case 5:
        return const Duration(days: 14);
      default:
        return const Duration(days: 30);
    }
  }
}
