import 'package:dartz/dartz.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/features/number_trivia/domain/entities/number_trivia.dart';
import 'package:number_trivia_app/features/number_trivia/domain/repositories/number_trivia_repository.dart';

class GetTriviaForConcreteNumber {
  final NumberTriviaRepository repo;

  new(this.repo);
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  //A method for testing 
  Future<Either<Failure, NumberTrivia>> execute({required int number}) async {
    return await repo.getTriviaForConcreteNumber(number);
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  }
}
