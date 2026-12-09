import 'package:cinserie/domain/entities/comment.dart';

abstract class CommentsRepository {
  Stream<List<Comment>> watchComments(String mediaKey);

  Future<void> addComment(String mediaKey, String text);

  Future<void> deleteComment(String mediaKey, String commentId);
}