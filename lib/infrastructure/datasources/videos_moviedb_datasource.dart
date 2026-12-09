import 'package:cinserie/config/constants/environment.dart';
import 'package:cinserie/domain/datasources/videos_datasource.dart';
import 'package:cinserie/domain/entities/video.dart';
import 'package:cinserie/infrastructure/models/moviedb/videos_response.dart';
import 'package:dio/dio.dart';

class VideosMovieDbDatasource extends VideosDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  // Tráiler primero, luego avances, luego lo demás
  int _priority(Video video) {
    switch (video.type) {
      case 'Trailer':
        return 0;
      case 'Teaser':
        return 1;
      default:
        return 2;
    }
  }

  List<Video> _jsonToVideos(Map<String, dynamic> json) {
    final videosResponse = VideosResponse.fromJson(json);

    final videos = videosResponse.results
        .where((v) => v.site == 'YouTube' && v.key != '')
        .map((v) => Video(
              id: v.id,
              key: v.key,
              name: v.name,
              site: v.site,
              type: v.type,
              official: v.official,
            ))
        .toList();

    videos.sort((a, b) {
      final byType = _priority(a).compareTo(_priority(b));
      if (byType != 0) return byType;
      // Los oficiales primero
      return (b.official ? 1 : 0).compareTo(a.official ? 1 : 0);
    });

    return videos;
  }

  // Busca en español; si no hay videos, busca en inglés
  Future<List<Video>> _getVideos(String path) async {
    final responseEs = await dio.get(path);
    final videosEs = _jsonToVideos(responseEs.data);
    if (videosEs.isNotEmpty) return videosEs;

    final responseEn =
        await dio.get(path, queryParameters: {'language': 'en-US'});
    return _jsonToVideos(responseEn.data);
  }

  @override
  Future<List<Video>> getMovieVideos(String movieId) {
    return _getVideos('/movie/$movieId/videos');
  }

  @override
  Future<List<Video>> getTvVideos(String tvId) {
    return _getVideos('/tv/$tvId/videos');
  }
}