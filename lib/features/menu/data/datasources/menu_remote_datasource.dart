import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/menu_item_model.dart';

abstract class MenuRemoteDataSource {
  Future<List<MenuItemModel>> getMenuItems();
  Future<List<MenuItemModel>> getMenuItemsByCategory(String category);
  Future<List<MenuItemModel>> getMenuItemsBySubcategory(String subcategory);
  Future<List<MenuItemModel>> searchMenuItems(String query);
}

class MenuRemoteDataSourceImpl implements MenuRemoteDataSource {
  final FirebaseFirestore _db;

  MenuRemoteDataSourceImpl({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  @override
  Future<List<MenuItemModel>> getMenuItems() async {
    try {
      final snapshot = await _db.collection('menu_items').get();
      return snapshot.docs
          .map((doc) => MenuItemModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw ServerException(message: 'Error al cargar el menú: $e');
    }
  }

  @override
  Future<List<MenuItemModel>> getMenuItemsByCategory(String category) async {
    try {
      final snapshot = await _db
          .collection('menu_items')
          .where('category', isEqualTo: category)
          .get();
      return snapshot.docs
          .map((doc) => MenuItemModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw ServerException(message: 'Error al filtrar categoría: $e');
    }
  }

  @override
  Future<List<MenuItemModel>> getMenuItemsBySubcategory(
    String subcategory,
  ) async {
    try {
      final snapshot = await _db
          .collection('menu_items')
          .where('subcategory', isEqualTo: subcategory)
          .get();
      return snapshot.docs
          .map((doc) => MenuItemModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw ServerException(message: 'Error al filtrar subcategoría: $e');
    }
  }

  @override
  Future<List<MenuItemModel>> searchMenuItems(String query) async {
    try {
      final all = await getMenuItems();
      final q = query.toLowerCase();
      return all
          .where(
            (item) =>
                item.name.toLowerCase().contains(q) ||
                item.description.toLowerCase().contains(q) ||
                item.category.toLowerCase().contains(q) ||
                item.subcategory.toLowerCase().contains(q),
          )
          .toList();
    } catch (e) {
      throw ServerException(message: 'Error en la búsqueda: $e');
    }
  }
}
