import 'package:cinserie/domain/entities/favorite.dart';

abstract class FavoritesRepository {
  Stream<List<Favorite>> watchFavorites();

  Stream<bool> watchIsFavorite(String key);

  /// Agrega o quita. Regresa true si quedó agregado.
  Future<bool> toggleFavorite(Favorite favorite);
}