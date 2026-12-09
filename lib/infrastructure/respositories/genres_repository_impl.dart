import 'package:cinserie/domain/datasources/genres_datasource.dart';
import 'package:cinserie/domain/entities/genre.dart';
import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/domain/repositories/genres_repository.dart';

class GenresRepositoryImpl extends GenresRepository {
  final GenresDatasource datasource;

  GenresRepositoryImpl(this.datasource);

  @override
  Future<List<Genre>> getMovieGenres() {
    return datasource.getMovieGenres();
  }

  @override
  Future<List<Genre>> getTvGenres() {
    return datasource.getTvGenres();
  }

  @override
  Future<List<Movie>> getMoviesByGenre(int genreId, {int page = 1}) {
    return datasource.getMoviesByGenre(genreId, page: page);
  }

  @override
  Future<List<TvShow>> getTvShowsByGenre(int genreId, {int page = 1}) {
    return datasource.getTvShowsByGenre(genreId, page: page);
  }
}