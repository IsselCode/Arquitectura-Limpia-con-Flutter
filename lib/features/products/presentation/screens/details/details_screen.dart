import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/presentation/screens/details/components/components.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/presentation/screens/details/components/details_counter_fav.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/presentation/screens/details/components/details_product_description.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/presentation/widgets/appbar.dart';
import 'package:flutter/material.dart';

import 'components/add_to_cart.dart';
import 'components/details_product_and_title.dart';

class DetailsScreen extends StatelessWidget {
  final ProductEntity product;

  const DetailsScreen({
    super.key,
    required this.product
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(230, 230, 230, 1),
      appBar: productsAppBar(context),
      body: _Body(product: product,),
    );
  }
}

class _Body extends StatefulWidget {

  final ProductEntity product;

  _Body({
    super.key,
    required this.product
  });

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(top: size.height * 0.32),
            padding: EdgeInsets.only(
              top: size.height * 0.15,
              left: 20,
              right: 20
            ),
            height: 550.0,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25)
              )
            ),
            child: Column(
              children: [
                DetailsProductDescription(product: widget.product),
                const SizedBox(height: 10,),
                DetailsCounterFav(
                  product: widget.product,
                  quantity: quantity,
                  onChange: (newQuantity) {
                    quantity = newQuantity;
                    setState(() {});
                  }
                ),
                const SizedBox(height: 10,),
                DetailsAddToCart(quantity: quantity, product: widget.product,)
              ],
            ),
          ),
          DetailsProductAndTitle(product: widget.product,)
        ],
      ),
    );
  }
}
