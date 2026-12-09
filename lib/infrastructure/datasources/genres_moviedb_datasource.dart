import 'package:cinserie/config/constants/environment.dart';
import 'package:cinserie/domain/datasources/genres_datasource.dart';
import 'package:cinserie/domain/entities/genre.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/infrastructure/mappers/movie_mapper.dart';
import 'package:cinserie/infrastructure/mappers/tv_show_mapper.dart';
import 'package:cinserie/infrastructure/models/moviedb/genres_response.dart';
import 'package:cinserie/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:cinserie/infrastructure/models/moviedb/tv_response.dart';
import 'package:dio/dio.dart';

class GenresMovieDbDatasource extends GenresDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  List<Genre> _jsonToGenres(Map<String, dynamic> json) {
    final genresResponse = GenresResponse.fromJson(json);

    return genresResponse.genres
        .map((genre) => Genre(id: genre.id, name: genre.name))
        .toList();
  }

  @override
  Future<List<Genre>> getMovieGenres() async {
    final response = await dio.get('/genre/movie/list');
    return _jsonToGenres(response.data);
  }

  @override
  Future<List<Genre>> getTvGenres() async {
    final response = await dio.get('/genre/tv/list');
    return _jsonToGenres(response.data);
  }

  @override
  Future<List<Movie>> getMoviesByGenre(int genreId, {int page = 1}) async {
    final response = await dio.get(
      '/discover/movie',
      queryParameters: {
        'with_genres': genreId,
        'page': page,
        'sort_by': 'popularity.desc',
      },
    );

    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    return movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != '')
        .map((moviedb) => MovieMapper.movieDbToEntity(moviedb))
        .toList();
  }

  @override
  Future<List<TvShow>> getTvShowsByGenre(int genreId, {int page = 1}) async {
    final response = await dio.get(
      '/discover/tv',
      queryParameters: {
        'with_genres': genreId,
        'page': page,
        'sort_by': 'popularity.desc',
      },
    );

    final tvResponse = TvResponse.fromJson(response.data);

    return tvResponse.results
        .where((tv) => tv.posterPath != '')
        .map((tv) => TvShowMapper.tvDbToEntity(tv))
        .toList();
  }
}