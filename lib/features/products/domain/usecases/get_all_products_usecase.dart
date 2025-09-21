import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:fake_store_clean_architecture_tdd/core/errors/failures.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/repositories/product_repository.dart';

import '../../../../core/usecases/usecase.dart';
import '../entities/product_entity.dart';

class GetAllProductsUsecase implements Usecase<List<ProductEntity>, NoParams> {

  final ProductRepositoryInterface repository;

  GetAllProductsUsecase({
    required this.repository
  });

  @override
  Future<Either<Failure, List<ProductEntity>>> call(NoParams params) async {
    return await repository.getProducts();
  }

}

class NoParams extends Equatable{

  @override
  // TODO: implement props
  List<Object?> get props => [];

}