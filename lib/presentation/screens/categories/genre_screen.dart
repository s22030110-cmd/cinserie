import 'package:cinserie/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class GenreScreen extends ConsumerStatefulWidget {
  static const name = 'genre-screen';

  final String mediaType; // 'movie' o 'tv'
  final int genreId;
  final String genreName;

  const GenreScreen({
    super.key,
    required this.mediaType,
    required this.genreId,
    required this.genreName,
  });

  @override
  GenreScreenState createState() => GenreScreenState();
}

class GenreScreenState extends ConsumerState<GenreScreen> {
  final scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _loadNextPage();

    scrollController.addListener(() {
      if (scrollController.position.pixels + 400 >=
          scrollController.position.maxScrollExtent) {
        _loadNextPage();
      }
    });
  }

  Future<void> _loadNextPage() async {
    if (_isLoading) return;
    _isLoading = true;

    try {
      if (widget.mediaType == 'movie') {
        await ref
            .read(moviesByGenreProvider(widget.genreId).notifier)
            .loadNextPage();
      } else {
        await ref
            .read(tvByGenreProvider(widget.genreId).notifier)
            .loadNextPage();
      }
    } finally {
      _isLoading = false;
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Convertimos películas o series a una lista común para la cuadrícula
    final List<_GridItem> items;

    if (widget.mediaType == 'movie') {
      items = ref
          .watch(moviesByGenreProvider(widget.genreId))
          .map((movie) => _GridItem(
                title: movie.title,
                posterPath: movie.posterPath,
                rating: movie.voteAverage,
                route: '/movie/${movie.id}',
              ))
          .toList();
    } else {
      items = ref
          .watch(tvByGenreProvider(widget.genreId))
          .map((show) => _GridItem(
                title: show.name,
                posterPath: show.posterPath,
                rating: show.voteAverage,
                route: '/tv/${show.id}',
              ))
          .toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.genreName),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(
              widget.mediaType == 'movie' ? Icons.movie_outlined : Icons.tv,
            ),
          ),
        ],
      ),
      body: items.isEmpty
          ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
          : GridView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 160,
                childAspectRatio: 0.52,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) => _PosterItem(item: items[index]),
            ),
    );
  }
}

class _GridItem {
  final String title;
  final String posterPath;
  final double rating;
  final String route;

  _GridItem({
    required this.title,
    required this.posterPath,
    required this.rating,
    required this.route,
  });
}

class _PosterItem extends StatelessWidget {
  final _GridItem item;

  const _PosterItem({required this.item});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () => context.push(item.route),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                item.posterPath,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textStyle.bodySmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              Icon(Icons.star_half_outlined,
                  size: 14, color: Colors.yellow.shade800),
              const SizedBox(width: 2),
              Text(
                item.rating.toStringAsFixed(1),
                style: textStyle.bodySmall
                    ?.copyWith(color: Colors.yellow.shade800),
              ),
            ],
          ),
        ],
      ),
    );
  }
}