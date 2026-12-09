import 'package:cinserie/infrastructure/models/moviedb/movie_moviedb.dart';
import 'package:cinserie/infrastructure/models/moviedb/tv_moviedb.dart';

class PersonResponse {
  final int page;
  final List<PersonMovieDB> results;

  PersonResponse({required this.page, required this.results});

  factory PersonResponse.fromJson(Map<String, dynamic> json) => PersonResponse(
        page: json["page"],
        results: List<PersonMovieDB>.from(
            json["results"].map((x) => PersonMovieDB.fromJson(x))),
      );
}

class PersonMovieDB {
  final int id;
  final String name;
  final String profilePath;
  final String knownForDepartment;
  final List<MovieMovieDB> knownForMovies;
  final List<TvMovieDB> knownForShows;

  PersonMovieDB({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.knownForDepartment,
    required this.knownForMovies,
    required this.knownForShows,
  });

  factory PersonMovieDB.fromJson(Map<String, dynamic> json) => PersonMovieDB(
        id: json["id"],
        name: json["name"] ?? '',
        profilePath: json["profile_path"] ?? '',
        knownForDepartment: json["known_for_department"] ?? '',
        knownForMovies: List<MovieMovieDB>.from(
          (json["known_for"] ?? [])
              .where((x) => x["media_type"] == 'movie')
              .map((x) => MovieMovieDB.fromJson(x)),
        ),
        knownForShows: List<TvMovieDB>.from(
          (json["known_for"] ?? [])
              .where((x) => x["media_type"] == 'tv')
              .map((x) => TvMovieDB.fromJson(x)),
        ),
      );
}