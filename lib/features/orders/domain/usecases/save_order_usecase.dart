import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/order_entity.dart';
import '../repositories/orders_repository.dart';

class SaveOrderUseCase {
  final OrdersRepository repository;
  const SaveOrderUseCase(this.repository);

  Future<Either<Failure, void>> call(String userId, OrderEntity order) {
    return repository.saveOrder(userId, order);
  }
}
