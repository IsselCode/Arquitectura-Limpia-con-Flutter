import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../domain/entities/product_entity.dart';
import '../../../providers/product_provider.dart';
import '../../../widgets/item_card.dart';
import '../../details/details_screen.dart';

class HomeProducts extends StatelessWidget {
  const HomeProducts({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Crear instancia de ProductProvider
    final provider = context.read<ProductProvider>();
    // final provider = GetIt.instance<ProductProvider>();

    return FutureBuilder(
      // Todo: Se llama al método getAllProducts() del provider para obtener todos los productos haciendo uso de FutureBuilder
      future: provider.getAllProducts(),
      builder: (context, snapshot) {

        // Todo: Si no hay datos disponibles en el snapshot, se muestra un indicador de progreso centrado en la pantalla
        if (!snapshot.hasData){
          return const Center(child: CircularProgressIndicator());
        }

        // Todo: Se asigna el valor de los datos del snapshot a la variable eitherProducts
        Either<String, List<ProductEntity>> eitherProducts = snapshot.data!;

        // Todo: Se utiliza fold en eitherProducts para manejar los dos posibles resultados:
        // Todo: Si hay un error, se muestra un widget Text con el mensaje de error
        // Todo: Si hay productos disponibles, se muestra un GridView con los productos
        return eitherProducts.fold(
          (l) => Text(l),
          (products) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20
                ),
                itemCount: products.length,
                itemBuilder: (context, index) => ItemCard(
                  product: products[index],
                  press: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(product: products[index],),
                    )
                  )
                ),
              ),
            ),
         )
        );
      },
    );
  }
}