import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/order_entity.dart';

abstract class OrdersRepository {
  Future<Either<Failure, void>> saveOrder(String userId, OrderEntity order);
  Future<Either<Failure, List<OrderEntity>>> getOrders(String userId);
}
