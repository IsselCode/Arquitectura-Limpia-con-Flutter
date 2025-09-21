import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';

abstract class ProductRepositoryInterface{

  Future<Either<Failure, ProductEntity>> getProduct(int productID);
  Future<Either<Failure, List<ProductEntity>>> getProducts();

}



