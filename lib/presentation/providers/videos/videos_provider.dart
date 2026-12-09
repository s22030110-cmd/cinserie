import 'package:cinserie/domain/entities/video.dart';
import 'package:cinserie/infrastructure/datasources/videos_moviedb_datasource.dart';
import 'package:cinserie/infrastructure/respositories/videos_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final videosRepositoryProvider = Provider((ref) {
  return VideosRepositoryImpl(VideosMovieDbDatasource());
});

final movieVideosProvider =
    FutureProvider.family<List<Video>, String>((ref, movieId) {
  return ref.watch(videosRepositoryProvider).getMovieVideos(movieId);
});

final tvVideosProvider =
    FutureProvider.family<List<Video>, String>((ref, tvId) {
  return ref.watch(videosRepositoryProvider).getTvVideos(tvId);
});