import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/core/router/app_router.dart';
import 'package:saborcasa/features/orders/domain/entities/order_entity.dart';
import 'package:saborcasa/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:saborcasa/features/orders/presentation/bloc/orders_event.dart';
import 'package:saborcasa/share/app_theme.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';
import '../../domain/entities/cart_item_entity.dart';

class OrderConfirmScreen extends StatefulWidget {
  const OrderConfirmScreen({super.key});

  @override
  State<OrderConfirmScreen> createState() => _OrderConfirmScreenState();
}

class _OrderConfirmScreenState extends State<OrderConfirmScreen> {
  String _selectedPayment = 'Efectivo';
  static const double _shippingCost = 1500;

  final List<String> _paymentMethods = ['Tarjeta', 'Efectivo', 'Sinpe'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Título ──────────────────────
                        const Text(
                          'Confirmar pedido',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 20),
                        // ── Lista de productos ──────────
                        _buildProductList(state),
                        const SizedBox(height: 16),
                        // ── Resumen de costos ───────────
                        _buildCostSummary(state),
                        const SizedBox(height: 20),
                        // ── Forma de pago ───────────────
                        _buildPaymentMethod(),
                        const SizedBox(height: 28),
                        // ── Botones ─────────────────────
                        _buildButtons(context, state),
                        const SizedBox(height: 20),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Top Bar ───────────────────────────────────────────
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
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppColors.textPrimary,
                ),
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

  // ── Lista de productos ────────────────────────────────
  Widget _buildProductList(CartState state) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: state.cart.items.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text(
                  'No hay productos en el carrito',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: state.cart.items.length,
              separatorBuilder: (_, __) => const Divider(height: 16),
              itemBuilder: (_, index) =>
                  _buildProductItem(state.cart.items[index]),
            ),
    );
  }

  Widget _buildProductItem(CartItemEntity item) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _categoryIcon(item.productItem.category),
            color: AppColors.primary,
            size: 18,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.productItem.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                'x${item.quantity}',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        Text(
          item.formattedTotal,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  // ── Resumen de costos ─────────────────────────────────
  Widget _buildCostSummary(CartState state) {
    final shipping = '₡${_shippingCost.toStringAsFixed(0)}';
    final total =
        '₡${(state.cart.total + _shippingCost).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _costRow('Subtotal', state.cart.formattedSubtotal),
          const SizedBox(height: 8),
          _costRow('Impuesto', state.cart.formattedTax),
          const SizedBox(height: 8),
          _costRow('Costo envío', shipping),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(),
          ),
          _costRow('Total', total, isTotal: true),
        ],
      ),
    );
  }

  Widget _costRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 15 : 13,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 15 : 13,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  // ── Forma de pago ─────────────────────────────────────
  Widget _buildPaymentMethod() {
    return Column(
      children: [
        const Text(
          'Forma de pago',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _paymentMethods.map((method) {
            final isSelected = _selectedPayment == method;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GestureDetector(
                onTap: () => setState(() => _selectedPayment = method),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                      child: isSelected
                          ? Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      method,
                      style: TextStyle(
                        fontSize: 13,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── Botones ───────────────────────────────────────────
  Widget _buildButtons(BuildContext context, CartState state) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () async {
              final userId = FirebaseAuth.instance.currentUser?.uid;
              if (userId == null) return;
              // ── Crear la orden ───────────────────────────────────────────
              final order = OrderEntity(
                id: '',
                items: state.cart.items
                    .map(
                      (i) => OrderItemEntity(
                        name: i.productItem.name,
                        quantity: i.quantity,
                        price: i.productItem.price,
                        category: i.productItem.category,
                      ),
                    )
                    .toList(),
                subtotal: state.cart.subtotal,
                tax: state.cart.tax,
                shipping: _shippingCost,
                total: state.cart.total + _shippingCost,
                status: 'pendiente',
                paymentMethod: _selectedPayment,
                deliveryAddress: state.deliveryAddress,
                createdAt: DateTime.now(),
              );
              // ── Guarda la orden ───────────────────────────────────────────
              context.read<OrdersBloc>().add(
                SaveOrder(userId: userId, order: order),
              );
              context.read<CartBloc>().add(ClearCart());
              // ── Cuenta los pagos y guarda la preferencia ───────────────────────────────────────────
              final userRef = FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId);
              final userDoc = await userRef.get();
              final data = userDoc.data() ?? {};
              final Map<String, dynamic> paymentCounts =
                  Map<String, dynamic>.from(data['paymentCounts'] ?? {});
              final current = (paymentCounts[_selectedPayment] ?? 0) as int;
              paymentCounts[_selectedPayment] = current + 1;
              final Map<String, dynamic> updateData = {
                'paymentCounts': paymentCounts,
              };
              if (paymentCounts[_selectedPayment] >= 5 &&
                  (data['paymentPreference'] == null ||
                      data['paymentPreference'] == '')) {
                updateData['paymentPreference'] = _selectedPayment;
              }
              await userRef.update(updateData);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('¡Pedido confirmado con éxito!'),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/menu',
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Confirmar',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Cancelar',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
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
