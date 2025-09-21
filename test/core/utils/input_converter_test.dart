import 'package:dartz/dartz.dart';
import 'package:fake_store_clean_architecture_tdd/core/utils/input_converter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late InputConverter inputConverter;

  setUp(() {
    inputConverter = InputConverter();
  });

  group('StringToInt', () {
    test(
      'debería devolver un número entero cuando la cadena representa un número entero',
          () async {
        // arrange
        final str = '123';
        // act
        final result = inputConverter.stringToInt(str);
        // assert
        expect(result, const Right(123));
      },
    );

    test(
      'debería devolver un error cuando la cadena no es un número entero',
          () async {
        // arrange
        final str = 'abc';
        // act
        final result = inputConverter.stringToInt(str);
        // assert
        expect(result, Left(InvalidInputFailure()));
      },
    );

    test(
      'Deberia devolver una falla cuando el string es un entero negativo',
          () async {
        // arrange
        final str = '-123';
        // act
        final result = inputConverter.stringToInt(str);
        // assert
        expect(result, Left(InvalidInputFailure()));
      },
    );

  });
}