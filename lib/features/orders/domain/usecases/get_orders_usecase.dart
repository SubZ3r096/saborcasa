import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/order_entity.dart';
import '../repositories/orders_repository.dart';

class GetOrdersUseCase {
  final OrdersRepository repository;
  const GetOrdersUseCase(this.repository);

  Future<Either<Failure, List<OrderEntity>>> call(String userId) {
    return repository.getOrders(userId);
  }
}
