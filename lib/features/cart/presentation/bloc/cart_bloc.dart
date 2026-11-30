import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/features/cart/domain/entities/cart_entity.dart';
import 'package:saborcasa/features/cart/domain/usecases/add_item_usecase.dart';
import 'package:saborcasa/features/cart/domain/usecases/remove_item_usecase.dart';
import 'package:saborcasa/features/cart/domain/usecases/update_quantity_usecase.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final AddItemUseCase addItemUseCase;
  final RemoveItemUseCase removeItemUseCase;
  final UpdateQuantityUseCase updateQuantityUseCase;

  CartBloc({
    required this.addItemUseCase,
    required this.removeItemUseCase,
    required this.updateQuantityUseCase,
  }) : super(const CartState()) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<IncrementQuantity>(_onIncrementQuantity);
    on<DecrementQuantity>(_onDecrementQuantity);
    on<UpdateDeliveryAddress>(_onUpdateDeliveryAddress);
    on<ClearCart>(_onClearCart);
  }

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    final items = List.of(state.cart.items);
    final idx = items.indexWhere((i) => i.productItem.id == event.menuItem.id);
    if (idx != -1) {
      items[idx] = items[idx].copyWith(quantity: items[idx].quantity + 1);
    } else {
      final newItem = addItemUseCase(items, event.menuItem);
      items.add(newItem);
    }
    emit(state.copyWith(cart: CartEntity(items: items)));
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    final items = removeItemUseCase(state.cart.items, event.menuItemId);
    emit(state.copyWith(cart: CartEntity(items: items)));
  }

  void _onIncrementQuantity(IncrementQuantity event, Emitter<CartState> emit) {
    final items = updateQuantityUseCase(state.cart.items, event.menuItemId, 1);
    emit(state.copyWith(cart: CartEntity(items: items)));
  }

  void _onDecrementQuantity(DecrementQuantity event, Emitter<CartState> emit) {
    final items = updateQuantityUseCase(state.cart.items, event.menuItemId, -1);
    emit(state.copyWith(cart: CartEntity(items: items)));
  }

  void _onUpdateDeliveryAddress(
      UpdateDeliveryAddress event, Emitter<CartState> emit) {
    emit(state.copyWith(deliveryAddress: event.address));
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    emit(const CartState());
  }
}