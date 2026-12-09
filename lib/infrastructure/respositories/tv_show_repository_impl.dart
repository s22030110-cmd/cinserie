import 'package:cinserie/domain/datasources/tv_shows_datasource.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/domain/repositories/tv_shows_repository.dart';

class TvShowRepositoryImpl extends TvShowsRepository {
  final TvShowsDatasource datasource;

  TvShowRepositoryImpl(this.datasource);

  @override
  Future<List<TvShow>> getOnTheAir({int page = 1}) {
    return datasource.getOnTheAir(page: page);
  }

  @override
  Future<List<TvShow>> getPopular({int page = 1}) {
    return datasource.getPopular(page: page);
  }

  @override
  Future<List<TvShow>> getTopRated({int page = 1}) {
    return datasource.getTopRated(page: page);
  }

  @override
  Future<TvShow> getTvShowById(String id) {
    return datasource.getTvShowById(id);
  }
}