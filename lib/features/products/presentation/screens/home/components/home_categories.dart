import 'package:flutter/material.dart';

final List categories = [
"electronics",
"jewelery",
"men's clothing",
"women's clothing"
];

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: SizedBox(
        height: 30,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return ItemCategory(index: index);
          },
        ),
      ),
    );
  }
}


class ItemCategory extends StatelessWidget {

  final int index;

  const ItemCategory({
    super.key,
    required this.index
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          categories[index],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );  }



}