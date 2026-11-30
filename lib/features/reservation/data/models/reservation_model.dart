import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/reservation_entity.dart';

class ReservationItemModel extends ReservationItemEntity {
  const ReservationItemModel({
    required super.menuItemId,
    required super.name,
    required super.price,
    required super.category,
    required super.quantity,
  });

  factory ReservationItemModel.fromMap(Map<String, dynamic> map) {
    return ReservationItemModel(
      menuItemId: map['menuItemId'] ?? '',
      name: map['name'] ?? '',
      price: (map['price'] as num).toDouble(),
      category: map['category'] ?? '',
      quantity: map['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() => {
    'menuItemId': menuItemId,
    'name': name,
    'price': price,
    'category': category,
    'quantity': quantity,
  };
}

class PersonOrderModel extends PersonOrderEntity {
  const PersonOrderModel({required super.personNumber, required super.items});

  factory PersonOrderModel.fromMap(Map<String, dynamic> map) {
    return PersonOrderModel(
      personNumber: map['personNumber'] ?? 1,
      items: (map['items'] as List<dynamic>)
          .map((i) => ReservationItemModel.fromMap(i as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() => {
    'personNumber': personNumber,
    'items': items
        .map(
          (i) => ReservationItemModel(
            menuItemId: i.menuItemId,
            name: i.name,
            price: i.price,
            category: i.category,
            quantity: i.quantity,
          ).toMap(),
        )
        .toList(),
  };
}

class ReservationModel extends ReservationEntity {
  const ReservationModel({
    required super.id,
    required super.date,
    required super.time,
    required super.tableNumber,
    required super.guests,
    required super.personOrders,
    required super.total,
    required super.status,
    required super.createdAt,
  });

  factory ReservationModel.fromFirestore(Map<String, dynamic> map, String id) {
    return ReservationModel(
      id: id,
      date: (map['date'] as Timestamp).toDate(),
      time: map['time'] ?? '',
      tableNumber: map['tableNumber'] ?? 1,
      guests: map['guests'] ?? 1,
      personOrders: (map['personOrders'] as List<dynamic>)
          .map((p) => PersonOrderModel.fromMap(p as Map<String, dynamic>))
          .toList(),
      total: (map['total'] as num).toDouble(),
      status: map['status'] ?? 'pendiente',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
    'date': Timestamp.fromDate(date),
    'time': time,
    'tableNumber': tableNumber,
    'guests': guests,
    'personOrders': personOrders
        .map(
          (p) => PersonOrderModel(
            personNumber: p.personNumber,
            items: p.items,
          ).toMap(),
        )
        .toList(),
    'total': total,
    'status': status,
    'createdAt': FieldValue.serverTimestamp(),
  };
}
