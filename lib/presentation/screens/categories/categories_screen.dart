import 'package:cinserie/domain/entities/genre.dart';
import 'package:cinserie/presentation/providers/providers.dart';
import 'package:cinserie/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CategoriesScreen extends StatelessWidget {
  static const name = 'categories-screen';

  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Categorías'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.movie_outlined), text: 'Películas'),
              Tab(icon: Icon(Icons.tv), text: 'Series'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _GenresGrid(mediaType: 'movie'),
            _GenresGrid(mediaType: 'tv'),
          ],
        ),
        bottomNavigationBar: const CustomBottomNavigation(currentIndex: 1),
      ),
    );
  }
}

class _GenresGrid extends ConsumerWidget {
  final String mediaType; // 'movie' o 'tv'

  const _GenresGrid({required this.mediaType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genres = mediaType == 'movie'
        ? ref.watch(movieGenresProvider)
        : ref.watch(tvGenresProvider);

    return genres.when(
      loading: () =>
          const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      error: (error, stackTrace) =>
          const Center(child: Text('No se pudieron cargar las categorías')),
      data: (genres) => GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          childAspectRatio: 2.4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: genres.length,
        itemBuilder: (context, index) => _GenreCard(
          genre: genres[index],
          mediaType: mediaType,
          color: _colors[index % _colors.length],
        ),
      ),
    );
  }
}

const _colors = [
  Colors.indigo,
  Colors.teal,
  Colors.deepOrange,
  Colors.purple,
  Colors.pink,
  Colors.blueGrey,
  Colors.green,
  Colors.brown,
  Colors.cyan,
  Colors.red,
];

class _GenreCard extends StatelessWidget {
  final Genre genre;
  final String mediaType;
  final Color color;

  const _GenreCard({
    required this.genre,
    required this.mediaType,
    required this.color,
  });

  IconData _iconFor(int id) {
    switch (id) {
      case 28: // Acción
      case 10759: // Acción y Aventura
        return Icons.local_fire_department;
      case 12:
        return Icons.explore;
      case 16:
        return Icons.animation;
      case 35:
        return Icons.sentiment_very_satisfied;
      case 80:
        return Icons.gavel;
      case 99:
        return Icons.videocam;
      case 18:
        return Icons.theater_comedy;
      case 10751:
        return Icons.family_restroom;
      case 14:
        return Icons.auto_awesome;
      case 36:
        return Icons.history_edu;
      case 27:
        return Icons.dark_mode;
      case 10402:
        return Icons.music_note;
      case 9648:
        return Icons.search;
      case 10749:
        return Icons.favorite;
      case 878: // Ciencia ficción
      case 10765: // Sci-Fi & Fantasy
        return Icons.rocket_launch;
      case 53:
        return Icons.bolt;
      case 10752: // Bélica
      case 10768: // War & Politics
        return Icons.shield;
      case 37:
        return Icons.landscape;
      case 10762:
        return Icons.child_care;
      case 10763:
        return Icons.newspaper;
      case 10764:
        return Icons.live_tv;
      case 10766:
        return Icons.favorite_border;
      case 10767:
        return Icons.mic;
      default:
        return Icons.movie_filter;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () => context.push(
          '/genre/$mediaType/${genre.id}?name=${Uri.encodeComponent(genre.name)}',
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(_iconFor(genre.id), color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  genre.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}