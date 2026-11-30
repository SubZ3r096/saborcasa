import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/reservation_entity.dart';
import '../repositories/reservation_repository.dart';

class GetReservationsUseCase {
  final ReservationRepository repository;
  const GetReservationsUseCase(this.repository);

  Future<Either<Failure, List<ReservationEntity>>> call(String userId) {
    return repository.getReservations(userId);
  }
}
