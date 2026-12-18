import 'package:flutter_test/flutter_test.dart';
import 'package:number_trivia_app/core/error/failures.dart';

void main() {
  late ServerFailure serverFailure;
  late CacheFailure cacheFailure;
  late StringToIntegerConversionFailure conversionFailure;
  late UnsignedIntegerFailure unsignedIntegerFailure;
  setUp(() {
    serverFailure = ServerFailure([]);
    cacheFailure = CacheFailure([]);
    conversionFailure = StringToIntegerConversionFailure([]);
    unsignedIntegerFailure = UnsignedIntegerFailure([]);
  });
  group("Testing that all failures extend failure.", () {
    test('Should verify that ServerFailure is a failure.', () async {
      // arrange

      // act

      // assert
      expect(serverFailure, TypeMatcher<Failure>());
    });
    test('Should verify that CacheFailure is a failure.', () async {
      // arrange

      // act

      // assert
      expect(cacheFailure, TypeMatcher<CacheFailure>());
    });
    test(
      'Should verify that StringToIntegerConversionFailure is a failure.',
      () async {
        // arrange

        // act

        // assert
        expect(
          conversionFailure,
          TypeMatcher<StringToIntegerConversionFailure>(),
        );
      },
    );
    test(
      'Should verify that StringToIntegerConversionFailure is a failure.',
      () async {
        // arrange

        // act

        // assert
        expect(
          conversionFailure,
          TypeMatcher<StringToIntegerConversionFailure>(),
        );
      },
    );
    test('Should verify that UnsignedIntegerFailure is a failure.', () async {
      // arrange

      // act

      // assert
      expect(unsignedIntegerFailure, TypeMatcher<UnsignedIntegerFailure>());
    });
  });
}
