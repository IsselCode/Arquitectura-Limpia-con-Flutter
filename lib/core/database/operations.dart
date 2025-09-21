import "package:fake_store_clean_architecture_tdd/core/database/columns.dart";
import "package:fake_store_clean_architecture_tdd/features/products/data/models/product_model.dart";
import "package:sqflite_common/sqlite_api.dart";

// PRODUCT TABLE
class TableProduct {

  static Future<void> createTable(Database database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS ${TableProductColumns.TABLE} (
        ${TableProductColumns.ID} INTEGER PRIMARY KEY UNIQUE,
        ${TableProductColumns.TITLE} TEXT NOT NULL,
        ${TableProductColumns.PRICE} REAL NOT NULL,
        ${TableProductColumns.DESCRIPTION} TEXT NOT NULL,
        ${TableProductColumns.CATEGORY} TEXT NOT NULL,
        ${TableProductColumns.IMAGE} TEXT NOT NULL
      )
    ''');
  }

  static Future<void> addProductAndRating(Database database, ProductModel product) async {

    await database.transaction((txn) async {
      // Insertar el producto en la tabla PRODUCT
      await txn.insert(TableProductColumns.TABLE, {
        TableProductColumns.ID: product.id,
        TableProductColumns.TITLE: product.title,
        TableProductColumns.PRICE: product.price,
        TableProductColumns.DESCRIPTION: product.description,
        TableProductColumns.CATEGORY: product.category,
        TableProductColumns.IMAGE: product.image,
      });

      // Insertar la calificación del producto en la tabla RATING
      await txn.insert(TableRatingColumns.TABLE, {
        TableRatingColumns.PRODUCT_ID: product.id,
        TableRatingColumns.RATE: product.rating.rate,
        TableRatingColumns.COUNT: product.rating.count,
      });

    });

  }

  static Future<List<Map<String, dynamic>>> getProduct(Database database, int productId) async {
    return await database.rawQuery('''
      SELECT * FROM ${TableProductColumns.TABLE}
      JOIN ${TableRatingColumns.TABLE} ON ${TableProductColumns.TABLE}.${TableProductColumns.ID} = ${TableRatingColumns.TABLE}.${TableRatingColumns.PRODUCT_ID}
      WHERE ${TableProductColumns.TABLE}.${TableProductColumns.ID} = ?''', [productId]);
  }

}

// RATING TABLE
class TableRating {

  static Future<void> createTable(Database database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS ${TableRatingColumns.TABLE} (
        ${TableRatingColumns.PRODUCT_ID} INTEGER PRIMARY KEY UNIQUE,
        ${TableRatingColumns.RATE} REAL,
        ${TableRatingColumns.COUNT} INTEGER,
        FOREIGN KEY (${TableRatingColumns.PRODUCT_ID}) REFERENCES ${TableProductColumns.TABLE}(${TableProductColumns.ID})
      )
    ''');
  }

}

Future<void> createTables(Database database) async{
  await TableProduct.createTable(database);
  await TableRating.createTable(database);
}