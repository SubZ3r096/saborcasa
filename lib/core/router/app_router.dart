import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/core/di/injection_container.dart' as di;
import 'package:saborcasa/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:saborcasa/features/auth/presentation/screens/about_screen.dart';
import 'package:saborcasa/features/auth/presentation/screens/login_screen.dart';
import 'package:saborcasa/features/auth/presentation/screens/profile_screen.dart';
import 'package:saborcasa/features/auth/presentation/screens/register_screen.dart';
import 'package:saborcasa/features/auth/presentation/screens/welcome_screen.dart';
import 'package:saborcasa/features/cart/presentation/screens/address_screen.dart';
import 'package:saborcasa/features/cart/presentation/screens/cart_screen.dart';
import 'package:saborcasa/features/cart/presentation/screens/order_confirm_screen.dart';
import 'package:saborcasa/features/favorite/presentation/screens/favorites_screen.dart';
import 'package:saborcasa/features/menu/presentation/bloc/menu_bloc.dart';
import 'package:saborcasa/features/menu/presentation/screens/menu_screen.dart';
import 'package:saborcasa/features/orders/presentation/screens/orders_screend.dart';
import 'package:saborcasa/features/reservation/presentation/screens/reservation_confirm_screen.dart';
import 'package:saborcasa/features/reservation/presentation/screens/reservation_menu_screen.dart';
import 'package:saborcasa/features/reservation/presentation/screens/reservation_screen.dart';

class AppRouter {
  static const String welcome = '/welcome';
  static const String register = '/register';
  static const String login = '/login';
  static const String profile = '/profile';
  static const String about = '/about';
  static const String menu = '/menu';
  static const String cart = '/cart';
  static const String address = '/address';
  static const String orderConfirm = '/order-confirm';
  static const String favorites = '/favorites';
  static const String historial = '/historial';
  static const String reservation = '/reservation';
  static const String reservationMenu = '/reservation-menu';
  static const String reservationConfirm = '/reservation-confirm';

  static Map<String, WidgetBuilder> get routes => {
    welcome: (context) => const WelcomeScreen(),
    register: (context) => BlocProvider(
      create: (_) => di.sl<AuthBloc>(),
      child: const RegisterScreen(),
    ),
    login: (context) => BlocProvider(
      create: (_) => di.sl<AuthBloc>(),
      child: const LoginScreen(),
    ),
    about: (context) => const AboutScreen(),
    menu: (context) => BlocProvider(
      create: (_) => di.sl<MenuBloc>(),
      child: const MenuScreen(),
    ),
    reservationMenu: (context) => BlocProvider.value(
      value: di.sl<MenuBloc>(),
      child: const ReservationMenuScreen(),
    ),
    profile: (context) => const ProfileScreen(),
    cart: (context) => const CartScreen(),
    address: (context) => const AddressScreen(),
    orderConfirm: (context) => const OrderConfirmScreen(),
    favorites: (context) => const FavoritesScreen(),
    historial: (context) => const OrdersScreen(),
    reservation: (context) => const ReservationScreen(),
    reservationConfirm: (context) => const ReservationConfirmScreen(),
  };
}
