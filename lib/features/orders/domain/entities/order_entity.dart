import 'package:equatable/equatable.dart';

class OrderItemEntity extends Equatable {
  final String name;
  final int quantity;
  final double price;
  final String category;

  const OrderItemEntity({
    required this.name,
    required this.quantity,
    required this.price,
    required this.category,
  });

  double get total => price * quantity;

  String get formattedTotal =>
      '₡${total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}';

  @override
  List<Object?> get props => [name, quantity, price, category];
}

class OrderEntity extends Equatable {
  final String id;
  final List<OrderItemEntity> items;
  final double subtotal;
  final double tax;
  final double shipping;
  final double total;
  final String status;
  final String paymentMethod;
  final String deliveryAddress;
  final DateTime createdAt;

  const OrderEntity({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.shipping,
    required this.total,
    required this.status,
    required this.paymentMethod,
    required this.deliveryAddress,
    required this.createdAt,
  });

  String get formattedTotal =>
      '₡${total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}';

  String get formattedDate {
    return '${createdAt.day}/${createdAt.month}/${createdAt.year} ${createdAt.hour}:${createdAt.minute.toString().padLeft(2, '0')}';
  }

  @override
  List<Object?> get props => [id, createdAt];
}
