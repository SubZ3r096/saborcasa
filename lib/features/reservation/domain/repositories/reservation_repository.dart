import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/reservation_entity.dart';

abstract class ReservationRepository {
  Future<Either<Failure, void>> saveReservation(
      String userId, ReservationEntity reservation);
  Future<Either<Failure, List<ReservationEntity>>> getReservations(
      String userId);
}