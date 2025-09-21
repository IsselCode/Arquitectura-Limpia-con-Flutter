
import 'package:fake_store_clean_architecture_tdd/core/database/operations.dart';
import 'package:fake_store_clean_architecture_tdd/core/network/network_info.dart';
import 'package:fake_store_clean_architecture_tdd/core/utils/input_converter.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_local_data_source.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_remote_data_source.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/repositories/product_repository_impl.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/repositories/product_repository.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/usecases/get_all_products_usecase.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/usecases/get_product_usecase.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:http/http.dart' as http;

import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common/sqlite_api.dart';

GetIt locator = GetIt.instance;

Future dependencyInjection() async{

  // locator.registerFactory(
  //   () => ProductProvider(
  //     getAllProductsUsecase: locator(),
  //     getProductUsecase: locator(),
  //     inputConverter: locator()
  //   )
  // );
  
  // Casos de uso
  locator.registerLazySingleton(() => GetProductUsecase(repository: locator()));
  locator.registerLazySingleton(() => GetAllProductsUsecase(repository: locator()));

  // Repositorios
  locator.registerLazySingleton<ProductRepositoryInterface>(() => ProductRepositoryImpl(
    remoteDataSource: locator(),
    localDataSource: locator(),
    networkInfo: locator()
  ));

  // Data sources
  locator.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(client: locator()),
  );

  locator.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSourceImpl(database: locator()),
  );

  // Core
  locator.registerLazySingleton(() => InputConverter());
  locator.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(connectionChecker: locator()));

  // External
  sqfliteFfiInit();
  var databaseFactory = databaseFactoryFfi;
  var db = await databaseFactory.openDatabase(inMemoryDatabasePath);
  await createTables(db);
  locator.registerLazySingleton(() => db);
  locator.registerLazySingleton(() => http.Client());
  locator.registerLazySingleton(() => InternetConnectionChecker());

}