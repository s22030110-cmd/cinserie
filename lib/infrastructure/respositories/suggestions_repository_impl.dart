import 'package:cinserie/domain/datasources/suggestions_datasource.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/domain/repositories/suggestions_repository.dart';

class SuggestionsRepositoryImpl extends SuggestionsRepository {
  final SuggestionsDatasource datasource;

  SuggestionsRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> getTrendingMovies({int page = 1}) {
    return datasource.getTrendingMovies(page: page);
  }

  @override
  Future<List<TvShow>> getTrendingTvShows({int page = 1}) {
    return datasource.getTrendingTvShows(page: page);
  }

  @override
  Future<List<Movie>> getMovieRecommendations(String movieId) {
    return datasource.getMovieRecommendations(movieId);
  }

  @override
  Future<List<TvShow>> getTvRecommendations(String tvId) {
    return datasource.getTvRecommendations(tvId);
  }
}