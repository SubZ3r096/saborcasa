import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/order_entity.dart';

class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({
    required super.name,
    required super.quantity,
    required super.price,
    required super.category,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      name: map['name'] ?? '',
      quantity: map['quantity'] ?? 1,
      price: (map['price'] as num).toDouble(),
      category: map['category'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'quantity': quantity,
    'price': price,
    'category': category,
  };
}

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.items,
    required super.subtotal,
    required super.tax,
    required super.shipping,
    required super.total,
    required super.status,
    required super.paymentMethod,
    required super.deliveryAddress,
    required super.createdAt,
  });

  factory OrderModel.fromFirestore(Map<String, dynamic> map, String id) {
    return OrderModel(
      id: id,
      items: (map['items'] as List<dynamic>)
          .map((i) => OrderItemModel.fromMap(i as Map<String, dynamic>))
          .toList(),
      subtotal: (map['subtotal'] as num).toDouble(),
      tax: (map['tax'] as num).toDouble(),
      shipping: (map['shipping'] as num).toDouble(),
      total: (map['total'] as num).toDouble(),
      status: map['status'] ?? 'pendiente',
      paymentMethod: map['paymentMethod'] ?? '',
      deliveryAddress: map['deliveryAddress'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
    'items': items
        .map((i) => OrderItemModel(
              name: i.name,
              quantity: i.quantity,
              price: i.price,
              category: i.category,
            ).toMap())
        .toList(),
    'subtotal': subtotal,
    'tax': tax,
    'shipping': shipping,
    'total': total,
    'status': status,
    'paymentMethod': paymentMethod,
    'deliveryAddress': deliveryAddress,
    'createdAt': FieldValue.serverTimestamp(),
  };
}