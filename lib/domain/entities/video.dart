class Video {
  final String id;
  final String key; // id del video en YouTube
  final String name;
  final String site;
  final String type; // Trailer, Teaser, Clip...
  final bool official;

  Video({
    required this.id,
    required this.key,
    required this.name,
    required this.site,
    required this.type,
    required this.official,
  });

  String get youtubeUrl => 'https://www.youtube.com/watch?v=$key';

  String get thumbnailUrl => 'https://i.ytimg.com/vi/$key/hqdefault.jpg';
}