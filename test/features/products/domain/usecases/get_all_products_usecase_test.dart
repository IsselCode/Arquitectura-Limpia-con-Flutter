import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/usecases/get_all_products_usecase.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_test/flutter_test.dart';

import 'get_product_usecase_test.mocks.dart';

void main(){

  late GetAllProductsUsecase usecase;
  late MockProductRepositoryInterface mockProductRepository;

  setUp(() {
    mockProductRepository = MockProductRepositoryInterface();
    usecase = GetAllProductsUsecase(repository: mockProductRepository);
  });

  const testProduct = ProductEntity(
      id: 1,
      title: "Producto de prueba",
      price: 15.99,
      description: "Descripcion del producto",
      category: "categoria",
      image: "dfsdf",
      rating: RatingEntity(count: 5, rate: 4.8)
  );
  
  test(
  "getting_all_products",
  () async {

    when(mockProductRepository.getProducts())
        .thenAnswer((realInvocation) async => const Right([testProduct]));

    final result = await usecase(NoParams());

    expect(result, const Right([testProduct]));

    verify(mockProductRepository.getProducts());

    verifyNoMoreInteractions(mockProductRepository);

  });

}








