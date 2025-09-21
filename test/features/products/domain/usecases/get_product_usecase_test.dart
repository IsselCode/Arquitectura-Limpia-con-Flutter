import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/repositories/product_repository.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/usecases/get_product_usecase.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import "package:flutter_test/flutter_test.dart";

import 'get_product_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ProductRepositoryInterface>()])
void main(){

  late GetProductUsecase usecase;
  late MockProductRepositoryInterface mockProductRepository;

  setUp(() {
    mockProductRepository = MockProductRepositoryInterface();
    usecase = GetProductUsecase(repository: mockProductRepository);
  });

  const int testProductId = 1;

  final testProduct = ProductEntity(
      id: 1,
      title: "Producto de prueba",
      price: 15.99,
      description: "Descripcion del producto",
      category: "categoria",
      image: "",
      rating: RatingEntity(count: 5, rate: 4.8)
  );

  test(
      "getting_product",
      () async {

        when(mockProductRepository.getProduct(testProductId))
            .thenAnswer((realInvocation) async => Right(testProduct));

        final result = await usecase(const Params(id: testProductId));

        expect(result, Right(testProduct));

        verify(mockProductRepository.getProduct(testProductId));

        verifyNoMoreInteractions(mockProductRepository);

  });

}








