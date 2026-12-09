class VideosResponse {
  final int id;
  final List<VideoMovieDB> results;

  VideosResponse({required this.id, required this.results});

  factory VideosResponse.fromJson(Map<String, dynamic> json) => VideosResponse(
        id: json["id"],
        results: List<VideoMovieDB>.from(
            (json["results"] ?? []).map((x) => VideoMovieDB.fromJson(x))),
      );
}

class VideoMovieDB {
  final String id;
  final String key;
  final String name;
  final String site;
  final String type;
  final bool official;

  VideoMovieDB({
    required this.id,
    required this.key,
    required this.name,
    required this.site,
    required this.type,
    required this.official,
  });

  factory VideoMovieDB.fromJson(Map<String, dynamic> json) => VideoMovieDB(
        id: json["id"] ?? '',
        key: json["key"] ?? '',
        name: json["name"] ?? '',
        site: json["site"] ?? '',
        type: json["type"] ?? '',
        official: json["official"] ?? false,
      );
}