import 'package:cinserie/config/constants/environment.dart';
import 'package:cinserie/domain/datasources/tv_shows_datasource.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/infrastructure/mappers/tv_show_mapper.dart';
import 'package:cinserie/infrastructure/models/moviedb/tv_moviedb.dart';
import 'package:cinserie/infrastructure/models/moviedb/tv_response.dart';
import 'package:dio/dio.dart';

class TvMovieDbDatasource extends TvShowsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  List<TvShow> _jsonToShows(Map<String, dynamic> json) {
    final tvResponse = TvResponse.fromJson(json);

    final List<TvShow> shows = tvResponse.results
        .where((tv) => tv.posterPath != '')
        .map((tv) => TvShowMapper.tvDbToEntity(tv))
        .toList();
    return shows;
  }

  @override
  Future<List<TvShow>> getOnTheAir({int page = 1}) async {
    final response =
        await dio.get('/tv/on_the_air', queryParameters: {'page': page});
    return _jsonToShows(response.data);
  }

  @override
  Future<List<TvShow>> getPopular({int page = 1}) async {
    final response =
        await dio.get('/tv/popular', queryParameters: {'page': page});
    return _jsonToShows(response.data);
  }

  @override
  Future<List<TvShow>> getTopRated({int page = 1}) async {
    final response =
        await dio.get('/tv/top_rated', queryParameters: {'page': page});
    return _jsonToShows(response.data);
  }

  @override
  Future<TvShow> getTvShowById(String id) async {
    final response = await dio.get('/tv/$id');
    if (response.statusCode != 200) {
      throw Exception('TV Show with id: $id not found!!');
    }

    final tvDetails = TvMovieDB.fromJson(response.data);
    return TvShowMapper.tvDbToEntity(tvDetails);
  }
}