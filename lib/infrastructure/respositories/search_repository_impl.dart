import 'package:cinserie/domain/datasources/search_datasource.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/person.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/domain/repositories/search_repository.dart';

class SearchRepositoryImpl extends SearchRepository {
  final SearchDatasource datasource;

  SearchRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> searchMovies(String query) {
    return datasource.searchMovies(query);
  }

  @override
  Future<List<TvShow>> searchTvShows(String query) {
    return datasource.searchTvShows(query);
  }

  @override
  Future<List<Person>> searchPeople(String query) {
    return datasource.searchPeople(query);
  }
}