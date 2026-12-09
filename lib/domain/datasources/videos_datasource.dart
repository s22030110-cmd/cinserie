import 'package:cinserie/domain/entities/video.dart';

abstract class VideosDatasource {
  Future<List<Video>> getMovieVideos(String movieId);

  Future<List<Video>> getTvVideos(String tvId);
}