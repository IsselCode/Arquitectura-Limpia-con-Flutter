import 'dart:convert';
import 'dart:io';

import 'package:fake_store_clean_architecture_tdd/core/errors/exceptions.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_remote_data_source.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../../fixtures/fixture_reader.dart';
import 'product_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main(){

  late ProductRemoteDataSourceImpl dataSource;
  late MockClient mockClient;

  setUp(() {
    mockClient = MockClient();
    dataSource = ProductRemoteDataSourceImpl(client: mockClient);
  });

  group("getProduct", () {

    // Se define una constante 'testIdProduct' con valor 1 para usarla en la prueba.
    const testIdProduct = 1;

    // Se define una variable 'testProductModel' con el valor de un ProductModel obtenido desde el archivo json
    final testProductModel = ProductModel.fromJson(json.decode(fixture('product.json')));

    test("Debe realizar una solicitud GET en una URL con el id del producto y con el encabezado aplicación/json", () async{

      // Se establece un mock para simular una solicitud GET usando un cliente HTTP mock.
      // Cuando se llame al método 'get' del cliente mock con cualquier URL y cualquier encabezado,
      // se devolverá una respuesta HTTP simulada con un archivo JSON de producto y el código de estado 200.
      when(mockClient.get(any, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response(fixture('product.json'), 200, headers: {HttpHeaders.contentTypeHeader: 'application/json; charset=utf-8'}),
      );

      // Se llama al método 'getProduct' del objeto 'dataSource' para probarlo.
      dataSource.getProduct(testIdProduct);

      // Se construye la URL a la que se espera que se haga la solicitud GET.
      final url = Uri.https("fakestoreapi.com", "/products/$testIdProduct");

      // Se verifica que se haya llamado al método 'get' del cliente mock con la URL construida y el encabezado 'Content-Type' como 'application/json'.
      verify(await mockClient.get(url, headers: {'Content-Type': 'application/json'},));

    });

    test('debería devolver ProductModel cuando el código de respuesta sea exitoso', () async {

        // Se establece un mock para simular una solicitud GET utilizando un cliente HTTP mock.
        // Cuando se llame al método 'get' del cliente mock con cualquier URL y cualquier encabezado,
        // se devolverá una respuesta HTTP simulada con un archivo JSON de producto y el código de estado 200.
        when(mockClient.get(any, headers: anyNamed('headers'))).thenAnswer(
              (_) async => http.Response(fixture('product.json'), 200, headers: {HttpHeaders.contentTypeHeader: 'application/json; charset=utf-8'}),
        );

        // Se llama a la función 'getProduct' del objeto 'dataSource' y se espera que devuelva un resultado.
        final result = await dataSource.getProduct(testIdProduct);

        // Se verifica si el resultado devuelto es igual al 'testProductModel' esperado.
        expect(result, equals(testProductModel));

      });

    test('debería lanzar un ServerException cuando el código de respuesta sea 404 u otro', () async {

        when(mockClient.get(any, headers: anyNamed('headers'))).thenAnswer(
              (_) async => http.Response('¡Opps! Algo salió mal', 404),
        );

        final call = dataSource.getProduct;

        expect(() => call(testIdProduct), throwsA(TypeMatcher<ServerException>()));
    });

  });

  group("getProducts", () {

    // Se lee el contenido del archivo "products.json" y se decodifica el JSON en una lista de productos.
    final jsonProducts = List.from(json.decode(fixture("products.json")));

    // Se utiliza la función 'map' para convertir cada objeto JSON en un objeto de tipo 'ProductModel' y se guarda en una lista.
    final testProducts = jsonProducts.map((jsonProduct) => ProductModel.fromJson(jsonProduct)).toList();

    test("Debe realizar una solicitud GET una URL con el encabezado aplicación/json", () async{

      // Se establece un mock para simular una solicitud GET utilizando un cliente HTTP mock.
      // Cuando se llame al método 'get' del cliente mock con cualquier URL y cualquier encabezado,
      // se devolverá una respuesta HTTP simulada con un archivo JSON de producto y el código de estado 200.
      when(mockClient.get(any, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response(fixture('products.json'), 200, headers: {HttpHeaders.contentTypeHeader: 'application/json; charset=utf-8'}),
      );

      dataSource.getProducts();

      final url = Uri.https("fakestoreapi.com", "/products");

      verify(await mockClient.get(url, headers: {'Content-Type': 'application/json'},));

    });

    test('debería devolver una lista de ProductModel cuando el código de respuesta sea exitoso', () async {

      // Se establece un mock para simular una solicitud GET utilizando un cliente HTTP mock.
      // Cuando se llame al método 'get' del cliente mock con cualquier URL y cualquier encabezado,
      // se devolverá una respuesta HTTP simulada con un archivo JSON de productos y el código de estado 200.
      when(mockClient.get(any, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response(fixture('products.json'), 200, headers: {HttpHeaders.contentTypeHeader: 'application/json; charset=utf-8'}),
      );

      // Se llama a la función 'getProducts' del objeto 'dataSource' y se espera que devuelva un resultado.
      final result = await dataSource.getProducts();

      // Se verifica si el resultado devuelto es igual a la lista de productos de prueba 'testProducts'.
      expect(result, equals(testProducts));

    });

    test('debería lanzar un ServerException cuando el código de respuesta sea 404 u otro', () async {

      // Se establece un mock para simular una solicitud GET utilizando un cliente HTTP mock.
      // Cuando se llame al método 'get' del cliente mock con cualquier URL y cualquier encabezado,
      // se devolverá una respuesta HTTP simulada con un mensaje de error y el código de estado 404.
      when(mockClient.get(any, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response('¡Opps! Algo salió mal', 404),
      );

      // Se asigna la función 'getProducts' del objeto 'dataSource' a la variable 'call'.
      final call = dataSource.getProducts;

      // Se espera que llamar a la función lance una excepción de tipo 'ServerException'.
      expect(() => call(), throwsA(TypeMatcher<ServerException>()));
    });

  });

}