import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/infrastructure/models/moviedb/tv_moviedb.dart';

class TvShowMapper {
  static const _noImage =
      'https://st4.depositphotos.com/14953852/22772/v/450/depositphotos_227724992-stock-illustration-image-available-icon-flat-vector.jpg';

  static TvShow tvDbToEntity(TvMovieDB tv) => TvShow(
        id: tv.id,
        name: tv.name,
        originalName: tv.originalName,
        overview: tv.overview,
        posterPath: (tv.posterPath != '')
            ? 'https://image.tmdb.org/t/p/w500${tv.posterPath}'
            : _noImage,
        backdropPath: (tv.backdropPath != '')
            ? 'https://image.tmdb.org/t/p/w500${tv.backdropPath}'
            : _noImage,
        genreIds: tv.genres,
        firstAirDate: tv.firstAirDate,
        popularity: tv.popularity,
        voteAverage: tv.voteAverage,
        voteCount: tv.voteCount,
        originalLanguage: tv.originalLanguage,
        numberOfSeasons: tv.numberOfSeasons,
        numberOfEpisodes: tv.numberOfEpisodes,
      );
}