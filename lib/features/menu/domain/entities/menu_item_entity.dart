import 'package:equatable/equatable.dart';

class MenuItemEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String subcategory; 
  final bool isFavorite;

  const MenuItemEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.subcategory,
    this.isFavorite = false,
  });

  String get formattedPrice => '₡${price.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+$)'),
        (m) => '${m[1]},',
      )}';

  MenuItemEntity copyWith({bool? isFavorite}) {
    return MenuItemEntity(
      id: id,
      name: name,
      description: description,
      price: price,
      category: category,
      subcategory: subcategory,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [id, name, description, price, category, subcategory, isFavorite];
}