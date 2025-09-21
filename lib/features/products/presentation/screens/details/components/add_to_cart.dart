import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsAddToCart extends StatelessWidget {

  final ProductEntity product;
  final int quantity;

  const DetailsAddToCart({
    super.key,
    required this.quantity,
    required this.product
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 20),
            height: 58,
            width: 58,
            decoration: BoxDecoration(
              border: Border.all(color: const Color.fromRGBO(230, 230, 230, 1)),
              borderRadius: BorderRadius.circular(18)
            ),
            child: IconButton(
              onPressed: () {

              },
              icon: const Icon(Icons.add_shopping_cart),
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 58,
              child: TextButton(
                onPressed: () {
                  print("Agregar ${quantity} elementos");
                },
                child: Text("Buy now", style: GoogleFonts.roboto(fontSize: 17, fontWeight: FontWeight.bold),),
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all<Color>(const Color.fromRGBO(230, 230, 230, 1)),
                  shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)))
                ),
              ),
            )
          )
        ],
      ),
    );
  }
}
