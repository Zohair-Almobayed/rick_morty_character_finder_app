import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// 1. Make sure this import points correctly to your repository file
import 'package:number_trivia_app/features/number_trivia/domain/repositories/number_trivia_repository.dart';
import 'package:number_trivia_app/features/number_trivia/domain/entities/number_trivia.dart';
import 'package:number_trivia_app/features/number_trivia/domain/use_cases/get_trivia_for_concrete_number.dart';

// 2. Register the repository to be mocked
@GenerateMocks([NumberTriviaRepository])
// 3. Import the generated file (matches your test file name + .mocks.dart)
import 'get_trivia_for_concrete_number_test.mocks.dart';

////////////////////////////////////////////////////////////////////////////////////////////////////////////////

void main() {
  late GetTriviaForConcreteNumber useCase;
  late MockNumberTriviaRepository mockNumberTriviaRepository;
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  setUp(() {
    mockNumberTriviaRepository = MockNumberTriviaRepository();
    useCase = GetTriviaForConcreteNumber(mockNumberTriviaRepository);
  });
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  test('should get the trivia for the number from the repo', () async {
    // arrange
    final testNumber = 1;
    final testNumberTrivia = NumberTrivia(text: "aaaaaaaa", number: testNumber);

    when(mockNumberTriviaRepository.getTriviaForConcreteNumber(any))
        .thenAnswer((_) async => Right(testNumberTrivia));

    // act
    final result = await useCase(params: Params(number: testNumber));

    // assert
    expect(result, Right(testNumberTrivia));
    verify(mockNumberTriviaRepository.getTriviaForConcreteNumber(testNumber));
    verifyNoMoreInteractions(mockNumberTriviaRepository);
  });
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////
}
