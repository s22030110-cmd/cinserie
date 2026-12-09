import 'package:cinserie/domain/datasources/videos_datasource.dart';
import 'package:cinserie/domain/entities/video.dart';
import 'package:cinserie/domain/repositories/videos_repository.dart';

class VideosRepositoryImpl extends VideosRepository {
  final VideosDatasource datasource;

  VideosRepositoryImpl(this.datasource);

  @override
  Future<List<Video>> getMovieVideos(String movieId) {
    return datasource.getMovieVideos(movieId);
  }

  @override
  Future<List<Video>> getTvVideos(String tvId) {
    return datasource.getTvVideos(tvId);
  }
}