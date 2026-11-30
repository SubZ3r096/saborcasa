import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/menu_item_entity.dart';

abstract class MenuRepository {
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItems();
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItemsByCategory(String category);
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItemsBySubcategory(String subcategory); // ← nuevo
  Future<Either<Failure, List<MenuItemEntity>>> searchMenuItems(String query);
}