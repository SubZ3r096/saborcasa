
import 'package:equatable/equatable.dart';
import '../../domain/entities/favorite_entity.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();
  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoritesEvent {
  final String userId;
  const LoadFavorites(this.userId);
  @override
  List<Object?> get props => [userId];
}

class ToggleFavorite extends FavoritesEvent {
  final String userId;
  final FavoriteEntity favorite;
  final bool isCurrentlyFavorite;
  const ToggleFavorite({
    required this.userId,
    required this.favorite,
    required this.isCurrentlyFavorite,
  });
  @override
  List<Object?> get props => [userId, favorite, isCurrentlyFavorite];
}

class SearchFavorites extends FavoritesEvent {
  final String query;
  const SearchFavorites(this.query);
  @override
  List<Object?> get props => [query];
}