import 'package:equatable/equatable.dart';
import '../../domain/entities/menu_item_entity.dart';

abstract class MenuState extends Equatable {
  const MenuState();

  @override
  List<Object?> get props => [];
}

class MenuInitial extends MenuState {}

class MenuLoading extends MenuState {}

class MenuLoaded extends MenuState {
  final List<MenuItemEntity> items;
  final String selectedCategory;
  final String selectedSubcategory;

  const MenuLoaded({
    required this.items,
    this.selectedCategory = 'Todos',
    this.selectedSubcategory = 'Todos',
  });

  @override
  List<Object?> get props => [items, selectedCategory, selectedSubcategory];
}

class MenuError extends MenuState {
  final String message;
  const MenuError({required this.message});

  @override
  List<Object?> get props => [message];
}
