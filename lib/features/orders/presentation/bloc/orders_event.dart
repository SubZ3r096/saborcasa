import 'package:equatable/equatable.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();
  @override
  List<Object?> get props => [];
}

class LoadOrders extends OrdersEvent {
  final String userId;
  const LoadOrders(this.userId);
  @override
  List<Object?> get props => [userId];
}

class SaveOrder extends OrdersEvent {
  final String userId;
  final OrderEntity order;
  const SaveOrder({required this.userId, required this.order});
  @override
  List<Object?> get props => [userId, order];
}

class SearchOrders extends OrdersEvent {
  final String query;
  const SearchOrders(this.query);
  @override
  List<Object?> get props => [query];
}
