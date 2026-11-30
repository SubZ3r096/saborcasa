import 'package:saborcasa/features/cart/domain/entities/cart_item_entity.dart';

class RemoveItemUseCase {
  List<CartItemEntity> call(List<CartItemEntity> items, String menuItemId) {
    return items.where((i) => i.productItem.id != menuItemId).toList();
  }
}