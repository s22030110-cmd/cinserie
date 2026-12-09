import 'package:cinserie/domain/datasources/actors_datasource.dart';
import 'package:cinserie/domain/entities/actor.dart';
import 'package:cinserie/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository {
  final ActorsDatasource datasource;

  ActorRepositoryImpl(this.datasource);

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) {
    return datasource.getActorsByMovie(movieId);
  }
}