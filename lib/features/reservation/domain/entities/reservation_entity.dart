import 'package:equatable/equatable.dart';

class ReservationItemEntity extends Equatable {
  final String menuItemId;
  final String name;
  final double price;
  final String category;
  final int quantity;

  const ReservationItemEntity({
    required this.menuItemId,
    required this.name,
    required this.price,
    required this.category,
    required this.quantity,
  });

  double get total => price * quantity;

  String get formattedTotal =>
      '₡${total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}';

  ReservationItemEntity copyWith({int? quantity}) => ReservationItemEntity(
    menuItemId: menuItemId,
    name: name,
    price: price,
    category: category,
    quantity: quantity ?? this.quantity,
  );

  @override
  List<Object?> get props => [menuItemId, quantity];
}

class PersonOrderEntity extends Equatable {
  final int personNumber;
  final List<ReservationItemEntity> items;

  const PersonOrderEntity({required this.personNumber, required this.items});

  double get total => items.fold(0, (s, i) => s + i.total);

  @override
  List<Object?> get props => [personNumber, items];
}

class ReservationEntity extends Equatable {
  final String id;
  final DateTime date;
  final String time;
  final int tableNumber;
  final int guests;
  final List<PersonOrderEntity> personOrders;
  final double total;
  final String status;
  final DateTime createdAt;

  const ReservationEntity({
    required this.id,
    required this.date,
    required this.time,
    required this.tableNumber,
    required this.guests,
    required this.personOrders,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  String get formattedTotal =>
      '₡${total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}';

  String get formattedDate => '${date.day}/${date.month}/${date.year}';

  String get formattedCreatedAt =>
      '${createdAt.day}/${createdAt.month}/${createdAt.year} ${createdAt.hour}:${createdAt.minute.toString().padLeft(2, '0')}';

  @override
  List<Object?> get props => [id, createdAt];
}
