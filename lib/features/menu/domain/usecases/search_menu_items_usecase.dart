import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/menu_item_entity.dart';
import '../repositories/menu_repository.dart';

class SearchMenuItemsUseCase implements UseCase<List<MenuItemEntity>, SearchParams> {
  final MenuRepository repository;
  const SearchMenuItemsUseCase(this.repository);

  @override
  Future<Either<Failure, List<MenuItemEntity>>> call(SearchParams params) {
    return repository.searchMenuItems(params.query);
  }
}

class SearchParams extends Equatable {
  final String query;
  const SearchParams({required this.query});

  @override
  List<Object?> get props => [query];
}