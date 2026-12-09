import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/presentation/providers/tv/tv_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final tvInfoProvider =
    StateNotifierProvider<TvMapNotifier, Map<String, TvShow>>((ref) {
  final tvRepository = ref.watch(tvRepositoryProvider);
  return TvMapNotifier(getTvShow: tvRepository.getTvShowById);
});

typedef GetTvShowCallback = Future<TvShow> Function(String tvId);

class TvMapNotifier extends StateNotifier<Map<String, TvShow>> {
  final GetTvShowCallback getTvShow;

  TvMapNotifier({required this.getTvShow}) : super({});

  Future<void> loadTvShow(String tvId) async {
    if (state[tvId] != null) return;

    final show = await getTvShow(tvId);

    state = {...state, tvId: show};
  }
}