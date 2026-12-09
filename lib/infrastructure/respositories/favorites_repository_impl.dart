import 'package:cinserie/domain/entities/favorite.dart';
import 'package:cinserie/domain/repositories/favorites_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoritesRepositoryImpl extends FavoritesRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // users/{uid}/favorites
  CollectionReference<Map<String, dynamic>> get _favorites {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw Exception('No hay sesión iniciada');
    return _db.collection('users').doc(uid).collection('favorites');
  }

  Favorite _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Favorite(
      id: data['id'],
      mediaType: data['mediaType'] ?? 'movie',
      title: data['title'] ?? '',
      posterPath: data['posterPath'] ?? '',
      voteAverage: (data['voteAverage'] ?? 0).toDouble(),
      addedAt: (data['addedAt'] as Timestamp?)?.toDate(),
    );
  }

  @override
  Stream<List<Favorite>> watchFavorites() {
    if (_auth.currentUser == null) return Stream.value([]);

    return _favorites
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(_fromDoc).toList());
  }

  @override
  Stream<bool> watchIsFavorite(String key) {
    if (_auth.currentUser == null) return Stream.value(false);

    return _favorites.doc(key).snapshots().map((doc) => doc.exists);
  }

  @override
  Future<bool> toggleFavorite(Favorite favorite) async {
    final docRef = _favorites.doc(favorite.key);
    final snapshot = await docRef.get();

    if (snapshot.exists) {
      await docRef.delete();
      return false;
    }

    await docRef.set({
      'id': favorite.id,
      'mediaType': favorite.mediaType,
      'title': favorite.title,
      'posterPath': favorite.posterPath,
      'voteAverage': favorite.voteAverage,
      'addedAt': FieldValue.serverTimestamp(),
    });
    return true;
  }
}