import '../../domain/entities/favorite_entity.dart';

class FavoriteModel extends FavoriteEntity {
  const FavoriteModel({
    required super.id,
    required super.menuItemId,
    required super.name,
    required super.description,
    required super.price,
    required super.category,
    required super.subcategory,
  });

  factory FavoriteModel.fromFirestore(Map<String, dynamic> map, String id) {
    return FavoriteModel(
      id: id,
      menuItemId: map['menuItemId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] as num).toDouble(),
      category: map['category'] ?? '',
      subcategory: map['subcategory'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'menuItemId': menuItemId,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'subcategory': subcategory,
    };
  }

  factory FavoriteModel.fromEntity(FavoriteEntity entity) {
    return FavoriteModel(
      id: entity.id,
      menuItemId: entity.menuItemId,
      name: entity.name,
      description: entity.description,
      price: entity.price,
      category: entity.category,
      subcategory: entity.subcategory,
    );
  }
}