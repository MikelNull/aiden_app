import 'package:cloud_firestore/cloud_firestore.dart';
import '../features/pet/models/pet_model.dart';

class FirebaseService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _pets => _db.collection('pets');

  Future<PetModel?> getPet(String userId) async {
    try {
      final q = await _pets.where('userId', isEqualTo: userId).limit(1).get();
      if (q.docs.isEmpty) return null;
      final doc = q.docs.first;
      return PetModel.fromMap(doc.id, doc.data());
    } catch (_) {
      return null;
    }
  }

  Future<String> savePet(PetModel pet) async {
    try {
      final ref = await _pets.add(pet.toMap());
      return ref.id;
    } catch (_) {
      return pet.id;
    }
  }

  Future<void> updatePet(PetModel pet) async {
    try {
      await _pets.doc(pet.id).set(pet.toMap(), SetOptions(merge: true));
    } catch (_) {}
  }
}
