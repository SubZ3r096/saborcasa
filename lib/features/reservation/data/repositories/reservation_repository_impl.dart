import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/reservation_entity.dart';
import '../../domain/repositories/reservation_repository.dart';
import '../datasources/reservation_remote_datasource.dart';
import '../models/reservation_model.dart';

class ReservationRepositoryImpl implements ReservationRepository {
  final ReservationRemoteDataSource remoteDataSource;
  const ReservationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> saveReservation(
      String userId, ReservationEntity reservation) async {
    try {
      final model = ReservationModel(
        id: reservation.id,
        date: reservation.date,
        time: reservation.time,
        tableNumber: reservation.tableNumber,
        guests: reservation.guests,
        personOrders: reservation.personOrders,
        total: reservation.total,
        status: reservation.status,
        createdAt: reservation.createdAt,
      );
      await remoteDataSource.saveReservation(userId, model);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<ReservationEntity>>> getReservations(
      String userId) async {
    try {
      final items = await remoteDataSource.getReservations(userId);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}