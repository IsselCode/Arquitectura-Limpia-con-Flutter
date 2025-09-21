import 'dart:convert';

import 'package:fake_store_clean_architecture_tdd/core/errors/exceptions.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/models/product_model.dart';

import 'package:http/http.dart' as http;

abstract class ProductRemoteDataSource {

  Future<ProductModel> getProduct(int productID);
  Future<List<ProductModel>> getProducts();

}

class ProductRemoteDataSourceImpl extends ProductRemoteDataSource{

  final http.Client client;

  ProductRemoteDataSourceImpl({
    required this.client
  });

  @override
  Future<ProductModel> getProduct(int productID) async {
    final url = Uri.https("fakestoreapi.com", "/products/$productID");


    final response = await client.get(url, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200 ){
      final jsonProduct = json.decode(response.body);
      return ProductModel.fromJson(jsonProduct);
    } else{
      throw ServerException();
    }

  }

  @override
  Future<List<ProductModel>> getProducts() async {
    final url = Uri.https("fakestoreapi.com", "/products");

    final response = await client.get(url, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200){
      final jsonProducts = List.from(json.decode(response.body));

      final products = jsonProducts.map((jsonProduct) => ProductModel.fromJson(jsonProduct)).toList();

      return products;
    } else {
      throw ServerException();
    }
  }

}