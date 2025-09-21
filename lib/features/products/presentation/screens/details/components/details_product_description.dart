import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:flutter/material.dart';

class DetailsProductDescription extends StatelessWidget {

  final ProductEntity product;

  const DetailsProductDescription({
    super.key,
    required this.product
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(product.description),
    );
  }
}
