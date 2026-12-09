import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/presentation/providers/movies/movies_provider.dart';
import 'package:cinserie/presentation/providers/suggestions/suggestions_repository_provider.dart';
import 'package:cinserie/presentation/providers/tv/tv_shows_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// Inicio: películas en tendencia
final trendingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final fetchMoreMovies =
      ref.watch(suggestionsRepositoryProvider).getTrendingMovies;
  return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
});

// Inicio: series en tendencia
final trendingTvProvider =
    StateNotifierProvider<TvShowsNotifier, List<TvShow>>((ref) {
  final fetchMoreShows =
      ref.watch(suggestionsRepositoryProvider).getTrendingTvShows;
  return TvShowsNotifier(fetchMoreShows: fetchMoreShows);
});

// Detalle: películas recomendadas según la película
final movieRecommendationsProvider =
    FutureProvider.family<List<Movie>, String>((ref, movieId) {
  return ref
      .watch(suggestionsRepositoryProvider)
      .getMovieRecommendations(movieId);
});

// Detalle: series recomendadas según la serie
final tvRecommendationsProvider =
    FutureProvider.family<List<TvShow>, String>((ref, tvId) {
  return ref.watch(suggestionsRepositoryProvider).getTvRecommendations(tvId);
});