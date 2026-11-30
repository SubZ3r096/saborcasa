import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/core/di/injection_container.dart' as di;
import 'package:saborcasa/core/router/app_router.dart';
import 'package:saborcasa/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:saborcasa/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:saborcasa/features/favorite/presentation/bloc/favorites_bloc.dart';
import 'package:saborcasa/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_bloc.dart';
import 'package:saborcasa/share/app_theme.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await di.init();
  final user = FirebaseAuth.instance.currentUser;
  runApp(MyApp(initialRoute: user != null ? '/menu' : '/welcome'));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()),
        BlocProvider(create: (_) => di.sl<CartBloc>()),
        BlocProvider(create: (_) => di.sl<FavoritesBloc>()),
        BlocProvider(create: (_) => di.sl<OrdersBloc>()),
        BlocProvider(create: (_) => di.sl<ReservationBloc>()),
      ],
      child: MaterialApp(
        title: 'SaborCasa',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Inter',
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        ),
        initialRoute: initialRoute,
        routes: AppRouter.routes,
      ),
    );
  }
}
