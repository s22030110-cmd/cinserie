import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/person.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/infrastructure/datasources/search_moviedb_datasource.dart';
import 'package:cinserie/infrastructure/respositories/search_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchRepositoryProvider = Provider((ref) {
  return SearchRepositoryImpl(SearchMovieDbDatasource());
});

final searchMoviesProvider =
    FutureProvider.family<List<Movie>, String>((ref, query) {
  return ref.watch(searchRepositoryProvider).searchMovies(query);
});

final searchTvShowsProvider =
    FutureProvider.family<List<TvShow>, String>((ref, query) {
  return ref.watch(searchRepositoryProvider).searchTvShows(query);
});

final searchPeopleProvider =
    FutureProvider.family<List<Person>, String>((ref, query) {
  return ref.watch(searchRepositoryProvider).searchPeople(query);
});