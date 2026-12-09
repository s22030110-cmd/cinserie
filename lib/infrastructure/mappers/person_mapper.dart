import 'package:cinserie/domain/entities/person.dart';
import 'package:cinserie/infrastructure/mappers/movie_mapper.dart';
import 'package:cinserie/infrastructure/mappers/tv_show_mapper.dart';
import 'package:cinserie/infrastructure/models/moviedb/person_moviedb.dart';

class PersonMapper {
  static Person personDbToEntity(PersonMovieDB person) => Person(
        id: person.id,
        name: person.name,
        profilePath: (person.profilePath != '')
            ? 'https://image.tmdb.org/t/p/w185${person.profilePath}'
            : 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Default_pfp.svg/512px-Default_pfp.svg.png',
        knownForDepartment: person.knownForDepartment,
        knownForMovies: person.knownForMovies
            .map((movie) => MovieMapper.movieDbToEntity(movie))
            .toList(),
        knownForShows: person.knownForShows
            .map((tv) => TvShowMapper.tvDbToEntity(tv))
            .toList(),
      );
}