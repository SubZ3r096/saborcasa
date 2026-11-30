import 'package:equatable/equatable.dart';
import 'package:saborcasa/features/menu/domain/entities/menu_item_entity.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object?> get props => [];
}

class AddToCart extends CartEvent {
  final MenuItemEntity menuItem;
  const AddToCart(this.menuItem);
  @override
  List<Object?> get props => [menuItem];
}

class RemoveFromCart extends CartEvent {
  final String menuItemId;
  const RemoveFromCart(this.menuItemId);
  @override
  List<Object?> get props => [menuItemId];
}

class IncrementQuantity extends CartEvent {
  final String menuItemId;
  const IncrementQuantity(this.menuItemId);
  @override
  List<Object?> get props => [menuItemId];
}

class DecrementQuantity extends CartEvent {
  final String menuItemId;
  const DecrementQuantity(this.menuItemId);
  @override
  List<Object?> get props => [menuItemId];
}

class UpdateDeliveryAddress extends CartEvent {
  final String address;
  const UpdateDeliveryAddress(this.address);
  @override
  List<Object?> get props => [address];
}

class ClearCart extends CartEvent {}