import 'package:cinserie/domain/entities/comment.dart';
import 'package:cinserie/presentation/providers/auth/auth_provider.dart';
import 'package:cinserie/presentation/providers/comments/comments_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CommentsSection extends ConsumerStatefulWidget {
  final String mediaKey; // 'movie_550' o 'tv_1399'

  const CommentsSection({super.key, required this.mediaKey});

  @override
  ConsumerState<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends ConsumerState<CommentsSection> {
  final _controller = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() => _sending = true);
    try {
      await ref.read(commentsRepositoryProvider).addComment(widget.mediaKey, text);
      _controller.clear();
      if (mounted) FocusScope.of(context).unfocus();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo enviar el comentario')),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _delete(String commentId) async {
    try {
      await ref
          .read(commentsRepositoryProvider)
          .deleteComment(widget.mediaKey, commentId);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo borrar el comentario')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final comments = ref.watch(commentsProvider(widget.mediaKey));
    final myUserId = ref.watch(authRepositoryProvider).userId;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Comentarios', style: textStyle.titleLarge),
          const SizedBox(height: 10),

          // Caja para escribir
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  maxLength: 500,
                  minLines: 1,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Escribe un comentario...',
                    border: OutlineInputBorder(),
                    counterText: '',
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _sending ? null : _send,
                icon: _sending
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Lista de comentarios
          comments.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            error: (error, stackTrace) => const Padding(
              padding: EdgeInsets.all(10),
              child: Text('No se pudieron cargar los comentarios'),
            ),
            data: (list) {
              if (list.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Text('Aún no hay comentarios. ¡Sé el primero!'),
                );
              }
              return Column(
                children: list
                    .map((comment) => _CommentTile(
                          comment: comment,
                          isMine: comment.userId == myUserId,
                          onDelete: () => _delete(comment.id),
                        ))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  final Comment comment;
  final bool isMine;
  final VoidCallback onDelete;

  const _CommentTile({
    required this.comment,
    required this.isMine,
    required this.onDelete,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return 'Ahora';
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final initial =
        comment.userName.isNotEmpty ? comment.userName[0].toUpperCase() : '?';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(child: Text(initial)),
      title: Row(
        children: [
          Flexible(
            child: Text(
              comment.userName,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Text(_formatDate(comment.createdAt), style: textStyle.bodySmall),
        ],
      ),
      subtitle: Text(comment.text),
      trailing: isMine
          ? IconButton(
              tooltip: 'Borrar',
              icon: const Icon(Icons.delete_outline),
              onPressed: onDelete,
            )
          : null,
    );
  }
}