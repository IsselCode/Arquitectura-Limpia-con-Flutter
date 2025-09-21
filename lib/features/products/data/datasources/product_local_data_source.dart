import 'package:fake_store_clean_architecture_tdd/core/database/operations.dart';
import 'package:fake_store_clean_architecture_tdd/core/errors/exceptions.dart';
import 'package:sqflite_common/sqlite_api.dart';

import '../models/product_model.dart';

abstract class ProductLocalDataSource {

  Future<ProductModel> getProduct(int productID);
  Future<void> saveProduct(ProductModel productModel);

}

class ProductLocalDataSourceImpl implements ProductLocalDataSource{

  late Database database;

  ProductLocalDataSourceImpl({
    required this.database
  });

  @override
  Future<ProductModel> getProduct(int productID) async {

    final result = await TableProduct.getProduct(database, productID);

    if (result.isNotEmpty){
      final productJson = List.from(result).first;

      Map<String, dynamic> product = Map.from(productJson);

      Map<String, dynamic> ratingMap = {
        "rate": product["rate"],
        "count": product["count"]
      };

      product.remove("rate");
      product.remove("count");
      product.remove("product_id");

      product["rating"] = ratingMap;

      final ProductModel productModel = ProductModel.fromJson(product);

      return productModel;
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveProduct(ProductModel productModel) async{
    try{
      await TableProduct.addProductAndRating(database, productModel);
    } catch (e) {}
  }



}