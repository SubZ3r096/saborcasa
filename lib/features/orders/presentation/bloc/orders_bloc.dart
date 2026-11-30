import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/save_order_usecase.dart';
import '../../domain/usecases/get_orders_usecase.dart';
import 'orders_event.dart';
import 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final SaveOrderUseCase saveOrderUseCase;
  final GetOrdersUseCase getOrdersUseCase;

  OrdersBloc({required this.saveOrderUseCase, required this.getOrdersUseCase})
    : super(OrdersInitial()) {
    on<LoadOrders>(_onLoad);
    on<SaveOrder>(_onSave);
    on<SearchOrders>(_onSearch);
  }

  Future<void> _onLoad(LoadOrders event, Emitter<OrdersState> emit) async {
    emit(OrdersLoading());
    final result = await getOrdersUseCase(event.userId);
    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (orders) => emit(OrdersLoaded(orders: orders, filtered: orders)),
    );
  }

  Future<void> _onSave(SaveOrder event, Emitter<OrdersState> emit) async {
    final result = await saveOrderUseCase(event.userId, event.order);
    result.fold((failure) => emit(OrdersError(failure.message)), (_) {
      emit(OrdersSaved());
      add(LoadOrders(event.userId));
    });
  }

  void _onSearch(SearchOrders event, Emitter<OrdersState> emit) {
    if (state is OrdersLoaded) {
      final current = state as OrdersLoaded;
      final q = event.query.toLowerCase();
      final filtered = q.isEmpty
          ? current.orders
          : current.orders
                .where(
                  (o) =>
                      o.status.toLowerCase().contains(q) ||
                      o.items.any((i) => i.name.toLowerCase().contains(q)),
                )
                .toList();
      emit(OrdersLoaded(orders: current.orders, filtered: filtered));
    }
  }
}
