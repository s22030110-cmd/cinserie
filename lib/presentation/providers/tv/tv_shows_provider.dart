import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/presentation/providers/tv/tv_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final onTheAirTvProvider =
    StateNotifierProvider<TvShowsNotifier, List<TvShow>>((ref) {
  final fetchMoreShows = ref.watch(tvRepositoryProvider).getOnTheAir;
  return TvShowsNotifier(fetchMoreShows: fetchMoreShows);
});

final popularTvProvider =
    StateNotifierProvider<TvShowsNotifier, List<TvShow>>((ref) {
  final fetchMoreShows = ref.watch(tvRepositoryProvider).getPopular;
  return TvShowsNotifier(fetchMoreShows: fetchMoreShows);
});

final topRatedTvProvider =
    StateNotifierProvider<TvShowsNotifier, List<TvShow>>((ref) {
  final fetchMoreShows = ref.watch(tvRepositoryProvider).getTopRated;
  return TvShowsNotifier(fetchMoreShows: fetchMoreShows);
});

typedef TvCallback = Future<List<TvShow>> Function({int page});

class TvShowsNotifier extends StateNotifier<List<TvShow>> {
  int currentPage = 0;
  bool isLoading = false;
  TvCallback fetchMoreShows;

  TvShowsNotifier({required this.fetchMoreShows}) : super([]);

  Future<void> loadNextPage() async {
    if (isLoading) return;
    isLoading = true;

    try {
      currentPage++;
      final List<TvShow> shows = await fetchMoreShows(page: currentPage);
      state = [...state, ...shows];
    } finally {
      isLoading = false;
    }
  }
}