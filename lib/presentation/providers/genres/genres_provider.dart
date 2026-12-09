import 'package:cinserie/domain/entities/genre.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/infrastructure/datasources/genres_moviedb_datasource.dart';
import 'package:cinserie/infrastructure/respositories/genres_repository_impl.dart';
import 'package:cinserie/presentation/providers/movies/movies_provider.dart';
import 'package:cinserie/presentation/providers/tv/tv_shows_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final genresRepositoryProvider = Provider((ref) {
  return GenresRepositoryImpl(GenresMovieDbDatasource());
});

// Lista de géneros de películas
final movieGenresProvider = FutureProvider<List<Genre>>((ref) {
  return ref.watch(genresRepositoryProvider).getMovieGenres();
});

// Lista de géneros de series
final tvGenresProvider = FutureProvider<List<Genre>>((ref) {
  return ref.watch(genresRepositoryProvider).getTvGenres();
});

// Películas de un género (con paginación)
final moviesByGenreProvider =
    StateNotifierProvider.family<MoviesNotifier, List<Movie>, int>(
        (ref, genreId) {
  final repository = ref.watch(genresRepositoryProvider);
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) =>
        repository.getMoviesByGenre(genreId, page: page),
  );
});

// Series de un género (con paginación)
final tvByGenreProvider =
    StateNotifierProvider.family<TvShowsNotifier, List<TvShow>, int>(
        (ref, genreId) {
  final repository = ref.watch(genresRepositoryProvider);
  return TvShowsNotifier(
    fetchMoreShows: ({int page = 1}) =>
        repository.getTvShowsByGenre(genreId, page: page),
  );
});