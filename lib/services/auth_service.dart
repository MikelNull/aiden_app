import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> authChanges() => _auth.authStateChanges();

  Future<({User? user, String? error})> signIn(
      String email, String password) async {
    try {
      final c = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return (user: c.user, error: null);
    } on FirebaseAuthException catch (e) {
      return (user: null, error: e.message);
    } catch (e) {
      return (user: null, error: e.toString());
    }
  }

  Future<({User? user, String? error})> signUp(
      String email, String password) async {
    try {
      final c = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return (user: c.user, error: null);
    } on FirebaseAuthException catch (e) {
      return (user: null, error: e.message);
    } catch (e) {
      return (user: null, error: e.toString());
    }
  }

  Future<({User? user, String? error})> signInGoogle() async {
    try {
      final google = GoogleSignIn();
      final account = await google.signIn();
      if (account == null) return (user: null, error: 'cancelled');
      final auth = await account.authentication;
      final cred = GoogleAuthProvider.credential(
          accessToken: auth.accessToken, idToken: auth.idToken);
      final c = await _auth.signInWithCredential(cred);
      return (user: c.user, error: null);
    } catch (e) {
      return (user: null, error: e.toString());
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (_) {}
    try {
      await GoogleSignIn().signOut();
    } catch (_) {}
  }
}
