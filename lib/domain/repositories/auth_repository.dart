abstract class AuthRepository {
  Stream<bool> get authChanges;
  bool get isLoggedIn;
  String? get userId;
  String? get userEmail;
  String? get userName;

  Future<void> signIn({required String email, required String password});

  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> signOut();
}