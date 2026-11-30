import 'package:saborcasa/features/cart/domain/entities/cart_item_entity.dart';

class UpdateQuantityUseCase {
  List<CartItemEntity> call(
      List<CartItemEntity> items, String menuItemId, int delta) {
    return items.map((item) {
      if (item.productItem.id == menuItemId) {
        final newQty = item.quantity + delta;
        if (newQty <= 0) return null;
        return item.copyWith(quantity: newQty);
      }
      return item;
    }).whereType<CartItemEntity>().toList();
  }
}