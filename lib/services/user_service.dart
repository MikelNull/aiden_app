import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');

  Future<Map<String, dynamic>?> getProfile(String uid) async {
    try {
      final doc = await _users.doc(uid).get();
      return doc.data();
    } catch (_) {
      return null;
    }
  }

  Future<void> createOrUpdateProfile({
    required String uid,
    required String email,
    String? nombre,
  }) async {
    try {
      await _users.doc(uid).set({
        'uid': uid,
        'email': email,
        'nombre': ?nombre,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (_) {}
  }

  Future<void> updateXP(String uid, int amount) async {
    try {
      await _users.doc(uid).set({
        'xp': FieldValue.increment(amount),
      }, SetOptions(merge: true));
    } catch (_) {}
  }

  Future<({int streak, int shields})> checkAndUpdateStreak(String uid) async {
    try {
      final doc = await _users.doc(uid).get();
      final data = doc.data() ?? {};
      final lastIso = data['lastActiveDay'] as String?;
      var streak = (data['streak'] as int?) ?? 0;
      var shields = (data['shields'] as int?) ?? 0;
      final today =
          DateTime.now().toIso8601String().substring(0, 10);
      if (lastIso == null) {
        streak = 1;
      } else {
        final diff = DateTime.parse(today)
            .difference(DateTime.parse(lastIso))
            .inDays;
        if (diff == 0) {
          // misma día, nada que hacer
        } else if (diff == 1) {
          streak++;
        } else if (diff > 1) {
          if (shields > 0) {
            shields--;
          } else {
            streak = 1;
          }
        }
      }
      await _users.doc(uid).set({
        'lastActiveDay': today,
        'streak': streak,
        'shields': shields,
      }, SetOptions(merge: true));
      return (streak: streak, shields: shields);
    } catch (_) {
      return (streak: 0, shields: 0);
    }
  }
}
