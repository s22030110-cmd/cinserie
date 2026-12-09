import 'package:cinserie/infrastructure/datasources/tv_moviedb_datasource.dart';
import 'package:cinserie/infrastructure/respositories/tv_show_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvRepositoryProvider = Provider((ref) {
  return TvShowRepositoryImpl(TvMovieDbDatasource());
});