import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import '../core/database/app_database.dart';
import '../core/network/dio_client.dart';
import '../core/network/network_info.dart';

final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // Core - Network
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(getIt<Connectivity>()),
  );

  // Core - Database
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Features will be registered here as they are created
  // Example:
  // Catalog
  // getIt.registerLazySingleton<CatalogRemoteDataSource>(
  //   () => CatalogRemoteDataSourceImpl(getIt<DioClient>()),
  // );
  // ...
}
