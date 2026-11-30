import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_menu_items_usecase.dart';
import '../../domain/usecases/search_menu_items_usecase.dart';
import '../../domain/repositories/menu_repository.dart';
import '../../../../core/usecases/usecase.dart';
import 'menu_event.dart';
import 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final GetMenuItemsUseCase getMenuItems;
  final SearchMenuItemsUseCase searchMenuItems;
  final MenuRepository menuRepository;

  MenuBloc({
    required this.getMenuItems,
    required this.searchMenuItems,
    required this.menuRepository,
  }) : super(MenuInitial()) {
    on<LoadMenuItems>(_onLoadMenuItems);
    on<FilterByCategory>(_onFilterByCategory);
    on<FilterBySubcategory>(_onFilterBySubcategory);
    on<SearchMenuItems>(_onSearchMenuItems);
    on<ToggleMenuItemFavorite>(_onToggleMenuItemFavorite);
  }

  Future<void> _onLoadMenuItems(
    LoadMenuItems event,
    Emitter<MenuState> emit,
  ) async {
    emit(MenuLoading());
    final result = await getMenuItems(NoParams());
    result.fold(
      (failure) => emit(MenuError(message: failure.message)),
      (items) => emit(
        const MenuLoaded(
          selectedCategory: 'Todos',
          selectedSubcategory: 'Todos',
          items: [],
        ),
      ),
    );
    result.fold(
      (_) => null,
      (items) => emit(
        MenuLoaded(
          items: items,
          selectedCategory: 'Todos',
          selectedSubcategory: 'Todos',
        ),
      ),
    );
  }

  Future<void> _onFilterByCategory(
    FilterByCategory event,
    Emitter<MenuState> emit,
  ) async {
    emit(MenuLoading());
    if (event.category == 'Todos') {
      final result = await getMenuItems(NoParams());
      result.fold(
        (failure) => emit(MenuError(message: failure.message)),
        (items) => emit(
          MenuLoaded(
            items: items,
            selectedCategory: 'Todos',
            selectedSubcategory: 'Todos',
          ),
        ),
      );
    } else {
      final result = await menuRepository.getMenuItemsByCategory(
        event.category,
      );
      result.fold(
        (failure) => emit(MenuError(message: failure.message)),
        (items) => emit(
          MenuLoaded(
            items: items,
            selectedCategory: event.category,
            selectedSubcategory: 'Todos',
          ),
        ),
      );
    }
  }

  Future<void> _onFilterBySubcategory(
    FilterBySubcategory event,
    Emitter<MenuState> emit,
  ) async {
    final currentCategory = state is MenuLoaded
        ? (state as MenuLoaded).selectedCategory
        : 'Todos';

    emit(MenuLoading());
    final result = await menuRepository.getMenuItemsBySubcategory(
      event.subcategory,
    );
    result.fold(
      (failure) => emit(MenuError(message: failure.message)),
      (items) => emit(
        MenuLoaded(
          items: items,
          selectedCategory: currentCategory,
          selectedSubcategory: event.subcategory,
        ),
      ),
    );
  }

  Future<void> _onSearchMenuItems(
    SearchMenuItems event,
    Emitter<MenuState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(LoadMenuItems());
      return;
    }
    emit(MenuLoading());
    final result = await searchMenuItems(SearchParams(query: event.query));
    result.fold(
      (failure) => emit(MenuError(message: failure.message)),
      (items) => emit(
        MenuLoaded(
          items: items,
          selectedCategory: 'Todos',
          selectedSubcategory: 'Todos',
        ),
      ),
    );
  }

  void _onToggleMenuItemFavorite(
    ToggleMenuItemFavorite event,
    Emitter<MenuState> emit,
  ) {
    if (state is MenuLoaded) {
      final current = state as MenuLoaded;
      final updated = current.items.map((item) {
        if (item.id == event.itemId) {
          return item.copyWith(isFavorite: !item.isFavorite);
        }
        return item;
      }).toList();
      emit(
        MenuLoaded(
          items: updated,
          selectedCategory: current.selectedCategory,
          selectedSubcategory: current.selectedSubcategory,
        ),
      );
    }
  }
}
