import 'package:equatable/equatable.dart';

abstract class MenuEvent extends Equatable {
  const MenuEvent();

  @override
  List<Object?> get props => [];
}

class LoadMenuItems extends MenuEvent {}

class FilterByCategory extends MenuEvent {
  final String category;
  const FilterByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

class FilterBySubcategory extends MenuEvent {
  final String subcategory;
  const FilterBySubcategory(this.subcategory);

  @override
  List<Object?> get props => [subcategory];
}

class SearchMenuItems extends MenuEvent {
  final String query;
  const SearchMenuItems(this.query);

  @override
  List<Object?> get props => [query];
}

class ToggleMenuItemFavorite extends MenuEvent {
  final String itemId;
  const ToggleMenuItemFavorite(this.itemId);
  @override
  List<Object?> get props => [itemId];
}
