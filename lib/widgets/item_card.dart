/*import 'package:flutter/material.dart';
import 'package:saborcasa/features/cart/domain/entities/cart_entity.dart';
import 'package:saborcasa/features/menu/domain/entities/menu_item_entity.dart';
import 'package:saborcasa/share/app_theme.dart';


class ItemCard extends StatelessWidget {
  final String name;
  final String description;
  final String price;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;
  final VoidCallback? onAddToCart;

  const ItemCard({
    super.key,
    required this.name,
    required this.description,
    required this.price,
    this.isFavorite = false,
    this.onTap,
    this.onFavorite,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary)),
                  const SizedBox(height: 3),
                  Text(description, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(price, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
            if (onFavorite != null) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onFavorite,
                child: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: AppColors.primary, size: 20),
              ),
            ],
            if (onAddToCart != null) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onAddToCart,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  child: const Icon(Icons.add, color: Colors.white, size: 16),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}


class MenuItemCard extends StatefulWidget {
  final MenuItemEntity item;

  const MenuItemCard({super.key, required this.item});

  @override
  State<MenuItemCard> createState() => _MenuItemCardState();
}

class _MenuItemCardState extends State<MenuItemCard> {
  @override
  Widget build(BuildContext context) {
    return ItemCard(
      name: widget.item.name,
      description: widget.item.description,
      price: widget.item.formattedPrice,
      isFavorite: widget.item.isFavorite,
      onFavorite: () => setState(() => widget.item.isFavorite = !widget.item.isFavorite),
      onAddToCart: () {
        CartEntity().addItem(widget.item);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.item.name} agregado al carrito'),
            backgroundColor: AppColors.primary,
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      },
    );
  }
}*/
