import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/favorite_model.dart';

abstract class FavoritesRemoteDataSource {
  Future<List<FavoriteModel>> getFavorites(String userId);
  Future<void> addFavorite(String userId, FavoriteModel favorite);
  Future<void> removeFavorite(String userId, String favoriteId);
  Future<bool> isFavorite(String userId, String menuItemId);
}

class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final FirebaseFirestore _db;

  FavoritesRemoteDataSourceImpl({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  CollectionReference _favoritesRef(String userId) =>
      _db.collection('users').doc(userId).collection('favorites');

  @override
  Future<List<FavoriteModel>> getFavorites(String userId) async {
    try {
      final snapshot = await _favoritesRef(userId).get();
      return snapshot.docs
          .map(
            (doc) => FavoriteModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();
    } catch (e) {
      throw ServerException(message: 'Error al cargar favoritos: $e');
    }
  }

  @override
  Future<void> addFavorite(String userId, FavoriteModel favorite) async {
    try {
      print('userId: $userId');
      print('path: users/$userId/favorites/${favorite.menuItemId}');
      print('data: ${favorite.toMap()}');
      await _favoritesRef(
        userId,
      ).doc(favorite.menuItemId).set(favorite.toMap());
      print('Guardado en Firestore');
    } catch (e) {
      print('Error Firestore: $e');
      throw ServerException(message: 'Error al agregar favorito: $e');
    }
  }

  @override
  Future<void> removeFavorite(String userId, String favoriteId) async {
    try {
      await _favoritesRef(userId).doc(favoriteId).delete();
    } catch (e) {
      throw ServerException(message: 'Error al eliminar favorito: $e');
    }
  }

  @override
  Future<bool> isFavorite(String userId, String menuItemId) async {
    try {
      final doc = await _favoritesRef(userId).doc(menuItemId).get();
      return doc.exists;
    } catch (e) {
      throw ServerException(message: 'Error al verificar favorito: $e');
    }
  }
}
