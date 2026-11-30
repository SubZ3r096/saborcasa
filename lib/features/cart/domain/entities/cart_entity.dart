import 'package:equatable/equatable.dart';
import 'cart_item_entity.dart';

class CartEntity extends Equatable {
  final List<CartItemEntity> items;

  const CartEntity({this.items = const []});

  double get subtotal => items.fold(0, (s, i) => s + i.total);
  double get tax => subtotal * 0.13;
  double get total => subtotal + tax;
  int get itemCount => items.fold(0, (s, i) => s + i.quantity);

  String _fmt(double v) => '₡${v.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+$)'),
        (m) => '${m[1]},',
      )}';

  String get formattedSubtotal => _fmt(subtotal);
  String get formattedTax => _fmt(tax);
  String get formattedTotal => _fmt(total);

  @override
  List<Object?> get props => [items];
}