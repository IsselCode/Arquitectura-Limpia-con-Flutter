import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/core/errors/exceptions.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_local_data_source.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/data/datasources/product_remote_data_source.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepositoryInterface{

  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo
  });


  @override
  Future<Either<Failure, ProductEntity>> getProduct(int productID) async {

    if (await networkInfo.isConnected){
      try{

        final remoteProduct = await remoteDataSource.getProduct(productID);

        await localDataSource.saveProduct(remoteProduct);

        return Right(remoteProduct);
      } on ServerException {
        return Left(ServerFailure());
      }

    } else {

      try{

        final localProduct = await localDataSource.getProduct(productID);

        return Right(localProduct);

      } on CacheException {

        return Left(CacheFailure());

      }

    }

  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {


    if (await networkInfo.isConnected){

      try{

        List<ProductModel> listProductsRemote = await remoteDataSource.getProducts();
        return Right(listProductsRemote);

      } on ServerException {

        return Left(ServerFailure());

      }

    } else {

      return Left(ServerFailure());

    }

  }

}

