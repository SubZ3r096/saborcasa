import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/reservation_model.dart';

abstract class ReservationRemoteDataSource {
  Future<void> saveReservation(String userId, ReservationModel reservation);
  Future<List<ReservationModel>> getReservations(String userId);
  Future<List<ReservationModel>> getReservationsByDate(DateTime date);
}

class ReservationRemoteDataSourceImpl implements ReservationRemoteDataSource {
  final FirebaseFirestore _db;

  ReservationRemoteDataSourceImpl({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  CollectionReference _reservationsRef(String userId) =>
      _db.collection('users').doc(userId).collection('reservations');

  @override
  Future<void> saveReservation(
    String userId,
    ReservationModel reservation,
  ) async {
    try {
      await _reservationsRef(userId).add(reservation.toMap());
    } catch (e) {
      throw ServerException(message: 'Error al guardar la reserva: $e');
    }
  }

  @override
  Future<List<ReservationModel>> getReservations(String userId) async {
    try {
      final snapshot = await _reservationsRef(
        userId,
      ).orderBy('createdAt', descending: true).get();
      return snapshot.docs
          .map(
            (doc) => ReservationModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();
    } catch (e) {
      throw ServerException(message: 'Error al cargar reservas: $e');
    }
  }

  @override
  Future<List<ReservationModel>> getReservationsByDate(DateTime date) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final usersSnapshot = await _db.collection('users').get();
      final allReservations = <ReservationModel>[];

      for (final userDoc in usersSnapshot.docs) {
        final snapshot = await _db
            .collection('users')
            .doc(userDoc.id)
            .collection('reservations')
            /* .withConverter<Map<String, dynamic>>(
            fromFirestore: (doc, _) => doc.data()!,
            toFirestore: (data, _) => data,
          )*/
            .where(
              'date',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
            )
            .where('date', isLessThan: Timestamp.fromDate(endOfDay))
            .get();

        for (final doc in snapshot.docs) {
          allReservations.add(
            ReservationModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            )
          );
        }
      }
      return allReservations; /*snapshot.docs
          .map((doc) => ReservationModel.fromFirestore(doc.data(), doc.id))
          .toList();*/
    } catch (e) {
      throw ServerException(message: 'Error al consultar disponibilidad: $e');
    }
  }



}
