import 'package:cinserie/domain/entities/comment.dart';
import 'package:cinserie/domain/repositories/comments_repository.dart';
import 'package:cinserie/infrastructure/respositories/comments_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final commentsRepositoryProvider = Provider<CommentsRepository>((ref) {
  return CommentsRepositoryImpl();
});

// Comentarios de una película/serie. key = 'movie_550' o 'tv_1399'
final commentsProvider =
    StreamProvider.family<List<Comment>, String>((ref, mediaKey) {
  return ref.watch(commentsRepositoryProvider).watchComments(mediaKey);
});