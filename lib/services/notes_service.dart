import 'package:cloud_firestore/cloud_firestore.dart';

class NotesService {
  final _db = FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> get _notes =>
      _db.collection('notes');

  Future<List<Map<String, dynamic>>> list(String uid) async {
    try {
      final q = await _notes
          .where('uid', isEqualTo: uid)
          .orderBy('createdAt', descending: true)
          .get();
      return q.docs
          .map((d) => {'id': d.id, ...d.data()})
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> add(String uid, String text) async {
    try {
      await _notes.add({
        'uid': uid,
        'text': text,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (_) {}
  }

  Future<void> delete(String id) async {
    try {
      await _notes.doc(id).delete();
    } catch (_) {}
  }
}
