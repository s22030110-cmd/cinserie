import 'package:cinserie/domain/entities/genre.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';

abstract class GenresRepository {
  Future<List<Genre>> getMovieGenres();

  Future<List<Genre>> getTvGenres();

  Future<List<Movie>> getMoviesByGenre(int genreId, {int page = 1});

  Future<List<TvShow>> getTvShowsByGenre(int genreId, {int page = 1});
}