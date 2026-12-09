import 'package:cinserie/domain/entities/favorite.dart';
import 'package:cinserie/presentation/providers/providers.dart';
import 'package:cinserie/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends ConsumerWidget {
  static const name = 'favorites-screen';

  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mis favoritos'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.favorite), text: 'Todos'),
              Tab(icon: Icon(Icons.movie_outlined), text: 'Películas'),
              Tab(icon: Icon(Icons.tv), text: 'Series'),
            ],
          ),
        ),
        body: favorites.when(
          loading: () =>
              const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          error: (error, stackTrace) =>
              const Center(child: Text('No se pudieron cargar tus favoritos')),
          data: (list) => TabBarView(
            children: [
              _FavoritesGrid(
                favorites: list,
                emptyText:
                    'Aún no tienes favoritos.\nToca el ❤️ en una película o serie para guardarla aquí.',
              ),
              _FavoritesGrid(
                favorites: list.where((f) => f.mediaType == 'movie').toList(),
                emptyText: 'No tienes películas favoritas',
              ),
              _FavoritesGrid(
                favorites: list.where((f) => f.mediaType == 'tv').toList(),
                emptyText: 'No tienes series favoritas',
              ),
            ],
          ),
        ),
        bottomNavigationBar: const CustomBottomNavigation(currentIndex: 2),
      ),
    );
  }
}

class _FavoritesGrid extends StatelessWidget {
  final List<Favorite> favorites;
  final String emptyText;

  const _FavoritesGrid({required this.favorites, required this.emptyText});

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.favorite_border, size: 60, color: Colors.grey),
              const SizedBox(height: 10),
              Text(emptyText, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 160,
        childAspectRatio: 0.52,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: favorites.length,
      itemBuilder: (context, index) =>
          _FavoriteItem(favorite: favorites[index]),
    );
  }
}

class _FavoriteItem extends ConsumerWidget {
  final Favorite favorite;

  const _FavoriteItem({required this.favorite});

  Future<void> _remove(BuildContext context, WidgetRef ref) async {
    final repository = ref.read(favoritesRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);

    try {
      await repository.toggleFavorite(favorite);
      messenger.showSnackBar(
        SnackBar(
          content: Text('"${favorite.title}" quitado de favoritos'),
          action: SnackBarAction(
            label: 'Deshacer',
            onPressed: () => repository.toggleFavorite(favorite),
          ),
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No se pudo quitar de favoritos')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textStyle = Theme.of(context).textTheme;
    final isMovie = favorite.mediaType == 'movie';
    final route = isMovie ? '/movie/${favorite.id}' : '/tv/${favorite.id}';

    return GestureDetector(
      onTap: () => context.push(route),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                // Póster
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      favorite.posterPath,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Etiqueta: Película o Serie
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isMovie ? 'Película' : 'Serie',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),

                // Botón para quitar de favoritos
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    tooltip: 'Quitar de favoritos',
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black45,
                    ),
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () => _remove(context, ref),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Text(
            favorite.title,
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
                favorite.voteAverage.toStringAsFixed(1),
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