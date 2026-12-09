class Favorite {
  final int id;
  final String mediaType; // 'movie' o 'tv'
  final String title;
  final String posterPath;
  final double voteAverage;
  final DateTime? addedAt;

  Favorite({
    required this.id,
    required this.mediaType,
    required this.title,
    required this.posterPath,
    required this.voteAverage,
    this.addedAt,
  });

  // Identificador único: 'movie_550' o 'tv_1399'
  String get key => '${mediaType}_$id';
}