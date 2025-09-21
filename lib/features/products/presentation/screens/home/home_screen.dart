import 'package:fake_store_clean_architecture_tdd/features/products/presentation/widgets/appbar.dart';
import 'package:flutter/material.dart';

import 'components/components.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: productsAppBar(context),
      body: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeCategories(),
          HomeProducts(),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }

}
