import 'package:flutter/material.dart';

class TmdbAttribution extends StatelessWidget {
  const TmdbAttribution({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
      child: Column(
        children: [
          const Divider(),
          const SizedBox(height: 10),
          Icon(Icons.movie_filter, color: colors.primary),
          const SizedBox(height: 6),
          Text(
            'Cinserie',
            style: textStyle.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Este producto usa la API de TMDB pero no está avalado ni certificado por TMDB.',
            textAlign: TextAlign.center,
            style: textStyle.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            'Datos e imágenes: themoviedb.org',
            style: textStyle.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}