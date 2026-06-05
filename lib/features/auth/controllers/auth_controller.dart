import 'package:flutter/material.dart';
import '../../../services/auth_service.dart';
import '../../../services/user_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _auth;
  final UserService _users;
  AuthController(this._auth, this._users);

  bool _loading = false;
  String? _error;
  String? _nombre;

  bool get isLoading => _loading;
  String? get error => _error;
  String? get nombre => _nombre;

  Future<bool> signIn(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    final r = await _auth.signIn(email, password);
    _loading = false;
    if (r.user == null) {
      _error = r.error;
      notifyListeners();
      return false;
    }
    await _loadProfile(r.user!.uid);
    notifyListeners();
    return true;
  }

  Future<bool> signUp(String email, String password, String nombre) async {
    _loading = true;
    _error = null;
    notifyListeners();
    final r = await _auth.signUp(email, password);
    if (r.user == null) {
      _error = r.error;
      _loading = false;
      notifyListeners();
      return false;
    }
    await _users.createOrUpdateProfile(
        uid: r.user!.uid, email: email, nombre: nombre);
    _nombre = nombre;
    _loading = false;
    notifyListeners();
    return true;
  }

  Future<bool> signInGoogle() async {
    _loading = true;
    _error = null;
    notifyListeners();
    final r = await _auth.signInGoogle();
    _loading = false;
    if (r.user == null) {
      _error = r.error;
      notifyListeners();
      return false;
    }
    await _users.createOrUpdateProfile(
        uid: r.user!.uid,
        email: r.user!.email ?? '',
        nombre: r.user!.displayName);
    _nombre = r.user!.displayName;
    notifyListeners();
    return true;
  }

  Future<void> _loadProfile(String uid) async {
    final p = await _users.getProfile(uid);
    _nombre = p?['nombre'] as String?;
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _nombre = null;
    notifyListeners();
  }
}
