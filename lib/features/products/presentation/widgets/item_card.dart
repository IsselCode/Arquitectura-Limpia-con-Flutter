import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ItemCard extends StatelessWidget {

  final ProductEntity product;
  final Function() press;

  const ItemCard({
    super.key,
    required this.product,
    required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                // color: Colors.black12,
                borderRadius: BorderRadius.circular(16)
              ),
              child: Hero(tag: "${product.id}", child: Image.network(product.image),),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20 / 4),
            child: Text("${product.title}", style: GoogleFonts.roboto(color: Colors.grey, fontSize: 16), maxLines: 2,),
          ),
          Text("\$ ${product.price}", style: GoogleFonts.roboto(fontWeight: FontWeight.bold, fontSize: 16),)
        ],
      ),
    );
  }
}
