import 'dart:ffi';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/utils/input_converter.dart';

void main() {
  late InputConverter inputConverter;
  late dynamic testInput;
  setUp(() {
    inputConverter = InputConverter();
  });
  group("Testing conversion process from string to int", () {
    test('should return true if the string is an unsigned integer.', () async {
      // arrange
      // act
      testInput = "43564";
      final expectedInteger = inputConverter.StringToUnsignedInteger(testInput);
      // assert
      expect(expectedInteger, Right(43564));
    });
    test(
      'Should return false if the string is not an unsigned integer.',
      () async {
        // arrange

        // act
        testInput = "abcs";
        final expectedInteger = inputConverter.StringToUnsignedInteger(
          testInput,
        );

        expect(expectedInteger, Left(StringToIntegerConversionFailure([])));
      },
    );
    test('Should return false if the string is a negative integer.', () async {
      // arrange
      // act
      testInput = "-1234";

      final expectedInteger = inputConverter.StringToUnsignedInteger(testInput);
      // assert
      expect(expectedInteger, Left(StringToIntegerConversionFailure([])));
    });
  });
}
