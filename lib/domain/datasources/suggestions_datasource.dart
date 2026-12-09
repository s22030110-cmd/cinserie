import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';

abstract class SuggestionsDatasource {
  Future<List<Movie>> getTrendingMovies({int page = 1});

  Future<List<TvShow>> getTrendingTvShows({int page = 1});

  Future<List<Movie>> getMovieRecommendations(String movieId);

  Future<List<TvShow>> getTvRecommendations(String tvId);
}