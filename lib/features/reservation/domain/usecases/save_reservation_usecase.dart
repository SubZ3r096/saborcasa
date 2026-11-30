import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/reservation_entity.dart';
import '../repositories/reservation_repository.dart';

class SaveReservationUseCase {
  final ReservationRepository repository;
  const SaveReservationUseCase(this.repository);

  Future<Either<Failure, void>> call(
    String userId,
    ReservationEntity reservation,
  ) {
    return repository.saveReservation(userId, reservation);
  }
}
