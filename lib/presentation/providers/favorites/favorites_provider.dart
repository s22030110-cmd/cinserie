import 'package:cinserie/domain/entities/favorite.dart';
import 'package:cinserie/domain/repositories/favorites_repository.dart';
import 'package:cinserie/infrastructure/respositories/favorites_repository_impl.dart';
import 'package:cinserie/presentation/providers/auth/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Avisa cuando alguien inicia o cierra sesión,
// para que los favoritos se recarguen con el usuario correcto
final authChangesProvider = StreamProvider<bool>((ref) {
  return ref.watch(authRepositoryProvider).authChanges;
});

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryImpl();
});

// Todos mis favoritos (lo usaremos en el punto 8)
final favoritesProvider = StreamProvider<List<Favorite>>((ref) {
  ref.watch(authChangesProvider);
  return ref.watch(favoritesRepositoryProvider).watchFavorites();
});

// ¿Esta película/serie es favorita? key = 'movie_550' o 'tv_1399'
final isFavoriteProvider = StreamProvider.family<bool, String>((ref, key) {
  ref.watch(authChangesProvider);
  return ref.watch(favoritesRepositoryProvider).watchIsFavorite(key);
});