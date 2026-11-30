import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/menu_item_entity.dart';
import '../../domain/repositories/menu_repository.dart';
import '../datasources/menu_remote_datasource.dart';

class MenuRepositoryImpl implements MenuRepository {
  final MenuRemoteDataSource remoteDataSource;
  const MenuRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItems() async {
    try {
      final items = await remoteDataSource.getMenuItems();
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItemsByCategory(
    String category,
  ) async {
    try {
      final items = await remoteDataSource.getMenuItemsByCategory(category);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItemsBySubcategory(
    String subcategory,
  ) async {
    try {
      final items = await remoteDataSource.getMenuItemsBySubcategory(
        subcategory,
      );
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<MenuItemEntity>>> searchMenuItems(
    String query,
  ) async {
    try {
      final items = await remoteDataSource.searchMenuItems(query);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}
