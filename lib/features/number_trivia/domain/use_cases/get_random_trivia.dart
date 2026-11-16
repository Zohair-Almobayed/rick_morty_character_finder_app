import 'package:dartz/dartz.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/features/number_trivia/domain/entities/number_trivia.dart';
import 'package:number_trivia_app/features/number_trivia/domain/repositories/number_trivia_repository.dart';

class GetRandomTrivia implements UseCase<NumberTrivia, NoParams> {
  NumberTriviaRepository repo;
  new(this.repo);

  @override
  Future<Either<Failure, NumberTrivia>> call({required NoParams params}) async {
    return await repo.getRandomNumberTrivia();
  }
}
