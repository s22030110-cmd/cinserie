import 'package:cinserie/infrastructure/datasources/actor_moviedb_datasource.dart';
import 'package:cinserie/infrastructure/respositories/actor_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsRepositoryProvider = Provider((ref) {
  return ActorRepositoryImpl(ActorMovieDbDatasource());
});