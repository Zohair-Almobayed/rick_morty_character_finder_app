import 'package:dartz/dartz.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

abstract class NumberCharacterRepository {
  Future<Either<Failure, NumberCharacter>> getCharacterName(int id);
}
