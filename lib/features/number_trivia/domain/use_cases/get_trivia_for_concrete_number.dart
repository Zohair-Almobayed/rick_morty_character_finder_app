import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/features/number_trivia/domain/entities/number_trivia.dart';
import 'package:number_trivia_app/features/number_trivia/domain/repositories/number_trivia_repository.dart';

//class for holding the actuall parameters(int,double,...) to be used then in the methods
class Params extends Equatable {
  final int number;

  const new({required this.number});
  @override
  List<Object?> get props => [number];
}

class GetTriviaForConcreteNumber implements UseCase<NumberTrivia, Params> {
  final NumberTriviaRepository repo;

  new(this.repo);

  @override
  Future<Either<Failure, NumberTrivia>> call({required Params params}) async {
    return await repo.getTriviaForConcreteNumber(params.number);
  }
}
