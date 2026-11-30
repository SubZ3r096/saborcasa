import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/favorite_entity.dart';
import '../repositories/favorites_repository.dart';

class GetFavoritesUseCase {
  final FavoritesRepository repository;
  const GetFavoritesUseCase(this.repository);

  Future<Either<Failure, List<FavoriteEntity>>> call(String userId) {
    return repository.getFavorites(userId);
  }
}