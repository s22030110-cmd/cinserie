import 'dart:async';

import 'package:cinserie/domain/entities/movie.dart';
import 'package:cinserie/domain/entities/person.dart';
import 'package:cinserie/domain/entities/tv_show.dart';
import 'package:cinserie/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends ConsumerStatefulWidget {
  static const name = 'search-screen';

  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String _query = '';

  // Espera medio segundo después de la última tecla antes de buscar
  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() => _query = value.trim());
    });
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    setState(() => _query = '');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: _onQueryChanged,
            onSubmitted: (value) {
              _debounce?.cancel();
              setState(() => _query = value.trim());
            },
            decoration: const InputDecoration(
              hintText: 'Buscar películas, series o actores',
              border: InputBorder.none,
            ),
          ),
          actions: [
            if (_query.isNotEmpty)
              IconButton(icon: const Icon(Icons.clear), onPressed: _clear),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.movie_outlined), text: 'Películas'),
              Tab(icon: Icon(Icons.tv), text: 'Series'),
              Tab(icon: Icon(Icons.person_outline), text: 'Actores'),
            ],
          ),
        ),
        body: _query.isEmpty
            ? const _Message(
                icon: Icons.search,
                text: 'Escribe el nombre de una película, serie o actor',
              )
            : TabBarView(
                children: [
                  _MovieResults(query: _query),
                  _TvResults(query: _query),
                  _PeopleResults(query: _query),
                ],
              ),
      ),
    );
  }
}

//* ---------------- Películas ----------------

class _MovieResults extends ConsumerWidget {
  final String query;

  const _MovieResults({required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(searchMoviesProvider(query));

    return results.when(
      loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      error: (error, stackTrace) => const _Message(
        icon: Icons.wifi_off,
        text: 'Ocurrió un error al buscar',
      ),
      data: (movies) {
        if (movies.isEmpty) {
          return _Message(
            icon: Icons.movie_outlined,
            text: 'No se encontraron películas para "$query"',
          );
        }
        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) => _MovieItem(movie: movies[index]),
        );
      },
    );
  }
}

class _MovieItem extends StatelessWidget {
  final Movie movie;

  const _MovieItem({required this.movie});

  @override
  Widget build(BuildContext context) {
    return _ResultItem(
      imageUrl: movie.posterPath,
      title: movie.title,
      subtitle: movie.releaseDate.year.toString(),
      rating: movie.voteAverage,
      overview: movie.overview,
      onTap: () => context.push('/movie/${movie.id}'),
    );
  }
}

//* ---------------- Series ----------------

class _TvResults extends ConsumerWidget {
  final String query;

  const _TvResults({required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(searchTvShowsProvider(query));

    return results.when(
      loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      error: (error, stackTrace) => const _Message(
        icon: Icons.wifi_off,
        text: 'Ocurrió un error al buscar',
      ),
      data: (shows) {
        if (shows.isEmpty) {
          return _Message(
            icon: Icons.tv,
            text: 'No se encontraron series para "$query"',
          );
        }
        return ListView.builder(
          itemCount: shows.length,
          itemBuilder: (context, index) => _TvItem(show: shows[index]),
        );
      },
    );
  }
}

class _TvItem extends StatelessWidget {
  final TvShow show;

  const _TvItem({required this.show});

  @override
  Widget build(BuildContext context) {
    return _ResultItem(
      imageUrl: show.posterPath,
      title: show.name,
      subtitle: show.firstAirDate?.year.toString() ?? 'Sin fecha',
      rating: show.voteAverage,
      overview: show.overview,
      onTap: () => context.push('/tv/${show.id}'),
    );
  }
}

//* ---------------- Actores ----------------

class _PeopleResults extends ConsumerWidget {
  final String query;

  const _PeopleResults({required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(searchPeopleProvider(query));

    return results.when(
      loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      error: (error, stackTrace) => const _Message(
        icon: Icons.wifi_off,
        text: 'Ocurrió un error al buscar',
      ),
      data: (people) {
        if (people.isEmpty) {
          return _Message(
            icon: Icons.person_outline,
            text: 'No se encontraron actores para "$query"',
          );
        }
        return ListView.separated(
          itemCount: people.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) => _PersonItem(person: people[index]),
        );
      },
    );
  }
}

class _PersonItem extends StatelessWidget {
  final Person person;

  const _PersonItem({required this.person});

  String _department(String department) {
    switch (department) {
      case 'Acting':
        return 'Actuación';
      case 'Directing':
        return 'Dirección';
      case 'Writing':
        return 'Guion';
      case 'Production':
        return 'Producción';
      default:
        return department;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final hasKnownFor =
        person.knownForMovies.isNotEmpty || person.knownForShows.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 35,
                backgroundImage: NetworkImage(person.profilePath),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(person.name, style: textStyle.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      _department(person.knownForDepartment),
                      style: textStyle.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (hasKnownFor) ...[
            const SizedBox(height: 10),
            Text('Conocido por:', style: textStyle.labelLarge),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                ...person.knownForMovies.map(
                  (movie) => ActionChip(
                    avatar: const Icon(Icons.movie_outlined, size: 16),
                    label: Text(movie.title),
                    onPressed: () => context.push('/movie/${movie.id}'),
                  ),
                ),
                ...person.knownForShows.map(
                  (show) => ActionChip(
                    avatar: const Icon(Icons.tv, size: 16),
                    label: Text(show.name),
                    onPressed: () => context.push('/tv/${show.id}'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

//* ---------------- Widgets compartidos ----------------

class _ResultItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final double rating;
  final String overview;
  final VoidCallback onTap;

  const _ResultItem({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.overview,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                imageUrl,
                width: 70,
                height: 105,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textStyle.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(subtitle, style: textStyle.bodySmall),
                      const SizedBox(width: 10),
                      Icon(Icons.star_half_outlined,
                          size: 16, color: Colors.yellow.shade800),
                      const SizedBox(width: 2),
                      Text(
                        rating.toStringAsFixed(1),
                        style: textStyle.bodySmall
                            ?.copyWith(color: Colors.yellow.shade800),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    overview.isNotEmpty ? overview : 'Sin descripción disponible.',
                    style: textStyle.bodySmall,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Message({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 60, color: Colors.grey),
            const SizedBox(height: 10),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}