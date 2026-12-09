import 'package:cinserie/presentation/providers/providers.dart';
import 'package:cinserie/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _HomeView()),
      bottomNavigationBar: CustomBottomNavigation(),
    );
  }
}

class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<_HomeView> {
  @override
  void initState() {
    super.initState();

    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
    ref.read(popularMoviesProvider.notifier).loadNextPage();
    ref.read(topRatedMoviesProvider.notifier).loadNextPage();
    ref.read(upcomingMoviesProvider.notifier).loadNextPage();

    ref.read(onTheAirTvProvider.notifier).loadNextPage();
    ref.read(popularTvProvider.notifier).loadNextPage();
    ref.read(topRatedTvProvider.notifier).loadNextPage();

    ref.read(trendingMoviesProvider.notifier).loadNextPage();
    ref.read(trendingTvProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final initialLoading = ref.watch(initialLoadingProvider);

    if (initialLoading) {
      return FullScreenLoader();
    }

    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final popularMovies = ref.watch(popularMoviesProvider);
    final topRatedMovies = ref.watch(topRatedMoviesProvider);
    final upcomingMovies = ref.watch(upcomingMoviesProvider);
    final slideShowMovies = ref.watch(moviesSlideshowProvider);

    final onTheAirTv = ref.watch(onTheAirTvProvider);
    final popularTv = ref.watch(popularTvProvider);
    final topRatedTv = ref.watch(topRatedTvProvider);

    final trendingMovies = ref.watch(trendingMoviesProvider);
    final trendingTv = ref.watch(trendingTvProvider);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          titleSpacing: 0,
          title: CustomAppbar(),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return Column(
              children: [
                MoviesSlideshow(movies: slideShowMovies),

                // Sugerencias para ti
                MovieHorizontalListview(
                  movies: trendingMovies,
                  title: 'Sugerencias para ti',
                  subtitle: 'Películas',
                  loadNextPage: () {
                    ref.read(trendingMoviesProvider.notifier).loadNextPage();
                  },
                ),
                TvHorizontalListview(
                  shows: trendingTv,
                  title: 'Sugerencias para ti',
                  subtitle: 'Series',
                  loadNextPage: () {
                    ref.read(trendingTvProvider.notifier).loadNextPage();
                  },
                ),

                // Películas
                MovieHorizontalListview(
                  movies: nowPlayingMovies,
                  title: 'En Cines',
                  subtitle: 'Hoy', // NUEVO (antes 'Viernes 23')
                  loadNextPage: () {
                    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
                  },
                ),
                MovieHorizontalListview(
                  movies: upcomingMovies,
                  title: 'Próximamente',
                  subtitle: 'En este mes',
                  loadNextPage: () {
                    ref.read(upcomingMoviesProvider.notifier).loadNextPage();
                  },
                ),
                MovieHorizontalListview(
                  movies: popularMovies,
                  title: 'Populares',
                  loadNextPage: () {
                    ref.read(popularMoviesProvider.notifier).loadNextPage();
                  },
                ),
                MovieHorizontalListview(
                  movies: topRatedMovies,
                  title: 'Mejor Calificadas',
                  subtitle: 'Desde Siempre',
                  loadNextPage: () {
                    ref.read(topRatedMoviesProvider.notifier).loadNextPage();
                  },
                ),

                // Series
                TvHorizontalListview(
                  shows: onTheAirTv,
                  title: 'Series al aire',
                  subtitle: 'Esta semana',
                  loadNextPage: () {
                    ref.read(onTheAirTvProvider.notifier).loadNextPage();
                  },
                ),
                TvHorizontalListview(
                  shows: popularTv,
                  title: 'Series populares',
                  loadNextPage: () {
                    ref.read(popularTvProvider.notifier).loadNextPage();
                  },
                ),
                TvHorizontalListview(
                  shows: topRatedTv,
                  title: 'Series mejor calificadas',
                  subtitle: 'Desde Siempre',
                  loadNextPage: () {
                    ref.read(topRatedTvProvider.notifier).loadNextPage();
                  },
                ),

                // NUEVO: atribución de TMDB
                const TmdbAttribution(),
              ],
            );
          }, childCount: 1),
        ),
      ],
    );
  }
}