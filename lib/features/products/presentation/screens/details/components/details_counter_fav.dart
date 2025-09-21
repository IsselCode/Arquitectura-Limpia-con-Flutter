import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:flutter/material.dart';

class DetailsCounterFav extends StatefulWidget {

  final ProductEntity product;
  final ValueChanged<int> onChange;
  int quantity;


  DetailsCounterFav({
    super.key,
    required this.product,
    required this.onChange,
    required this.quantity,
  });

  @override
  State<DetailsCounterFav> createState() => _DetailsCounterFavState();
}

class _DetailsCounterFavState extends State<DetailsCounterFav> {
  late int newQuantity;

  @override
  void initState() {
    newQuantity = widget.quantity;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            buildOutlinedButton(
              icon: Icons.remove,
              press: () {
                if (newQuantity > 1) {
                  newQuantity--;
                  setState(() {});
                  widget.onChange(newQuantity);
                }
              }
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                newQuantity.toString().padLeft(2, '0'),
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
            buildOutlinedButton(
              icon: Icons.add,
              press: () {
                newQuantity++;
                setState(() {});
                widget.onChange(newQuantity);
              },
            )
          ],
        ),
        Container(
          padding: const EdgeInsets.all(6.0),
          width: 48.0,
          height: 48.0,
          decoration: const BoxDecoration(
            color: Color(0xFFFF6464),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.favorite),
        ),
      ],
    );
  }
}


Widget buildOutlinedButton({IconData? icon, Function()? press}) {
  return SizedBox(
    width: 48,
    height: 32,
    child: OutlinedButton(
      style: ButtonStyle(
        shape: MaterialStateProperty.all(RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(13.0))),
          padding: MaterialStateProperty.all<EdgeInsetsGeometry?>(EdgeInsets.zero)
      ),
      onPressed: press,
      child: Icon(icon, color: Colors.black)
    ),
  );
}