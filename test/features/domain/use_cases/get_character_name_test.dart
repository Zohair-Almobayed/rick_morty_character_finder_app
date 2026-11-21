import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// 1. Make sure this import points correctly to your repository file
import 'package:number_trivia_app/features/number_character/domain/repositories/number_character_repository.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name.dart';

// 2. Register the repository to be mocked
import 'get_character_name_test.mocks.dart';

@GenerateMocks([NumberCharacterRepository])
// 3. Import the generated file (matches your test file name + .mocks.dart)
////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void main() {
  late GetCharacterName useCase;
  late MockNumberCharacterRepository mockNumberCharacterRepository;
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  setUp(() {
    mockNumberCharacterRepository = MockNumberCharacterRepository();
    useCase = GetCharacterName(mockNumberCharacterRepository);
  });
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  test('should get the character name for the number from the repo', () async {
    // arrange
    final testNumber = 1;
    final testNumberCharacter = NumberCharacter(id: 555555, name: "zozo");

    when(mockNumberCharacterRepository.getCharacterName(any))
        .thenAnswer((_) async => Right(testNumberCharacter));

    // act
    final result = await useCase(params: Params(id: testNumber));

    // assert
    expect(result, Right(testNumberCharacter));
    verify(mockNumberCharacterRepository.getCharacterName(testNumber));
    verifyNoMoreInteractions(mockNumberCharacterRepository);
  });
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////
}
