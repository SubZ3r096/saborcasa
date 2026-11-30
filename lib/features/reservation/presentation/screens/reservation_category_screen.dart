import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/core/router/app_router.dart';
import 'package:saborcasa/features/menu/domain/entities/menu_item_entity.dart';
import 'package:saborcasa/features/menu/presentation/bloc/menu_bloc.dart';
import 'package:saborcasa/features/menu/presentation/bloc/menu_event.dart';
import 'package:saborcasa/features/menu/presentation/bloc/menu_state.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_bloc.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_event.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_state.dart';
import 'package:saborcasa/share/app_theme.dart';

class ReservationCategoryScreen extends StatefulWidget {
  final String category;
  final int currentPerson;

  const ReservationCategoryScreen({
    super.key,
    required this.category,
    required this.currentPerson,
  });

  @override
  State<ReservationCategoryScreen> createState() =>
      _ReservationCategoryScreenState();
}

class _ReservationCategoryScreenState extends State<ReservationCategoryScreen> {
  final _searchController = TextEditingController();

  static const Map<String, List<String>> _subcategories = {
    'Platillos': ['Todos', 'Entradas', 'Platillos fuertes', 'Ensaladas'],
    'Bebidas': ['Todos', 'Naturales', 'Gaseosas', 'Batidos', 'Vinos'],
    'Postres': ['Todos', 'Postres dulces', 'Postres salados'],
  };

  static const Map<String, String> _searchHints = {
    'Platillos': 'Buscar entradas, platillos fuertes o ensaladas',
    'Bebidas': 'Buscar naturales, gaseosas, batidos o vinos',
    'Postres': 'Buscar postres dulces o salados',
  };

  @override
  void initState() {
    super.initState();
    context.read<MenuBloc>().add(FilterByCategory(widget.category));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  static IconData _categoryIcon(String category) {
    switch (category) {
      case 'Bebidas':
        return Icons.local_drink_outlined;
      case 'Postres':
        return Icons.cake_outlined;
      default:
        return Icons.restaurant_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopBar(),
            _buildTitle(),
            _buildSearchBar(),
            _buildSubcategoryChips(),
            Expanded(child: _buildItemList()),
            _buildPersonBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.restaurant_menu, color: AppColors.primary, size: 22),
              const SizedBox(width: 8),
              const Text(
                'SaborCasa',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, AppRouter.profile),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.person_outline,
                color: AppColors.primary,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primary,
                size: 16,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Text(
            widget.category,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    final hint = _searchHints[widget.category] ?? 'Buscar...';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(fontSize: 12),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.textSecondary,
                    size: 18,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => context.read<MenuBloc>().add(
              SearchMenuItems(_searchController.text.trim()),
            ),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Center(
                child: Text(
                  'Buscar',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubcategoryChips() {
    return BlocBuilder<MenuBloc, MenuState>(
      builder: (context, state) {
        final subs = _subcategories[widget.category] ?? [];
        final selected = state is MenuLoaded
            ? state.selectedSubcategory
            : 'Todos';
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: subs.map((sub) {
                final isSelected = sub == selected;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () {
                      if (sub == 'Todos') {
                        context.read<MenuBloc>().add(
                          FilterByCategory(widget.category),
                        );
                      } else {
                        context.read<MenuBloc>().add(FilterBySubcategory(sub));
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                      ),
                      child: Text(
                        sub,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : AppColors.textSecondary,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildItemList() {
    return BlocBuilder<MenuBloc, MenuState>(
      builder: (context, menuState) {
        if (menuState is MenuLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        if (menuState is MenuError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: AppColors.textSecondary,
                  size: 48,
                ),
                const SizedBox(height: 12),
                Text(
                  menuState.message,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                TextButton(
                  onPressed: () => context.read<MenuBloc>().add(
                    FilterByCategory(widget.category),
                  ),
                  child: const Text(
                    'Reintentar',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          );
        }
        if (menuState is MenuLoaded) {
          if (menuState.items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search_off,
                    color: AppColors.textSecondary,
                    size: 48,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No se encontraron resultados',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            );
          }
          return BlocBuilder<ReservationBloc, ReservationState>(
            builder: (context, resState) {
              return ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 4,
                ),
                itemCount: menuState.items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, index) => _ReservationCategoryItemCard(
                  item: menuState.items[index],
                  currentPerson: widget.currentPerson,
                  personItems: resState.itemsForPerson(widget.currentPerson),
                ),
              );
            },
          );
        }
        return const SizedBox();
      },
    );
  }

  // ── Barra inferior persona ─────────────────────────────
  Widget _buildPersonBar() {
    return BlocBuilder<ReservationBloc, ReservationState>(
      builder: (context, state) {
        final personItems = state.itemsForPerson(widget.currentPerson);
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.border)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Persona ${widget.currentPerson} de ${state.guests}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  if (personItems.isNotEmpty)
                    Text(
                      '${personItems.length} platillo(s)',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  'Volver',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Tarjeta de ítem ────────────────────────────────────────
class _ReservationCategoryItemCard extends StatelessWidget {
  final MenuItemEntity item;
  final int currentPerson;
  final List personItems;

  const _ReservationCategoryItemCard({
    required this.item,
    required this.currentPerson,
    required this.personItems,
  });

  @override
  Widget build(BuildContext context) {
    final cartItem = personItems.where((i) => i.menuItemId == item.id).toList();
    final qty = cartItem.isEmpty ? 0 : cartItem.first.quantity;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _categoryIcon(item.category),
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subcategory,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.primary.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.formattedPrice,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              if (qty == 0)
                GestureDetector(
                  onTap: () => context.read<ReservationBloc>().add(
                    AddItemToPerson(personNumber: currentPerson, item: item),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 16),
                  ),
                )
              else
                GestureDetector(
                  onTap: () => context.read<ReservationBloc>().add(
                    RemoveItemFromPerson(
                      personNumber: currentPerson,
                      menuItemId: item.id,
                    ),
                  ),
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.delete_outline,
                      size: 16,
                      color: Colors.red,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Bebidas':
        return Icons.local_drink_outlined;
      case 'Postres':
        return Icons.cake_outlined;
      default:
        return Icons.restaurant_outlined;
    }
  }
}
