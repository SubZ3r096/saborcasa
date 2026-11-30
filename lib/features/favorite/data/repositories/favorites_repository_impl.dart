import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_remote_datasource.dart';
import '../models/favorite_model.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDataSource remoteDataSource;
  const FavoritesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<FavoriteEntity>>> getFavorites(
    String userId,
  ) async {
    try {
      final items = await remoteDataSource.getFavorites(userId);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, void>> addFavorite(
    String userId,
    FavoriteEntity favorite,
  ) async {
    try {
      await remoteDataSource.addFavorite(
        userId,
        FavoriteModel.fromEntity(favorite),
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, void>> removeFavorite(
    String userId,
    String favoriteId,
  ) async {
    try {
      await remoteDataSource.removeFavorite(userId, favoriteId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite(
    String userId,
    String menuItemId,
  ) async {
    try {
      final result = await remoteDataSource.isFavorite(userId, menuItemId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}
