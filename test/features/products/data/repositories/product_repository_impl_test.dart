import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/core/errors/exceptions.dart';
import 'package:fake_store_clean_architecture_tdd/core/errors/failures.dart';
import 'package:fake_store_clean_architecture_tdd/core/network/network_info.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_local_data_source.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_remote_data_source.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/models/product_model.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/repositories/product_repository_impl.dart';
import 'package:mockito/annotations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'product_repository_impl_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<ProductRemoteDataSource>(),
  MockSpec<ProductLocalDataSource>(),
  MockSpec<NetworkInfo>()]
)
void main(){

  late ProductRepositoryImpl repository;
  late MockProductRemoteDataSource mockProductRemoteDataSource;
  late MockProductLocalDataSource mockProductLocalDataSource;
  late MockNetworkInfo mockNetworkInfo;

  setUp(() {
    mockProductRemoteDataSource = MockProductRemoteDataSource();
    mockProductLocalDataSource = MockProductLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();
    repository = ProductRepositoryImpl(
      remoteDataSource: mockProductRemoteDataSource,
      localDataSource: mockProductLocalDataSource,
      networkInfo: mockNetworkInfo
    );
  });

  group("obtener producto individual", () {

    const productID = 9;

    const productModelTest = ProductModel(
        id: 9,
        title: "WD 2TB Elements Portable External Hard Drive - USB 3.0 ",
        price: 64,
        description: "USB 3.0 and USB 2.0 Compatibility Fast data transfers Improve PC Performance High Capacity; Compatibility Formatted NTFS for Windows 10, Windows 8.1, Windows 7; Reformatting may be required for other operating systems; Compatibility may vary depending on user’s hardware configuration and operating system",
        category: "electronics",
        image: "https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg",
        rating: Rating(rate: 3.3, count: 203)
    );

    const productModel = productModelTest;

    test(
        "Comprobar si se está verificando que el dispositivo está en linea",
        () async {

          when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);

          repository.getProduct(productID);

          verify(mockNetworkInfo.isConnected);

        }
    );

    group("El dispositivo está en linea", () {

      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      });

      test("Devolver datos remotos cuando la llamada a la fuente remota sea exitosa", () async{

        when(mockProductRemoteDataSource.getProduct(any))
            .thenAnswer((realInvocation) async => productModelTest);

        final result = await repository.getProduct(productID);

        verify(mockProductRemoteDataSource.getProduct(productID));

        expect(result, equals(const Right(productModel)));

      });

      test("Almacenar en caché los datos localmente cuando la llamada a la fuente remota sea exitosa", () async{

        when(mockProductRemoteDataSource.getProduct(any))
            .thenAnswer((realInvocation) async => productModelTest);

        await repository.getProduct(productID);

        verify(mockProductRemoteDataSource.getProduct(productID));

        verify(mockProductLocalDataSource.saveProduct(productModel));

      });

      test("Devolver error del servidor cuando la llamada a la fuente remota no es exitosa", () async{

        when(mockProductRemoteDataSource.getProduct(any))
            .thenThrow(ServerException());

        final result = await repository.getProduct(productID);

        verify(mockProductRemoteDataSource.getProduct(productID));

        verifyZeroInteractions(mockProductLocalDataSource);

        expect(result, equals(Left(ServerFailure())));

      });

    });

    group("El dispositivo no está en linea", () {

      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      });

      test("Devolver datos almacenados en cache localmente cuando los datos estén presentes",
        () async {

          when(mockProductLocalDataSource.getProduct(any))
              .thenAnswer((realInvocation) async => productModelTest);

          final result = await repository.getProduct(productID);

          verifyZeroInteractions(mockProductRemoteDataSource);

          verify(mockProductLocalDataSource.getProduct(productID));

          expect(result, equals(const Right(productModel)));

      });

      test("devolver CacheFailure cuando no haya datos presentes en caché",
        () async {

          when(mockProductLocalDataSource.getProduct(any))
              .thenThrow(CacheException());

          final result = await repository.getProduct(productID);

          verifyZeroInteractions(mockProductRemoteDataSource);

          verify(mockProductLocalDataSource.getProduct(productID));

          expect(result, equals(Left(CacheFailure())));

      });

    });

  });

  group("obtener todos los productos", () {

    const listProductModelTest = [ProductModel(
        id: 9,
        title: "WD 2TB Elements Portable External Hard Drive - USB 3.0 ",
        price: 64,
        description: "USB 3.0 and USB 2.0 Compatibility Fast data transfers Improve PC Performance High Capacity; Compatibility Formatted NTFS for Windows 10, Windows 8.1, Windows 7; Reformatting may be required for other operating systems; Compatibility may vary depending on user’s hardware configuration and operating system",
        category: "electronics",
        image: "https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg",
        rating: Rating(rate: 3.3, count: 203)
    )];

    const listProductModel = listProductModelTest;

    test(
        "Comprobar si se está verificando que el dispositivo está en linea",
            () async {

          when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);

          repository.getProducts();

          verify(mockNetworkInfo.isConnected);

        }
    );

    group("El dispositivo está en linea", () {

      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      });

      test("Devolver datos remotos cuando la llamada a la fuente remota sea exitosa", () async{

        when(mockProductRemoteDataSource.getProducts())
            .thenAnswer((realInvocation) async => listProductModelTest);

        final result = await repository.getProducts();

        verify(mockProductRemoteDataSource.getProducts());

        expect(result, equals(const Right(listProductModel)));

      });

      test("Devolver error del servidor cuando la llamada a la fuente remota no es exitosa", () async{

        when(mockProductRemoteDataSource.getProducts())
            .thenThrow(ServerException());

        final result = await repository.getProducts();

        verify(mockProductRemoteDataSource.getProducts());

        verifyZeroInteractions(mockProductLocalDataSource);

        expect(result, equals(Left(ServerFailure())));

      });

    });

  });

}