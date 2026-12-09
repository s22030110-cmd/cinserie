import 'package:cinserie/infrastructure/datasources/suggestions_moviedb_datasource.dart';
import 'package:cinserie/infrastructure/respositories/suggestions_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final suggestionsRepositoryProvider = Provider((ref) {
  return SuggestionsRepositoryImpl(SuggestionsMovieDbDatasource());
});