import 'package:equatable/equatable.dart';
import 'package:saborcasa/features/cart/domain/entities/cart_entity.dart';

class CartState extends Equatable {
  final CartEntity cart;
  final String deliveryAddress;

  const CartState({
    this.cart = const CartEntity(),
    this.deliveryAddress = '',
  });

  CartState copyWith({CartEntity? cart, String? deliveryAddress}) {
    return CartState(
      cart: cart ?? this.cart,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
    );
  }

  @override
  List<Object?> get props => [cart, deliveryAddress];
}