import 'package:equatable/equatable.dart';
import 'package:saborcasa/features/menu/domain/entities/menu_item_entity.dart';

abstract class ReservationEvent extends Equatable {
  const ReservationEvent();
  @override
  List<Object?> get props => [];
}

class SetReservationConfig extends ReservationEvent {
  final DateTime date;
  final String time;
  final int tableNumber;
  final int guests;
  const SetReservationConfig({
    required this.date,
    required this.time,
    required this.tableNumber,
    required this.guests,
  });
  @override
  List<Object?> get props => [date, time, tableNumber, guests];
}

class AddItemToPerson extends ReservationEvent {
  final int personNumber;
  final MenuItemEntity item;
  const AddItemToPerson({required this.personNumber, required this.item});
  @override
  List<Object?> get props => [personNumber, item];
}

class RemoveItemFromPerson extends ReservationEvent {
  final int personNumber;
  final String menuItemId;
  const RemoveItemFromPerson({
    required this.personNumber,
    required this.menuItemId,
  });
  @override
  List<Object?> get props => [personNumber, menuItemId];
}

class IncrementPersonItem extends ReservationEvent {
  final int personNumber;
  final String menuItemId;
  const IncrementPersonItem({
    required this.personNumber,
    required this.menuItemId,
  });
  @override
  List<Object?> get props => [personNumber, menuItemId];
}

class DecrementPersonItem extends ReservationEvent {
  final int personNumber;
  final String menuItemId;
  const DecrementPersonItem({
    required this.personNumber,
    required this.menuItemId,
  });
  @override
  List<Object?> get props => [personNumber, menuItemId];
}

class SaveReservation extends ReservationEvent {
  final String userId;
  const SaveReservation({required this.userId});
  @override
  List<Object?> get props => [userId];
}

class ClearReservation extends ReservationEvent {}

class LoadReservations extends ReservationEvent {
  final String userId;
  const LoadReservations(this.userId);
  @override
  List<Object?> get props => [userId];
}

class CheckAvailability extends ReservationEvent {
  final DateTime date;
  final int tableNumber;
  final String time;
  const CheckAvailability(this.date, {required this.tableNumber, required this.time});
  @override
  List<Object?> get props => [date, tableNumber, time];
}