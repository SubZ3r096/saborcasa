import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/features/reservation/data/datasources/reservation_remote_datasource.dart';
import 'package:saborcasa/features/reservation/domain/entities/reservation_entity.dart';
import '../../domain/usecases/save_reservation_usecase.dart';
import '../../domain/usecases/get_reservations_usecase.dart';
import 'reservation_event.dart';
import 'reservation_state.dart';

class ReservationBloc extends Bloc<ReservationEvent, ReservationState> {
  final SaveReservationUseCase saveReservationUseCase;
  final GetReservationsUseCase getReservationsUseCase;
  final ReservationRemoteDataSource remoteDataSource;

  final List<String> _times = List.generate(29, (i) {
    final totalMinutes = 9 * 60 + i * 30;
    final hour = totalMinutes ~/ 60;
    final minute = totalMinutes % 60;
    final period = hour < 12 ? 'am' : 'pm';
    final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final minuteStr = minute == 0 ? '' : ':30';
    return '$displayHour$minuteStr$period';
  });

  ReservationBloc({
    required this.saveReservationUseCase,
    required this.getReservationsUseCase,
    required this.remoteDataSource,
  }) : super(const ReservationState()) {
    on<SetReservationConfig>(_onSetConfig);
    on<AddItemToPerson>(_onAddItem);
    on<RemoveItemFromPerson>(_onRemoveItem);
    on<IncrementPersonItem>(_onIncrement);
    on<DecrementPersonItem>(_onDecrement);
    on<SaveReservation>(_onSave);
    on<ClearReservation>(_onClear);
    on<LoadReservations>(_onLoad);
    on<CheckAvailability>(_onCheckAvailability);
    print('ReservationBloc creado'); 
  }

  void _onSetConfig(
    SetReservationConfig event,
    Emitter<ReservationState> emit,
  ) {
    final orders = List.generate(
      event.guests,
      (i) => PersonOrderEntity(personNumber: i + 1, items: const []),
    );
    emit(
      state.copyWith(
        date: event.date,
        time: event.time,
        tableNumber: event.tableNumber,
        guests: event.guests,
        personOrders: orders,
        saved: false,
      ),
    );
  }

  void _onAddItem(AddItemToPerson event, Emitter<ReservationState> emit) {
    final orders = state.personOrders.map((p) {
      if (p.personNumber != event.personNumber) return p;
      final items = List.of(p.items);
      final idx = items.indexWhere((i) => i.menuItemId == event.item.id);
      if (idx != -1) {
        items[idx] = items[idx].copyWith(quantity: items[idx].quantity + 1);
      } else {
        items.add(
          ReservationItemEntity(
            menuItemId: event.item.id,
            name: event.item.name,
            price: event.item.price,
            category: event.item.category,
            quantity: 1,
          ),
        );
      }
      return PersonOrderEntity(personNumber: p.personNumber, items: items);
    }).toList();
    emit(state.copyWith(personOrders: orders));
  }

  void _onRemoveItem(
    RemoveItemFromPerson event,
    Emitter<ReservationState> emit,
  ) {
    final orders = state.personOrders.map((p) {
      if (p.personNumber != event.personNumber) return p;
      final items = p.items
          .where((i) => i.menuItemId != event.menuItemId)
          .toList();
      return PersonOrderEntity(personNumber: p.personNumber, items: items);
    }).toList();
    emit(state.copyWith(personOrders: orders));
  }

  void _onIncrement(IncrementPersonItem event, Emitter<ReservationState> emit) {
    final orders = state.personOrders.map((p) {
      if (p.personNumber != event.personNumber) return p;
      final items = p.items.map((i) {
        if (i.menuItemId == event.menuItemId) {
          return i.copyWith(quantity: i.quantity + 1);
        }
        return i;
      }).toList();
      return PersonOrderEntity(personNumber: p.personNumber, items: items);
    }).toList();
    emit(state.copyWith(personOrders: orders));
  }

  void _onDecrement(DecrementPersonItem event, Emitter<ReservationState> emit) {
    final orders = state.personOrders.map((p) {
      if (p.personNumber != event.personNumber) return p;
      final items = p.items.map((i) {
        if (i.menuItemId == event.menuItemId && i.quantity > 1) {
          return i.copyWith(quantity: i.quantity - 1);
        }
        return i;
      }).toList();
      return PersonOrderEntity(personNumber: p.personNumber, items: items);
    }).toList();
    emit(state.copyWith(personOrders: orders));
  }

  Future<void> _onSave(
    SaveReservation event,
    Emitter<ReservationState> emit,
  ) async {
    emit(state.copyWith(isSaving: true));
    final reservation = ReservationEntity(
      id: '',
      date: state.date ?? DateTime.now(),
      time: state.time,
      tableNumber: state.tableNumber,
      guests: state.guests,
      personOrders: state.personOrders,
      total: state.total,
      status: 'pendiente',
      createdAt: DateTime.now(),
    );
    final result = await saveReservationUseCase(event.userId, reservation);
    result.fold(
      (failure) =>
          emit(state.copyWith(isSaving: false, error: failure.message)),
      (_) => emit(state.copyWith(isSaving: false, saved: true)),
    );
  }

  void _onClear(ClearReservation event, Emitter<ReservationState> emit) {
    emit(const ReservationState());
  }

  Future<void> _onLoad(
    LoadReservations event,
    Emitter<ReservationState> emit,
  ) async {
    final result = await getReservationsUseCase(event.userId);
    result.fold(
      (failure) => emit(state.copyWith(error: failure.message)),
      (reservations) => emit(state.copyWith(reservations: reservations)),
    );
  }

  Future<void> _onCheckAvailability(
    CheckAvailability event,
    Emitter<ReservationState> emit,
  ) async {
    print(' _onCheckAvailability llamado - fecha: ${event.date} mesa: ${event.tableNumber}');
    emit(state.copyWith(isLoadingAvailability: true));
    final reservations = await remoteDataSource.getReservationsByDate(
      event.date,
    );
    final occupiedTables = <int>[];
    final occupiedTimes = <String>[];

    for (final res in reservations) {
      final resTimeIndex = _timeToIndex(res.time);
      final selectedTimeIndex = _timeToIndex(event.time);
      final isTableConflict =
          (selectedTimeIndex >= resTimeIndex &&
              selectedTimeIndex < resTimeIndex + 5) ||
          (resTimeIndex >= selectedTimeIndex &&
              resTimeIndex < selectedTimeIndex + 5);

      if (isTableConflict) {
        occupiedTables.add(res.tableNumber);
      }
      if (res.tableNumber == event.tableNumber) {
        for (int i = 0; i < 5; i++) {
          final idx = resTimeIndex + i;
          if (idx < _times.length) {
            occupiedTimes.add(_times[idx]);
          }
        }
      }
    }
    emit(
      state.copyWith(
        isLoadingAvailability: false,
        occupiedTables: occupiedTables,
        occupiedTimes: occupiedTimes,
      ),
    );
  }

  int _timeToIndex(String time) {
    return _times.indexOf(time);
  }
}
