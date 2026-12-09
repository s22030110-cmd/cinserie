import 'package:cinserie/config/constants/environment.dart';
import 'package:cinserie/domain/datasources/suggestions_datasource.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/infrastructure/mappers/movie_mapper.dart';
import 'package:cinserie/infrastructure/mappers/tv_show_mapper.dart';
import 'package:cinserie/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:cinserie/infrastructure/models/moviedb/tv_response.dart';
import 'package:dio/dio.dart';

class SuggestionsMovieDbDatasource extends SuggestionsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  List<Movie> _jsonToMovies(Map<String, dynamic> json) {
    final movieDBResponse = MovieDbResponse.fromJson(json);

    return movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != '')
        .map((moviedb) => MovieMapper.movieDbToEntity(moviedb))
        .toList();
  }

  List<TvShow> _jsonToShows(Map<String, dynamic> json) {
    final tvResponse = TvResponse.fromJson(json);

    return tvResponse.results
        .where((tv) => tv.posterPath != '')
        .map((tv) => TvShowMapper.tvDbToEntity(tv))
        .toList();
  }

  @override
  Future<List<Movie>> getTrendingMovies({int page = 1}) async {
    final response = await dio.get(
      '/trending/movie/week',
      queryParameters: {'page': page},
    );
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<TvShow>> getTrendingTvShows({int page = 1}) async {
    final response = await dio.get(
      '/trending/tv/week',
      queryParameters: {'page': page},
    );
    return _jsonToShows(response.data);
  }

  @override
  Future<List<Movie>> getMovieRecommendations(String movieId) async {
    final response = await dio.get('/movie/$movieId/recommendations');
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<TvShow>> getTvRecommendations(String tvId) async {
    final response = await dio.get('/tv/$tvId/recommendations');
    return _jsonToShows(response.data);
  }
}