import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/domain/entities/product_entity.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/presentation/providers/product_provider.dart';
import 'package:fake_store_clean_architecture_tdd/features/products/presentation/screens/details/details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

AppBar productsAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0.0,
    actions: [
      IconButton(
          onPressed: () {
            showSearch(context: context, delegate: CustomSearch());
          },
          icon: const Icon(Icons.search)
      ),
      IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shopping_cart)
      ),
      const SizedBox(width: 10,)
    ],
  );
}

class CustomSearch extends SearchDelegate{

  @override
  String? get searchFieldLabel => "Buscar";

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
          onPressed: () {
            query = "";
          },
          icon: const Icon(Icons.clear)
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () {
          close(context, null);
        },
        icon: const Icon(Icons.arrow_back)
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // TODO: Crear instancia de ProductProvider
    final provider = context.read<ProductProvider>();

    return FutureBuilder(
      // TODO Se llama al método getProduct(query) del provider para obtener el producto con el query especificado
      future: provider.getProduct(query),
      builder: (context, snapshot) {
        // TODO: Si no hay datos en el snapshot y la conexión está en estado de espera, se muestra un indicador de progreso centrado en la pantalla
        // TODO: Si no hay datos en el snapshot y la conexión está en estado de completado, se muestra un mensaje indicando que el producto no existe
        if (!snapshot.hasData && snapshot.connectionState == ConnectionState.waiting){
          return const Center(child: CircularProgressIndicator(),);
        } else if (!snapshot.hasData && snapshot.connectionState == ConnectionState.done) {
          return const Center(child: Text("Producto Inexistente"),);
        }

        // Todo: Se asigna el valor de los datos del snapshot a la variable eitherProducts
        Either<String, ProductEntity> eitherProduct = snapshot.data!;

        // Todo: Se utiliza fold en eitherProducts para manejar los dos posibles resultados
        // Todo: Si hay un error, se muestra un widget Text con el mensaje de error
        // Todo: Si el producto está disponible, se muestra un Widget con el producto
        return eitherProduct.fold(
          (l) => Center(child: Text(l),),
          (product) => InkWell(
            onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => DetailsScreen(product: product),)
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  SizedBox(
                    child: Image.network(product.image, fit: BoxFit.scaleDown,),
                    height: 100,
                    width: 100,
                  ),
                  SizedBox(width: 10,),
                  Expanded(child: Text(product.title))
                ],
              ),
            ),
          )
        );

      },
    );

  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const SizedBox();
  }

}