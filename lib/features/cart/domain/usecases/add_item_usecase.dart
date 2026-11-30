import 'package:saborcasa/features/cart/domain/entities/cart_item_entity.dart';
import 'package:saborcasa/features/menu/domain/entities/menu_item_entity.dart';

class AddItemUseCase {
  CartItemEntity call(List<CartItemEntity> items, MenuItemEntity menuItem) {
    final idx = items.indexWhere((i) => i.productItem.id == menuItem.id);
    if (idx != -1) {
      return items[idx].copyWith(quantity: items[idx].quantity + 1);
    }
    return CartItemEntity(productItem: menuItem);
  }
}