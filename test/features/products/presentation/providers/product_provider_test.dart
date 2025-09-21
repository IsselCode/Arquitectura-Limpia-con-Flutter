import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/core/errors/failures.dart';
import 'package:fake_store_clean_architecture_tdd/core/utils/input_converter.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/usecases/get_all_products_usecase.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/usecases/get_product_usecase.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/presentation/providers/product_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'product_provider_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GetAllProductsUsecase>(),
  MockSpec<GetProductUsecase>(),
  MockSpec<InputConverter>(),
])
void main() {

  late ProductProvider provider;
  late MockGetAllProductsUsecase mockGetAllProductsUsecase;
  late MockGetProductUsecase mockGetProductUsecase;
  late MockInputConverter mockInputConverter;

  setUp(() {
    mockGetAllProductsUsecase = MockGetAllProductsUsecase();
    mockGetProductUsecase = MockGetProductUsecase();
    mockInputConverter = MockInputConverter();

    provider = ProductProvider(
      getAllProductsUsecase: mockGetAllProductsUsecase,
      getProductUsecase: mockGetProductUsecase,
      inputConverter: mockInputConverter
    );
  });

  group("GetProduct", () {

    // constante del id del producto para la prueba
    const testIdProduct = "9";

    // variable final que contiene la constante convertida a entero
    final testIdInt = int.parse(testIdProduct);

    // instancia de la entidad del producto
    const testProductEntity = ProductEntity(
        id: 9,
        title: "WD 2TB Elements Portable External Hard Drive - USB 3.0 ",
        price: 64,
        description: "USB 3.0 and USB 2.0 Compatibility Fast data transfers Improve PC Performance High Capacity; Compatibility Formatted NTFS for Windows 10, Windows 8.1, Windows 7; Reformatting may be required for other operating systems; Compatibility may vary depending on user’s hardware configuration and operating system",
        category: "electronics",
        image: "https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg",
        rating: RatingEntity(
          count: 203,
          rate: 3.3
        )
    );

    test("debe llamar a InputConverter para validar y convertir la cadena a un entero", () async {
      when(mockInputConverter.stringToInt(any))
          .thenAnswer((_) => Right(testIdInt));

      when(mockGetProductUsecase(any))
        .thenAnswer((_) async => const Right(testProductEntity));

      await provider.getProduct(testIdProduct);

      verify(mockInputConverter.stringToInt(testIdProduct));
    });

    test("debe devolver un mensaje de error cuando la entrada no es válida", () async {
      when(mockInputConverter.stringToInt(any))
          .thenReturn(Left(InvalidInputFailure()));

      final result = await provider.getProduct(testIdProduct);

      expect(result, Left(INVALID_INPUT_FAILURE_MESSAGE));

    });

    test("debe obtener datos del caso de uso", () async {
      when(mockInputConverter.stringToInt(any))
          .thenAnswer((_) => Right(testIdInt));

      when(mockGetProductUsecase(any))
          .thenAnswer((_) async => const Right(testProductEntity));

      await provider.getProduct(testIdProduct);

      verify(mockGetProductUsecase(Params(id: testIdInt)));

    });

    test("Deberia de devolver un Right<ProductEntity>", () async {
      when(mockInputConverter.stringToInt(any))
          .thenAnswer((_) => Right(testIdInt));

      when(mockGetProductUsecase(any))
          .thenAnswer((_) async => const Right(testProductEntity));

      final result = await provider.getProduct(testIdProduct);

      expect(result, const Right(testProductEntity));

      verify(mockGetProductUsecase(Params(id: testIdInt)));

    });

    test("Deberia devolver mensaje de error cuando falla la obtencion de datos", () async {
      when(mockInputConverter.stringToInt(any))
          .thenAnswer((_) => Right(testIdInt));

      when(mockGetProductUsecase(any))
          .thenAnswer((_) async => Left(ServerFailure()));

      final result = await provider.getProduct(testIdProduct);

      expect(result, Left(SERVER_FAILURE_MESSAGE));

      verify(mockGetProductUsecase(Params(id: testIdInt)));

    });

    test("Deberia devolver mensaje de error cuando falla la obtencion de datos", () async {
      when(mockInputConverter.stringToInt(any))
          .thenAnswer((_) => Right(testIdInt));

      when(mockGetProductUsecase(any))
          .thenAnswer((_) async => Left(CacheFailure()));

      final result = await provider.getProduct(testIdProduct);

      expect(result, Left(CACHE_FAILURE_MESSAGE));

      verify(mockGetProductUsecase(Params(id: testIdInt)));

    });

  });

  tearDown(() => provider.products.clear());

  group("GetAllProducts", () {

    // lista que contiene productos para la prueba
    const listTestProductEntity = [ProductEntity(
        id: 9,
        title: "WD 2TB Elements Portable External Hard Drive - USB 3.0 ",
        price: 64,
        description: "USB 3.0 and USB 2.0 Compatibility Fast data transfers Improve PC Performance High Capacity; Compatibility Formatted NTFS for Windows 10, Windows 8.1, Windows 7; Reformatting may be required for other operating systems; Compatibility may vary depending on user’s hardware configuration and operating system",
        category: "electronics",
        image: "https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg",
        rating: RatingEntity(
            count: 203,
            rate: 3.3
        )
    )];

    test("Deberia devolver los productos guardados cuando los hay, sin tener interaccion con el caso de uso", () async {

      // Añadimos los productos esperados a la lista de productos del provider
      provider.products = List.from(listTestProductEntity);

      // llamamos a la funcion para obtener todos los productos
      final result = await provider.getAllProducts();

      // Esperamos que la lista de productos del provider esté vacía
      expect(provider.products, isNotNull);
      // Tambien esperamos que el resultado devuelto de la llamada a la funcion
      // sean los mismos productos de la lista de productos creada
      expect(result, Right(provider.products));

      // Verificamos que no haya ninguna interaccion con el caso de uso
      // Ya que si hay productos no deberiamos de hacer la peticion a la API nuevamente
      verifyZeroInteractions(mockGetAllProductsUsecase);

    });

    test("Debe obtener lista de productos del caso de uso ", () async {

      // Configuramos el comportamiento a la llamada del caso de uso
      // para que nos devuelva un Right con la lsita de productos que creamos para la prueba
      when(mockGetAllProductsUsecase(NoParams()))
          .thenAnswer((_) async => const Right(listTestProductEntity));

      // llamamos al metodo para obtener todos los productos
      await provider.getAllProducts();

      // verificamos que se haya llamado al caso de uso correctamente
      verify(mockGetAllProductsUsecase(NoParams()));

    });

    test("Deberia de devolver un Right<List<ProductEntity>>", () async {

      when(mockGetAllProductsUsecase(NoParams()))
          .thenAnswer((_) async => const Right(listTestProductEntity));

      final result = await provider.getAllProducts();

      expect(provider.products, equals(listTestProductEntity));
      expect(result, const Right(listTestProductEntity));

      verify(mockGetAllProductsUsecase(NoParams()));

    });

    test("Deberia devolver mensaje de error cuando falla la obtencion de datos", () async {
      when(mockGetAllProductsUsecase(any))
          .thenAnswer((_) async => Left(ServerFailure()));

      final result = await provider.getAllProducts();

      expect(result, const Left(SERVER_FAILURE_MESSAGE));

      verify(mockGetAllProductsUsecase(NoParams()));
    });

    test("Deberia devolver mensaje de error cuando falla la obtencion de datos", () async {
      when(mockGetAllProductsUsecase(any))
          .thenAnswer((_) async => Left(CacheFailure()));

      final result = await provider.getAllProducts();

      expect(result, const Left(CACHE_FAILURE_MESSAGE));

      verify(mockGetAllProductsUsecase(NoParams()));

    });

  });



}