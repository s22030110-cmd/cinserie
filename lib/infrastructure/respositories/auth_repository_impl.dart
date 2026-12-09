import 'package:cinserie/domain/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl extends AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Stream<bool> get authChanges =>
      _auth.authStateChanges().map((user) => user != null);

  @override
  bool get isLoggedIn => _auth.currentUser != null;

  @override
  String? get userId => _auth.currentUser?.uid;

  @override
  String? get userEmail => _auth.currentUser?.email;

  @override
  String? get userName => _auth.currentUser?.displayName;

  @override
  Future<void> signIn({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw Exception(_message(e.code));
    }
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await credential.user?.updateDisplayName(name);
    } on FirebaseAuthException catch (e) {
      throw Exception(_message(e.code));
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  String _message(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return 'Correo o contraseña incorrectos';
      case 'email-already-in-use':
        return 'Ese correo ya está registrado';
      case 'weak-password':
        return 'La contraseña debe tener al menos 6 caracteres';
      case 'invalid-email':
        return 'El correo no es válido';
      case 'network-request-failed':
        return 'Sin conexión a internet';
      case 'too-many-requests':
        return 'Demasiados intentos, espera un momento';
      default:
        return 'Ocurrió un error ($code)';
    }
  }
}