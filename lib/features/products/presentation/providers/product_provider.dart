import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/usecases/get_all_products_usecase.dart';
import 'package:flutter/material.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/utils/input_converter.dart';
import '../../domain/usecases/get_product_usecase.dart';

const SERVER_FAILURE_MESSAGE = "Server Failure";
const CACHE_FAILURE_MESSAGE = "Cache Failure";
const INVALID_INPUT_FAILURE_MESSAGE = "Entrada no válida: el número debe ser mayor a 0.";

class ProductProvider extends ChangeNotifier {

  final GetAllProductsUsecase getAllProductsUsecase;
  final GetProductUsecase getProductUsecase;
  final InputConverter inputConverter;

  ProductProvider({
    required this.getAllProductsUsecase,
    required this.getProductUsecase,
    required this.inputConverter,
  });

  List<ProductEntity> products = <ProductEntity>[];

  Future<Either<String, ProductEntity>> getProduct(String idString) async{
    final Either<Failure, int> inputEither = inputConverter.stringToInt(idString);

    return inputEither.fold(
      (l) => const Left(INVALID_INPUT_FAILURE_MESSAGE),
      (r) async {
        final Either<Failure, ProductEntity> usecase = await getProductUsecase.call(Params(id: r));

        return usecase.fold(
            (l) => Left(l is ServerFailure ? SERVER_FAILURE_MESSAGE : CACHE_FAILURE_MESSAGE),
            (product) => Right(product)
        );
      }
    );

  }

  Future<Either<String, List<ProductEntity>>> getAllProducts() async{

    if (products.isNotEmpty) {
      return Right(products);
    }

    final Either<Failure, List<ProductEntity>> usecase = await getAllProductsUsecase.call(NoParams());

    return usecase.fold(
      (l) => Left(l is ServerFailure ? SERVER_FAILURE_MESSAGE : CACHE_FAILURE_MESSAGE),
      (r) {
        products = List.from(r);
        return Right(r);
      }
    );

  }

}