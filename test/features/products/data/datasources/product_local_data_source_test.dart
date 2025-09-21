import 'dart:convert';

import 'package:fake_store_clean_architecture_tdd/core/database/columns.dart';
import 'package:fake_store_clean_architecture_tdd/core/database/operations.dart';
import 'package:fake_store_clean_architecture_tdd/core/errors/exceptions.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_local_data_source.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sqflite_common/sqlite_api.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../../fixtures/fixture_reader.dart';

void main(){

  late ProductLocalDataSourceImpl dataSource;
  late Database database;

  // Configura sqflite_common_ffi para la prueba de flutter
  setUp(() async {
    // Iniciar
    sqfliteFfiInit();

    // Cambiar la fábrica predeterminada para llamadas de pruebas unitarias para SQFlite
    database = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);

    // Crear tablas producto
    await createTables(database);

    dataSource = ProductLocalDataSourceImpl(database: database);
  });

  tearDownAll(() async {
    await database.delete("product");
    await database.delete("rating");
  });

  test("Debería retornar un objeto ProductModel si está almacenado en caché", () async {
    // Definir constante del id del producto
    const productId = 9;

    // Obtener el json del producto
    final cachedProductJson = List.from(json.decode(fixture("product_cached.json"))).first;

    // Definir ProductModel
    final ProductModel expectedProductModel = ProductModel.fromJson(cachedProductJson);

    // Guardar producto
    await TableProduct.addProductAndRating(database, expectedProductModel);

    // Llamar a getProduct de la fuente de datos
    final result = await dataSource.getProduct(productId);

    // Verificar que sean iguales
    expect(result, equals(expectedProductModel));
  });

  test("Deberia devolver un error cuando no hay un valor en caché", () async {

    await database.execute('''DELETE FROM ${TableProductColumns.TABLE}''');
    await database.execute('''DELETE FROM ${TableRatingColumns.TABLE}''');

    const productId = 9;

    final call = dataSource.getProduct;

    expect(() => call(productId), throwsA(TypeMatcher<CacheException>()));

  });
  
  test("debería llamar a saveProduct correctamente sin lanzar excepciones", () async {

    const ProductModel productModel = ProductModel(
        id: 8,
        title: "Titulo",
        price: 5.5,
        description: "descripcion",
        category: "prueba",
        image: "image",
        rating: Rating(
          rate: 3.3,
          count: 5
        )
    );
    
    dataSource.saveProduct(productModel);

    await expectLater(
      dataSource.saveProduct(productModel),
      completes,
    );
    
  });

}