/*import 'package:flutter/material.dart';
import 'package:saborcasa/features/cart/domain/entities/cart_entity.dart';
import 'package:saborcasa/features/menu/domain/entities/menu_item_entity.dart';
import 'package:saborcasa/share/app_theme.dart';
import 'package:saborcasa/widgets/appbar_saborcasa.dart';
import 'package:saborcasa/widgets/bottom_nav.dart';
import 'package:saborcasa/widgets/item_card.dart';
import 'package:saborcasa/widgets/pagination_row.dart';
import 'package:saborcasa/widgets/searchbar_saborcasa.dart';

class CategoryList extends StatefulWidget {
  final String title;
  final String category;
  final String searchHint;
  final String bottomNavLabel;

  const CategoryList({
    super.key,
    required this.title,
    required this.category,
    this.searchHint = 'Buscar',
    required this.bottomNavLabel,
  });

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  final TextEditingController _search = TextEditingController();
  List<MenuItemEntity> _items = [];
  List<MenuItemEntity> _filtered = [];

  @override
  void initState() {
    super.initState();
    _items = AppData.getByCategory(widget.category);
    _filtered = _items;
  }

  void _onSearch() {
    final q = _search.text.toLowerCase();
    setState(() {
      _filtered = _items.where((i) => i.name.toLowerCase().contains(q) || i.description.toLowerCase().contains(q)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppbarSaborcasa(showBack: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const SizedBox(height: 14),
            SearchbarSaborcasa(hint: widget.searchHint, controller: _search, onSearch: _onSearch),
            const SizedBox(height: 14),
            PaginationRow(currentPage: 1, onNext: () {}),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.builder(
                itemCount: _filtered.length,
                itemBuilder: (ctx, i) => MenuItemCard(item: _filtered[i]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CategoryBottomNav(categoryLabel: widget.bottomNavLabel),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () => Navigator.pushNamed(context, '/carrito'),
        backgroundColor: AppColors.primary,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 20),
            if (CartEntity().itemCount > 0)
              Positioned(
                right: 0, top: 0,
                child: Container(
                  width: 14, height: 14,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  child: Text('${CartEntity().itemCount}', style: const TextStyle(color: Colors.white, fontSize: 9), textAlign: TextAlign.center),
                ),
              ),
          ],
        ),
      ),
    );
  }
}*/
