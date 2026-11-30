import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/order_model.dart';

abstract class OrdersRemoteDataSource {
  Future<void> saveOrder(String userId, OrderModel order);
  Future<List<OrderModel>> getOrders(String userId);
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final FirebaseFirestore _db;

  OrdersRemoteDataSourceImpl({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  CollectionReference _ordersRef(String userId) =>
      _db.collection('users').doc(userId).collection('orders');

  @override
  Future<void> saveOrder(String userId, OrderModel order) async {
    try {
      await _ordersRef(userId).add(order.toMap());
    } catch (e) {
      throw ServerException(message: 'Error al guardar el pedido: $e');
    }
  }

  @override
  Future<List<OrderModel>> getOrders(String userId) async {
    try {
      final snapshot = await _ordersRef(userId)
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs
          .map((doc) => OrderModel.fromFirestore(
                doc.data() as Map<String, dynamic>,
                doc.id,
              ))
          .toList();
    } catch (e) {
      throw ServerException(message: 'Error al cargar el historial: $e');
    }
  }
}