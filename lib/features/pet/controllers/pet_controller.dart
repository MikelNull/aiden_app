import 'dart:math';
import 'package:flutter/material.dart';
import '../models/pet_model.dart';
import '../../../services/firebase_service.dart';
import '../../../services/user_service.dart';

class PetController extends ChangeNotifier {
  final FirebaseService _fb;
  final UserService _users;
  PetController(this._fb, this._users);

  PetModel? _pet;
  bool _loading = false;
  String? _selected;
  bool _showHappy = false;
  bool _isThinking = false;
  String _emotion = 'idle';
  VoidCallback? onLevelUp;

  PetModel? get pet => _pet;
  bool get isLoading => _loading;
  String? get selectedTipo => _selected;
  bool get showHappy => _showHappy;
  bool get isThinking => _isThinking;
  String get emotion => _emotion;

  static const types = {
    'lumis': {'nombre': 'LUMIS', 'desc': 'Lenguaje & Texto'},
    'pixo': {'nombre': 'PIXO', 'desc': 'Visión & Imágenes'},
    'numo': {'nombre': 'NUMO', 'desc': 'Datos & Patrones'},
  };

  void selectTipo(String t) {
    _selected = t;
    notifyListeners();
  }

  void setPet(PetModel p) {
    _pet = p;
    notifyListeners();
  }

  void setThinking(bool v) {
    _isThinking = v;
    _emotion = v ? 'pensando' : 'idle';
    notifyListeners();
  }

  void setEmotion(String e) {
    _emotion = e;
    notifyListeners();
  }

  Future<bool> renamePet(String nuevoNombre) async {
    if (_pet == null) return false;
    final trimmed = nuevoNombre.trim();
    if (trimmed.isEmpty || trimmed.length > 20) return false;
    _pet = PetModel(
      id: _pet!.id,
      userId: _pet!.userId,
      tipo: _pet!.tipo,
      nombre: trimmed,
      nivel: _pet!.nivel,
      xp: _pet!.xp,
      xpParaSiguienteNivel: _pet!.xpParaSiguienteNivel,
      etapaEvolucion: _pet!.etapaEvolucion,
      stats: _pet!.stats,
      historialEntrenamiento: _pet!.historialEntrenamiento,
      ultimaActividad: DateTime.now(),
    );
    try {
      await _fb.updatePet(_pet!);
    } catch (_) {}
    notifyListeners();
    return true;
  }

  Future<void> loadPet(String uid) async {
    _loading = true;
    notifyListeners();
    _pet = await _fb.getPet(uid);
    _loading = false;
    notifyListeners();
  }

  Future<bool> createPet({
    required String userId,
    required String tipo,
    required String nombre,
  }) async {
    _loading = true;
    notifyListeners();
    try {
      final stats = {'conocimiento': 50, 'precision': 50, 'datos': 50};
      final temp = PetModel(
        id: '${Random().nextInt(999999)}-${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        tipo: tipo,
        nombre: nombre,
        nivel: 1,
        xp: 0,
        xpParaSiguienteNivel: 100,
        etapaEvolucion: 1,
        stats: stats,
        historialEntrenamiento: [],
        ultimaActividad: DateTime.now(),
      );
      final docId = await _fb.savePet(temp);
      _pet = PetModel(
        id: docId,
        userId: userId,
        tipo: tipo,
        nombre: nombre,
        nivel: 1,
        xp: 0,
        xpParaSiguienteNivel: 100,
        etapaEvolucion: 1,
        stats: stats,
        historialEntrenamiento: [],
        ultimaActividad: DateTime.now(),
      );
      return true;
    } catch (_) {
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<
      ({
        int levelsGained,
        int? evolvedFromStage,
        int? evolvedToStage
      })> addXP({required int amount, required String userId}) async {
    if (_pet == null) {
      return (
        levelsGained: 0,
        evolvedFromStage: null,
        evolvedToStage: null
      );
    }
    final oldEtapa = _pet!.etapaEvolucion;
    var xp = _pet!.xp + amount;
    var nivel = _pet!.nivel;
    var need = _pet!.xpParaSiguienteNivel;
    var etapa = _pet!.etapaEvolucion;
    var levels = 0;
    while (xp >= need) {
      xp -= need;
      nivel++;
      need = nivel * 100;
      levels++;
      if (nivel >= 25) {
        etapa = 3;
      } else if (nivel >= 10) {
        etapa = 2;
      }
    }
    _pet = _pet!.copyWith(xp: xp, nivel: nivel, xpNeed: need, etapa: etapa);
    try {
      await _fb.updatePet(_pet!);
      await _users.updateXP(userId, amount);
    } catch (_) {}
    _showHappy = true;
    _emotion = 'feliz';
    notifyListeners();
    Future.delayed(const Duration(seconds: 2), () {
      _showHappy = false;
      _emotion = 'idle';
      notifyListeners();
    });
    int? fromStage, toStage;
    if (etapa > oldEtapa) {
      fromStage = oldEtapa;
      toStage = etapa;
      onLevelUp?.call();
    }
    return (
      levelsGained: levels,
      evolvedFromStage: fromStage,
      evolvedToStage: toStage,
    );
  }
}
