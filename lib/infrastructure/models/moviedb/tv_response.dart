import 'package:cinserie/infrastructure/models/moviedb/tv_moviedb.dart';

class TvResponse {
  final int page;
  final List<TvMovieDB> results;
  final int totalPages;
  final int totalResults;

  TvResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory TvResponse.fromJson(Map<String, dynamic> json) => TvResponse(
        page: json["page"],
        results: List<TvMovieDB>.from(
            json["results"].map((x) => TvMovieDB.fromJson(x))),
        totalPages: json["total_pages"],
        totalResults: json["total_results"],
      );
}