import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/core/router/app_router.dart';
import 'package:saborcasa/features/reservation/presentation/screens/reservation_category_screen.dart';
import 'package:saborcasa/share/app_theme.dart';
import 'package:saborcasa/features/menu/presentation/bloc/menu_bloc.dart';
import 'package:saborcasa/features/menu/presentation/bloc/menu_event.dart';
import 'package:saborcasa/features/menu/presentation/bloc/menu_state.dart';
import 'package:saborcasa/features/menu/domain/entities/menu_item_entity.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_bloc.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_event.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_state.dart';

class ReservationMenuScreen extends StatefulWidget {
  const ReservationMenuScreen({super.key});

  @override
  State<ReservationMenuScreen> createState() => _ReservationMenuScreenState();
}

class _ReservationMenuScreenState extends State<ReservationMenuScreen> {
  int _currentPerson = 1;
  final _searchController = TextEditingController();
  final List<String> _categories = ['Todos', 'Platillos', 'Bebidas', 'Postres'];

  @override
  void initState() {
    super.initState();
    context.read<MenuBloc>().add(LoadMenuItems());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _navigateToCategory(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider.value(value: context.read<MenuBloc>()),
            BlocProvider.value(value: context.read<ReservationBloc>()),
          ],
          child: ReservationCategoryScreen(
            category: category,
            currentPerson: _currentPerson,
          ),
        ),
      ),
    ).then((_) {
      context.read<MenuBloc>().add(LoadMenuItems());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReservationBloc, ReservationState>(
      listener: (context, state) {
        if (state.saved) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('¡Reservación completada con éxito!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pushNamedAndRemoveUntil(context, '/menu', (route) => false);
        }
        if (state.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error!), backgroundColor: Colors.red),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _buildTopBar(),
              _buildSearchBar(),
              _buildCategoryChips(),
              Expanded(child: _buildMenuList()),
              _buildPersonBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    color: AppColors.primary,
                    size: 22,
                  ),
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
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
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
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              const Text(
                'Elige tu platillo, bebida o postre',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildSearchBar() {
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
                style: const TextStyle(fontSize: 13),
                decoration: const InputDecoration(
                  hintText: 'Buscar platillos, bebidas, postres',
                  hintStyle: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.textSecondary,
                    size: 18,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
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

  Widget _buildCategoryChips() {
    return BlocBuilder<MenuBloc, MenuState>(
      builder: (context, state) {
        final selected = state is MenuLoaded ? state.selectedCategory : 'Todos';
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((cat) {
                final isSelected = cat == selected;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () {
                      if (cat == 'Todos') {
                        context.read<MenuBloc>().add(FilterByCategory('Todos'));
                      } else {
                        _navigateToCategory(context, cat);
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
                        cat,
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

  Widget _buildMenuList() {
    return BlocBuilder<MenuBloc, MenuState>(
      builder: (context, state) {
        if (state is MenuLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        if (state is MenuError) {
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
                  state.message,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                TextButton(
                  onPressed: () =>
                      context.read<MenuBloc>().add(LoadMenuItems()),
                  child: const Text(
                    'Reintentar',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          );
        }
        if (state is MenuLoaded) {
          if (state.items.isEmpty) {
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
                itemCount: state.items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, index) => _ReservationMenuItemCard(
                  item: state.items[index],
                  currentPerson: _currentPerson,
                  personItems: resState.itemsForPerson(_currentPerson),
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
        final totalPersons = state.guests;
        final isLastPerson = _currentPerson == totalPersons;
        final personItems = state.itemsForPerson(_currentPerson);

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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Indicador progreso ──────────────────
              Row(
                children: List.generate(totalPersons, (i) {
                  final isActive = i + 1 == _currentPerson;
                  final isDone = i + 1 < _currentPerson;
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 4),
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDone || isActive
                            ? AppColors.primary
                            : AppColors.border,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ── Info persona ────────────────────
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Persona $_currentPerson de $totalPersons',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      if (personItems.isNotEmpty)
                        Text(
                          '${personItems.length} platillo(s) — ₡${personItems.fold(0.0, (s, i) => s + i.total).toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),

                  // ── Botón con condicion para avanzar ─────
                  ElevatedButton(
                    onPressed: (state.isSaving || personItems.isEmpty)
                        ? null
                        : () {
                            if (isLastPerson) {
                              Navigator.pushNamed(
                                context,
                                '/reservation-confirm',
                              );
                            } else {
                              setState(() => _currentPerson++);
                              context.read<MenuBloc>().add(LoadMenuItems());
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: AppColors.border,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: state.isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            isLastPerson ? 'Continuar' : 'Siguiente →',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Tarjeta de ítem para reservación ──────────────────────
class _ReservationMenuItemCard extends StatelessWidget {
  final MenuItemEntity item;
  final int currentPerson;
  final List personItems;

  const _ReservationMenuItemCard({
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
