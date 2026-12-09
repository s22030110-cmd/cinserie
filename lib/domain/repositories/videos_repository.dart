import 'package:cinserie/domain/entities/video.dart';

abstract class VideosRepository {
  Future<List<Video>> getMovieVideos(String movieId);

  Future<List<Video>> getTvVideos(String tvId);
}