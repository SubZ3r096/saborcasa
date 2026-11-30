// Firebase
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Auth
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:saborcasa/features/auth/domain/usecases/sign_up_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

// Menu
import '../../features/menu/data/datasources/menu_remote_datasource.dart';
import '../../features/menu/domain/repositories/menu_repository.dart';
import '../../features/menu/domain/usecases/get_menu_items_usecase.dart';
import '../../features/menu/domain/usecases/search_menu_items_usecase.dart';
import '../../features/menu/presentation/bloc/menu_bloc.dart';
import 'package:saborcasa/features/menu/data/repositories/menu_repository_imp.dart';

// Cart
import 'package:saborcasa/features/cart/domain/usecases/add_item_usecase.dart';
import 'package:saborcasa/features/cart/domain/usecases/remove_item_usecase.dart';
import 'package:saborcasa/features/cart/domain/usecases/update_quantity_usecase.dart';
import 'package:saborcasa/features/cart/presentation/bloc/cart_bloc.dart';

// Favorite
import 'package:saborcasa/features/favorite/data/datasources/favorites_remote_datasource.dart';
import 'package:saborcasa/features/favorite/data/repositories/favorites_repository_impl.dart';
import 'package:saborcasa/features/favorite/domain/repositories/favorites_repository.dart';
import 'package:saborcasa/features/favorite/domain/usecases/get_favorites_usecase.dart';
import 'package:saborcasa/features/favorite/domain/usecases/toggle_favorite_usecase.dart';
import 'package:saborcasa/features/favorite/presentation/bloc/favorites_bloc.dart';

// Orders
import 'package:saborcasa/features/orders/data/datasources/orders_remote_datasource.dart';
import 'package:saborcasa/features/orders/data/repositories/order_repository_impl.dart';
import 'package:saborcasa/features/orders/domain/repositories/orders_repository.dart';
import 'package:saborcasa/features/orders/domain/usecases/get_orders_usecase.dart';
import 'package:saborcasa/features/orders/domain/usecases/save_order_usecase.dart';
import 'package:saborcasa/features/orders/presentation/bloc/orders_bloc.dart';

// Reservations
import 'package:saborcasa/features/reservation/data/datasources/reservation_remote_datasource.dart';
import 'package:saborcasa/features/reservation/data/repositories/reservation_repository_impl.dart';
import 'package:saborcasa/features/reservation/domain/repositories/reservation_repository.dart';
import 'package:saborcasa/features/reservation/domain/usecases/get_reservations_usecase.dart';
import 'package:saborcasa/features/reservation/domain/usecases/save_reservation_usecase.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ── Auth ────────────────────────────────────────────
  sl.registerFactory(
    () => AuthBloc(
      signInUseCase: sl(),
      signUpUseCase: sl(),
      authRepository: sl(),
    ),
  );
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  // ── Menu ────────────────────────────────────────────
  sl.registerFactory(
    () => MenuBloc(
      getMenuItems: sl(),
      searchMenuItems: sl(),
      menuRepository: sl(),
    ),
  );
  sl.registerLazySingleton(() => GetMenuItemsUseCase(sl()));
  sl.registerLazySingleton(() => SearchMenuItemsUseCase(sl()));
  sl.registerLazySingleton<MenuRepository>(
    () => MenuRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<MenuRemoteDataSource>(
    () => MenuRemoteDataSourceImpl(),
  );

  // ── Cart ─────────────────────────────────────────────
  sl.registerLazySingleton(
    () => CartBloc(
      addItemUseCase: sl(),
      removeItemUseCase: sl(),
      updateQuantityUseCase: sl(),
    ),
  );
  sl.registerLazySingleton(() => AddItemUseCase());
  sl.registerLazySingleton(() => RemoveItemUseCase());
  sl.registerLazySingleton(() => UpdateQuantityUseCase());

  // ── Favorites ───────────────────────────────────────
  sl.registerLazySingleton(
    () => FavoritesBloc(getFavoritesUseCase: sl(), toggleFavoriteUseCase: sl()),
  );
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(sl()));
  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<FavoritesRemoteDataSource>(
    () => FavoritesRemoteDataSourceImpl(),
  );

  // ── Orders ───────────────────────────────────────
  sl.registerLazySingleton(
    () => OrdersBloc(saveOrderUseCase: sl(), getOrdersUseCase: sl()),
  );
  sl.registerLazySingleton(() => SaveOrderUseCase(sl()));
  sl.registerLazySingleton(() => GetOrdersUseCase(sl()));
  sl.registerLazySingleton<OrdersRepository>(
    () => OrdersRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<OrdersRemoteDataSource>(
    () => OrdersRemoteDataSourceImpl(),
  );
  // ── Reservation ───────────────────────────────────────
  sl.registerLazySingleton(
    () => ReservationBloc(
      saveReservationUseCase: sl(),
      getReservationsUseCase: sl(),
      remoteDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(() => SaveReservationUseCase(sl()));
  sl.registerLazySingleton(() => GetReservationsUseCase(sl()));
  sl.registerLazySingleton<ReservationRepository>(
    () => ReservationRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<ReservationRemoteDataSource>(
    () => ReservationRemoteDataSourceImpl(),
  );
}
