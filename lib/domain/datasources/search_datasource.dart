import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/person.dart';
import 'package:cinserie/domain/entities/tv_show.dart';

abstract class SearchDatasource {
  Future<List<Movie>> searchMovies(String query);

  Future<List<TvShow>> searchTvShows(String query);

  Future<List<Person>> searchPeople(String query);
}