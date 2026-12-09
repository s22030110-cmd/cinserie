class TvMovieDB {
  final int id;
  final String name;
  final String originalName;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final List<String> genres;
  final DateTime? firstAirDate;
  final double popularity;
  final double voteAverage;
  final int voteCount;
  final String originalLanguage;
  final int? numberOfSeasons;
  final int? numberOfEpisodes;

  TvMovieDB({
    required this.id,
    required this.name,
    required this.originalName,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.genres,
    required this.firstAirDate,
    required this.popularity,
    required this.voteAverage,
    required this.voteCount,
    required this.originalLanguage,
    this.numberOfSeasons,
    this.numberOfEpisodes,
  });

  factory TvMovieDB.fromJson(Map<String, dynamic> json) => TvMovieDB(
        id: json["id"],
        name: json["name"] ?? '',
        originalName: json["original_name"] ?? '',
        overview: json["overview"] ?? '',
        posterPath: json["poster_path"] ?? '',
        backdropPath: json["backdrop_path"] ?? '',
        // Detalle trae "genres" con nombre; las listas traen "genre_ids"
        genres: json["genres"] != null
            ? List<String>.from(
                json["genres"].map((g) => g["name"].toString()))
            : List<String>.from(
                (json["genre_ids"] ?? []).map((x) => x.toString())),
        firstAirDate:
            (json["first_air_date"] != null && json["first_air_date"] != '')
                ? DateTime.tryParse(json["first_air_date"])
                : null,
        popularity: (json["popularity"] ?? 0).toDouble(),
        voteAverage: (json["vote_average"] ?? 0).toDouble(),
        voteCount: json["vote_count"] ?? 0,
        originalLanguage: json["original_language"] ?? '',
        numberOfSeasons: json["number_of_seasons"],
        numberOfEpisodes: json["number_of_episodes"],
      );
}