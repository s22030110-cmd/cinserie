import 'package:cinserie/domain/entities/favorite.dart';
import 'package:cinserie/presentation/providers/favorites/favorites_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteButton extends ConsumerWidget {
  final Favorite favorite;

  const FavoriteButton({super.key, required this.favorite});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(favorite.key));

    return IconButton(
      tooltip: 'Favorito',
      onPressed: () async {
        try {
          final added = await ref
              .read(favoritesRepositoryProvider)
              .toggleFavorite(favorite);

          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                added ? 'Agregado a favoritos' : 'Quitado de favoritos',
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        } catch (e) {
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No se pudo actualizar favoritos')),
          );
        }
      },
      icon: isFavorite.when(
        loading: () => const Icon(Icons.favorite_border),
        error: (error, stackTrace) => const Icon(Icons.favorite_border),
        data: (isFav) => isFav
            ? const Icon(Icons.favorite, color: Colors.red)
            : const Icon(Icons.favorite_border),
      ),
    );
  }
}