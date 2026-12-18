import 'package:dartz/dartz.dart';
import 'package:number_trivia_app/core/error/failures.dart';

class InputConverter {
  Either<Failure, int> StringToUnsignedInteger(String InputText) {
    try {
      final strInt = int.parse(InputText);
      // ignore: unrelated_type_equality_checks
      if (strInt >= 0) {
        return Right(strInt);
      } else {
        throw FormatException();
      }
    } on FormatException {
      return Left(StringToIntegerConversionFailure([]));
    }
  }
}
