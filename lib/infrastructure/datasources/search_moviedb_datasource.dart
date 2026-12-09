import 'package:cinserie/config/constants/environment.dart';
import 'package:cinserie/domain/datasources/search_datasource.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/person.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/infrastructure/mappers/movie_mapper.dart';
import 'package:cinserie/infrastructure/mappers/person_mapper.dart';
import 'package:cinserie/infrastructure/mappers/tv_show_mapper.dart';
import 'package:cinserie/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:cinserie/infrastructure/models/moviedb/person_moviedb.dart';
import 'package:cinserie/infrastructure/models/moviedb/tv_response.dart';
import 'package:dio/dio.dart';

class SearchMovieDbDatasource extends SearchDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  @override
  Future<List<Movie>> searchMovies(String query) async {
    if (query.isEmpty) return [];

    final response =
        await dio.get('/search/movie', queryParameters: {'query': query});
    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    return movieDBResponse.results
        .map((moviedb) => MovieMapper.movieDbToEntity(moviedb))
        .toList();
  }

  @override
  Future<List<TvShow>> searchTvShows(String query) async {
    if (query.isEmpty) return [];

    final response =
        await dio.get('/search/tv', queryParameters: {'query': query});
    final tvResponse = TvResponse.fromJson(response.data);

    return tvResponse.results
        .map((tv) => TvShowMapper.tvDbToEntity(tv))
        .toList();
  }

  @override
  Future<List<Person>> searchPeople(String query) async {
    if (query.isEmpty) return [];

    final response =
        await dio.get('/search/person', queryParameters: {'query': query});
    final personResponse = PersonResponse.fromJson(response.data);

    return personResponse.results
        .map((person) => PersonMapper.personDbToEntity(person))
        .toList();
  }
}