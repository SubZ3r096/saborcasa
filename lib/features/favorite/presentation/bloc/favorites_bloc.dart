import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/features/favorite/presentation/bloc/favorties_state.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import 'favorites_event.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  FavoritesBloc({
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
  }) : super(FavoritesInitial()) {
    on<LoadFavorites>(_onLoad);
    on<ToggleFavorite>(_onToggle);
    on<SearchFavorites>(_onSearch);
  }

  Future<void> _onLoad(
    LoadFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(FavoritesLoading());
    final result = await getFavoritesUseCase(event.userId);
    result.fold(
      (failure) => emit(FavoritesError(failure.message)),
      (items) => emit(FavoritesLoaded(favorites: items, filtered: items)),
    );
  }

  Future<void> _onToggle(
    ToggleFavorite event,
    Emitter<FavoritesState> emit,
  ) async {
    print('bloc toggle - ${event.favorite.name}');
    final result = await toggleFavoriteUseCase(
      userId: event.userId,
      favorite: event.favorite,
      isCurrentlyFavorite: event.isCurrentlyFavorite,
    );
    result.fold((failure) => print('${failure.message}'), (_) => print('ok'));
    add(LoadFavorites(event.userId));
  }

  void _onSearch(SearchFavorites event, Emitter<FavoritesState> emit) {
    if (state is FavoritesLoaded) {
      final current = state as FavoritesLoaded;
      final q = event.query.toLowerCase();
      final filtered = q.isEmpty
          ? current.favorites
          : current.favorites
                .where(
                  (f) =>
                      f.name.toLowerCase().contains(q) ||
                      f.category.toLowerCase().contains(q),
                )
                .toList();
      emit(FavoritesLoaded(favorites: current.favorites, filtered: filtered));
    }
  }
}
