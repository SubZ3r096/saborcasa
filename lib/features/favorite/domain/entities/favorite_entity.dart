import 'package:equatable/equatable.dart';

class FavoriteEntity extends Equatable {
  final String id;
  final String menuItemId;
  final String name;
  final String description;
  final double price;
  final String category;
  final String subcategory;

  const FavoriteEntity({
    required this.id,
    required this.menuItemId,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.subcategory,
  });

  String get formattedPrice => '₡${price.toStringAsFixed(0)}';

  @override
  List<Object?> get props => [id, menuItemId];
}