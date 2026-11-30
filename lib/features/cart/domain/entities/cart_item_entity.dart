import 'package:equatable/equatable.dart';
import '../../../menu/domain/entities/menu_item_entity.dart';

class CartItemEntity extends Equatable {
  final MenuItemEntity productItem;
  final int quantity;

  const CartItemEntity({
    required this.productItem,
    this.quantity = 1,
  });

  double get total => productItem.price * quantity;

  String get formattedTotal => '₡${total.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+$)'),
        (m) => '${m[1]},',
      )}';

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(
      productItem: productItem,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [productItem, quantity];
}