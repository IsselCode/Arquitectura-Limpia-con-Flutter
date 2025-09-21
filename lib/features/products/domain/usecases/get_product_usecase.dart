import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductUsecase implements Usecase<ProductEntity, Params>{

  final ProductRepositoryInterface repository;

  GetProductUsecase({
    required this.repository
  });

  @override
  Future<Either<Failure, ProductEntity>> call(Params params) async {
    return await repository.getProduct(params.id);
  }

}

class Params extends Equatable {

  final int id;

  const Params({
    required this.id
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}