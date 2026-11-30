import 'package:equatable/equatable.dart';
import '../../domain/entities/reservation_entity.dart';

class ReservationState extends Equatable {
  final DateTime? date;
  final String time;
  final int tableNumber;
  final int guests;
  final List<PersonOrderEntity> personOrders;
  final List<ReservationEntity> reservations;
  final bool isSaving;
  final bool saved;
  final String? error;
  final List<int> occupiedTables;
  final List<String> occupiedTimes;
  final bool isLoadingAvailability;

  const ReservationState({
    this.date,
    this.time = '9am',
    this.tableNumber = 1,
    this.guests = 1,
    this.personOrders = const [],
    this.reservations = const [],
    this.isSaving = false,
    this.saved = false,
    this.error,
    this.occupiedTables = const [],
    this.occupiedTimes = const [],
    this.isLoadingAvailability = false,
  });

  double get total => personOrders.fold(0, (s, p) => s + p.total);

  String get formattedTotal =>
      '₡${total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}';

  List<ReservationItemEntity> itemsForPerson(int personNumber) {
    final order = personOrders.where((p) => p.personNumber == personNumber);
    return order.isEmpty ? [] : order.first.items;
  }

  ReservationState copyWith({
    DateTime? date,
    String? time,
    int? tableNumber,
    int? guests,
    List<PersonOrderEntity>? personOrders,
    List<ReservationEntity>? reservations,
    bool? isSaving,
    bool? saved,
    String? error,
    List<int>? occupiedTables,
    List<String>? occupiedTimes,
    bool? isLoadingAvailability,

  }) => ReservationState(
    date: date ?? this.date,
    time: time ?? this.time,
    tableNumber: tableNumber ?? this.tableNumber,
    guests: guests ?? this.guests,
    personOrders: personOrders ?? this.personOrders,
    reservations: reservations ?? this.reservations,
    isSaving: isSaving ?? this.isSaving,
    saved: saved ?? this.saved,
    error: error,
    occupiedTables: occupiedTables ?? this.occupiedTables,
    occupiedTimes: occupiedTimes ?? this.occupiedTimes,
    isLoadingAvailability: isLoadingAvailability ?? this.isLoadingAvailability,
  );

  @override
  List<Object?> get props => [
    date,
    time,
    tableNumber,
    guests,
    personOrders,
    reservations,
    isSaving,
    saved,
    error,
    occupiedTables,
    occupiedTimes,
    isLoadingAvailability,
  ];
}
