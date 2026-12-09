import 'package:cinserie/domain/entities/comment.dart';
import 'package:cinserie/domain/repositories/comments_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CommentsRepositoryImpl extends CommentsRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // media/{movie_550}/comments
  CollectionReference<Map<String, dynamic>> _comments(String mediaKey) =>
      _db.collection('media').doc(mediaKey).collection('comments');

  @override
  Stream<List<Comment>> watchComments(String mediaKey) {
    return _comments(mediaKey)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
              final data = doc.data();
              return Comment(
                id: doc.id,
                userId: data['userId'] ?? '',
                userName: data['userName'] ?? 'Usuario',
                text: data['text'] ?? '',
                createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
              );
            }).toList());
  }

  @override
  Future<void> addComment(String mediaKey, String text) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('No hay sesión iniciada');

    await _comments(mediaKey).add({
      'userId': user.uid,
      'userName': user.displayName ?? user.email ?? 'Usuario',
      'text': text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> deleteComment(String mediaKey, String commentId) {
    return _comments(mediaKey).doc(commentId).delete();
  }
}