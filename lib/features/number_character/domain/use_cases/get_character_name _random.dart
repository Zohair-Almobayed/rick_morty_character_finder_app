import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';
import 'package:number_trivia_app/features/number_character/domain/repositories/number_character_repository.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name.dart';

class GetCharacterNameRandom implements UseCase<NumberCharacter, Params> {
  final NumberCharacterRepository repo;

  new(this.repo);

  @override
  Future<Either<Failure, NumberCharacter>> call({
    required Params params,
  }) async {
    return await repo.getCharacterName(params.id);
  }
}
