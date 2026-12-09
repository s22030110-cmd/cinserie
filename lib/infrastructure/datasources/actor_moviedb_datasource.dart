import 'package:dio/dio.dart';
import 'package:cinserie/config/constants/environment.dart';
import 'package:cinserie/domain/datasources/actors_datasource.dart';
import 'package:cinserie/domain/entities/actor.dart';
import 'package:cinserie/infrastructure/mappers/actor_mapper.dart';
import 'package:cinserie/infrastructure/models/moviedb/credits_response.dart';

class ActorMovieDbDatasource extends ActorsDatasource {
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
  Future<List<Actor>> getActorsByMovie(String movieId) async {
    final response = await dio.get('/movie/$movieId/credits');

    final castResponse = CreditsResponse.fromJson(response.data);

    final List<Actor> actors =
        castResponse.cast.map((cast) => ActorMapper.castToEntity(cast)).toList();

    return actors;
  }
}