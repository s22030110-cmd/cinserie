import 'package:cinserie/presentation/providers/auth/auth_provider.dart';
import 'package:cinserie/presentation/providers/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  Future<void> _confirmSignOut(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.logout),
        title: const Text('Cerrar sesión'),
        content: const Text('¿Seguro que quieres salir de Cinserie?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Salir'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await ref.read(authRepositoryProvider).signOut();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        );
    final isDarkMode = ref.watch(isDarkModeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          // Logo
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                colors: [colors.primary, colors.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.movie_filter, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Cinserie',
              style: titleStyle,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Buscar
          IconButton(
            tooltip: 'Buscar',
            onPressed: () => context.push('/search'),
            icon: const Icon(Icons.search),
          ),

          // Modo oscuro / claro
          IconButton(
            tooltip: isDarkMode ? 'Modo claro' : 'Modo oscuro',
            onPressed: () =>
                ref.read(isDarkModeProvider.notifier).state = !isDarkMode,
            icon: Icon(
              isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),

          // Cerrar sesión
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () => _confirmSignOut(context, ref),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
    );
  }
}