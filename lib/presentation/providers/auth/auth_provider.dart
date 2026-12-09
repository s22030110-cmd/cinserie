import 'package:cinserie/domain/repositories/auth_repository.dart';
import 'package:cinserie/infrastructure/respositories/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});