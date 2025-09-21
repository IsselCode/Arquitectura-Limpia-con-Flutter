# Arquitectura Limpia con Flutter + TDD (Repositorio del Curso)

Este repositorio contiene el código desarrollado durante el curso de **Flutter + Clean Architecture + TDD**.  
La intención es mostrar de manera práctica cómo aplicar los conceptos de **arquitectura limpia** y **desarrollo guiado por pruebas** en un proyecto real.

---

![Vista previa de la app](assets/demo.gif)

---

## 📌 Propósito del Proyecto

El proyecto consiste en una aplicación sencilla para **obtener productos** desde la API pública [FakeStoreAPI](https://fakestoreapi.com/) y permitir su **búsqueda por ID**.  
El objetivo no es la complejidad de la app, sino el proceso de diseño y desarrollo siguiendo buenas prácticas de arquitectura.

---

## 🗂️ Estructura y Etapas del Desarrollo

Durante el curso se fueron creando las siguientes partes paso a paso:

### 1. **Configuración Inicial**
- Creación de un nuevo proyecto en Flutter.
- Organización de carpetas según Clean Architecture.
- Preparación del entorno para ejecutar pruebas unitarias.

### 2. **Capa de Dominio (Domain Layer)**
- Definición de **entidades** (`ProductEntity`).
- Creación de la **abstracción del repositorio**.
- Especificación de **casos de uso** (por ejemplo: `GetAllProducts`, `GetProductById`).
- Desarrollo de pruebas unitarias para cada caso de uso.

### 3. **Capa de Datos (Data Layer)**
- Implementación de **modelos** (`ProductModel`).
- Creación de **RemoteDatasource** para consumir la API.
- Creación de **LocalDatasource** para almacenamiento en caché.
- Implementación del repositorio concreto.
- Pruebas unitarias para asegurarse de que los datos se obtienen correctamente de cada fuente.

### 4. **Capa de Presentación (Presentation Layer)**
- Uso de **Provider** para el manejo del estado.
- Creación de vistas para:
  - Mostrar lista de productos.
  - Buscar productos por ID.
- Conexión de la UI con los casos de uso.

### 5. **Utilidades y Extras**
- Clase para verificar conectividad de red.
- Inyección de dependencias usando `get_it`.
- Conversión de entradas y manejo de errores de manera centralizada.

---

## Estructura del proyecto

```plaintext
└── lib/
    ├── dependency_injection.dart
    ├── main.dart
    ├── core/
    │   ├── utils/
    │   │   └── input_converter.dart
    │   ├── usecases/
    │   │   └── usecase.dart
    │   ├── network/
    │   │   └── network_info.dart
    │   ├── errors/
    │   │   ├── exceptions.dart
    │   │   └── failures.dart
    │   └── database/
    │       ├── columns.dart
    │       └── operations.dart
    └── features/
        └── products/
            ├── presentation/
            │   ├── widgets/
            │   │   ├── appbar.dart
            │   │   └── item_card.dart
            │   ├── providers/
            │   │   └── product_provider.dart
            │   └── screens/
            │       ├── home/
            │       │   ├── home_screen.dart
            │       │   └── components/
            │       │       ├── components.dart
            │       │       ├── home_categories.dart
            │       │       └── home_products.dart
            │       └── details/
            │           ├── details_screen.dart
            │           └── components/
            │               ├── add_to_cart.dart
            │               ├── components.dart
            │               ├── details_counter_fav.dart
            │               ├── details_product_and_title.dart
            │               └── details_product_description.dart
            ├── domain/
            │   ├── usecases/
            │   │   ├── get_all_products_usecase.dart
            │   │   └── get_product_usecase.dart
            │   ├── repositories/
            │   │   └── product_repository.dart
            │   └── entities/
            │       └── product_entity.dart
            └── data/
                ├── repositories/
                │   └── product_repository_impl.dart
                ├── models/
                │   └── product_model.dart
                └── datasources/
                    ├── product_local_data_source.dart
                    └── product_remote_data_source.dart
```

## 🧪 Pruebas (TDD)

Durante el desarrollo se aplicó **TDD** en la capa de dominio y de datos:
- Primero se escribieron las pruebas unitarias para los casos de uso.
- Luego se implementó el código hasta que las pruebas pasaron.
- Finalmente se refactorizó el código manteniendo las pruebas verdes.

Para ejecutar las pruebas:

```bash
flutter test
