class TvShow {
  final int id;
  final String name;
  final String originalName;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final List<String> genreIds;
  final DateTime? firstAirDate;
  final double popularity;
  final double voteAverage;
  final int voteCount;
  final String originalLanguage;
  final int? numberOfSeasons;
  final int? numberOfEpisodes;

  TvShow({
    required this.id,
    required this.name,
    required this.originalName,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.genreIds,
    required this.firstAirDate,
    required this.popularity,
    required this.voteAverage,
    required this.voteCount,
    required this.originalLanguage,
    this.numberOfSeasons,
    this.numberOfEpisodes,
  });
}