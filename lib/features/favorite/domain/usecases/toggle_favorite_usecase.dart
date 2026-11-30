import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/favorite_entity.dart';
import '../repositories/favorites_repository.dart';

class ToggleFavoriteUseCase {
  final FavoritesRepository repository;
  const ToggleFavoriteUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required String userId,
    required FavoriteEntity favorite,
    required bool isCurrentlyFavorite,
  }) async {
    print('usecase toggle - isCurrentlyFavorite: $isCurrentlyFavorite');
    if (isCurrentlyFavorite) {
      return repository.removeFavorite(userId, favorite.id);
    } else {
      return repository.addFavorite(userId, favorite);
    }
  }
}
