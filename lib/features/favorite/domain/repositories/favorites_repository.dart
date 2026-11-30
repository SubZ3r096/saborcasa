import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/favorite_entity.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, List<FavoriteEntity>>> getFavorites(String userId);
  Future<Either<Failure, void>> addFavorite(String userId, FavoriteEntity favorite);
  Future<Either<Failure, void>> removeFavorite(String userId, String favoriteId);
  Future<Either<Failure, bool>> isFavorite(String userId, String menuItemId);
}