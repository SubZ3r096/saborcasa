import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/menu_item_entity.dart';
import '../repositories/menu_repository.dart';

class GetMenuItemsUseCase implements UseCase<List<MenuItemEntity>, NoParams> {
  final MenuRepository repository;
  const GetMenuItemsUseCase(this.repository);

  @override
  Future<Either<Failure, List<MenuItemEntity>>> call(NoParams params) {
    return repository.getMenuItems();
  }
}
