import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/tv_show.dart';

class Person {
  final int id;
  final String name;
  final String profilePath;
  final String knownForDepartment;
  final List<Movie> knownForMovies;
  final List<TvShow> knownForShows;

  Person({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.knownForDepartment,
    required this.knownForMovies,
    required this.knownForShows,
  });
}