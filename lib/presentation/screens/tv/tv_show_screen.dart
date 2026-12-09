import 'package:cinserie/domain/entities/favorite.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/presentation/providers/providers.dart';
import 'package:cinserie/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TvShowScreen extends ConsumerStatefulWidget {
  static const name = 'tv-show-screen';

  final String tvId;

  const TvShowScreen({super.key, required this.tvId});

  @override
  TvShowScreenState createState() => TvShowScreenState();
}

class TvShowScreenState extends ConsumerState<TvShowScreen> {
  @override
  void initState() {
    super.initState();

    ref.read(tvInfoProvider.notifier).loadTvShow(widget.tvId);
  }

  @override
  Widget build(BuildContext context) {
    final TvShow? show = ref.watch(tvInfoProvider)[widget.tvId];

    if (show == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          _CustomSliverAppBar(show: show),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _TvDetail(show: show),
              childCount: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _TvDetail extends StatelessWidget {
  final TvShow show;

  const _TvDetail({required this.show});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textStyle = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Imagen
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  show.posterPath,
                  width: size.width * 0.3,
                ),
              ),
              const SizedBox(width: 10),
              //Detalles
              SizedBox(
                width: (size.width - 40) * 0.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      show.name,
                      style: textStyle.titleLarge,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      show.overview.isNotEmpty
                          ? show.overview
                          : 'Sin descripción disponible.',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        //Información de la serie
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Wrap(
            spacing: 10,
            children: [
              if (show.firstAirDate != null)
                Chip(
                  avatar: const Icon(Icons.calendar_today, size: 16),
                  label: Text('Estreno: ${show.firstAirDate!.year}'),
                ),
              if (show.numberOfSeasons != null)
                Chip(
                  avatar: const Icon(Icons.video_library_outlined, size: 16),
                  label: Text('${show.numberOfSeasons} temporadas'),
                ),
              if (show.numberOfEpisodes != null)
                Chip(
                  avatar: const Icon(Icons.play_circle_outline, size: 16),
                  label: Text('${show.numberOfEpisodes} episodios'),
                ),
              Chip(
                avatar: Icon(Icons.star, size: 16, color: Colors.yellow.shade800),
                label: Text(show.voteAverage.toStringAsFixed(1)),
              ),
            ],
          ),
        ),

        //Generos (CAMBIO: ya sin color negro fijo)
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Wrap(
            children: [
              ...show.genreIds.map(
                (gender) => Container(
                  margin: const EdgeInsets.only(right: 10),
                  child: Chip(label: Text(gender)),
                ),
              ),
            ],
          ),
        ),

        //Tráileres
        TrailersSection(mediaType: 'tv', mediaId: show.id.toString()),

        //Sugerencias
        _TvRecommendations(tvId: show.id.toString()),

        //Comentarios
        CommentsSection(mediaKey: 'tv_${show.id}'),

        const SizedBox(height: 50),
      ],
    );
  }
}

class _TvRecommendations extends ConsumerWidget {
  final String tvId;

  const _TvRecommendations({required this.tvId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendations = ref.watch(tvRecommendationsProvider(tvId));

    return recommendations.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      error: (error, stackTrace) => const SizedBox(),
      data: (shows) {
        if (shows.isEmpty) return const SizedBox();

        return TvHorizontalListview(
          shows: shows,
          title: 'Te puede gustar',
        );
      },
    );
  }
}

class _CustomSliverAppBar extends StatelessWidget {
  final TvShow show;

  const _CustomSliverAppBar({required this.show});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SliverAppBar(
      expandedHeight: size.height * 0.7,
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      actions: [
        FavoriteButton(
          favorite: Favorite(
            id: show.id,
            mediaType: 'tv',
            title: show.name,
            posterPath: show.posterPath,
            voteAverage: show.voteAverage,
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        title: Text(
          show.name,
          style: const TextStyle(fontSize: 20, color: Colors.white),
          textAlign: TextAlign.start,
        ),
        background: Stack(
          children: [
            SizedBox.expand(
              child: Image.network(show.posterPath, fit: BoxFit.cover),
            ),
            const SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black87, Colors.black],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.0, 0.9, 1.0],
                  ),
                ),
              ),
            ),
            const SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black87, Colors.transparent],
                    begin: Alignment.topLeft,
                    stops: [0.0, 0.3],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}