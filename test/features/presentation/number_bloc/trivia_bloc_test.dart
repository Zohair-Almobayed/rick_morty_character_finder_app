import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'package:mockito/annotations.dart';
import 'package:number_trivia_app/core/error/failure_messages.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/core/utils/input_converter.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name%20_random.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name.dart';
import 'package:number_trivia_app/features/number_character/presentation/bloc/number_bloc/trivia_bloc.dart';

import 'trivia_bloc_test.mocks.dart';

@GenerateMocks([GetCharacterName, InputConverter, GetCharacterNameRandom])
void main() {
  late TriviaBloc triviaBloc;
  late MockGetCharacterNameRandom getCharacterNameRandom;
  late MockGetCharacterName mockUseCase;
  late MockInputConverter mockInputConverter;

  setUp(() {
    getCharacterNameRandom = MockGetCharacterNameRandom();
    mockUseCase = MockGetCharacterName();
    mockInputConverter = MockInputConverter();
    triviaBloc = TriviaBloc(
      getCharacterNameUseCase: mockUseCase,
      inputConverterTool: mockInputConverter,
      getCharacterNameRandom: getCharacterNameRandom,
    );
  });

  group("Searched_Specific_Number event", () {
    final tNumberString = "11";
    final tNumber = 11;
    final tNumberCharacter = NumberCharacter(id: 11, name: "test data");

    void mockInputConverterIsSuccess() =>
        when(mockInputConverter.StringToUnsignedInteger(any))
            .thenReturn(Right(tNumber));

    void mockInputConverterIsFailure() =>
        when(mockInputConverter.StringToUnsignedInteger(any))
            .thenReturn(Left(UnsignedIntegerFailure([])));

    void searchedSpecificNumberEventTrigger() =>
        triviaBloc.add(SearchedSpecificNumber(tNumberString));

    void useCaseTriggerIsSuccess() =>
        when(mockUseCase(params: Params(id: tNumber)))
            .thenAnswer((_) async => Right(tNumberCharacter));

    void useCaseTriggerIsServerFailure() =>
        when(mockUseCase(params: anyNamed("params")))
            .thenAnswer((_) async => Left(ServerFailure([])));

    void useCaseTriggerIsCacheFailure() =>
        when(mockUseCase(params: anyNamed("params")))
            .thenAnswer((_) async => Left(CacheFailure([])));

    test(
      'Should call input_converter to validate and convert string to integer.',
      () async {
        // arrange
        mockInputConverterIsSuccess();
        useCaseTriggerIsSuccess();
        // act
        searchedSpecificNumberEventTrigger();
        //quick fix for asynchronous nature of event handlers.
        await Future<void>.delayed(Duration.zero);
        // assert
        verify(mockInputConverter.StringToUnsignedInteger(tNumberString));
      },
    );
    test('Should emit [error] when the input is invalid', () async {
      // arrange
      mockInputConverterIsFailure();
      // assert
      expectLater(
        triviaBloc.stream,
        emitsInOrder([
          ErrorTrivia(
            message: FailureMessages.INPUT_CONVERSION_FAILURE_MESSAGE,
          ),
        ]),
      );
      // act
      searchedSpecificNumberEventTrigger();
    });
    test('Should return data from the usecase using the converted_input_data as input argument', () async {
      // arrange
      mockInputConverterIsSuccess();
      useCaseTriggerIsSuccess();
      // act
      triviaBloc.getCharacterNameUseCase(params: Params(id: tNumber));
      await untilCalled(mockUseCase(params: Params(id: tNumber)));
      // assert
      verify(mockUseCase(params: Params(id: tNumber)));
    });
    test(
      'Should emit [Loading & Loaded] when the event is being processed',
      () async {
        // arrange
        mockInputConverterIsSuccess();
        useCaseTriggerIsSuccess();

        // assert
        final expectedStates = [
          LoadingTrivia(),
          LoadedTrivia(numberCharacter: tNumberCharacter),
        ];
        expectLater(triviaBloc.stream, emitsInOrder(expectedStates));
        // act
        searchedSpecificNumberEventTrigger();
      },
    );

    test(
      'Should return [loading & error] when the error is ServerFailure',
      () async {
        // arrange
        mockInputConverterIsSuccess();
        useCaseTriggerIsServerFailure();
        //assert later
        final expectedStates = [
          LoadingTrivia(),
          ErrorTrivia(message: FailureMessages.SERVER_FAILURE_MESSAGE),
        ];
        expectLater(triviaBloc.stream, emitsInOrder(expectedStates));
        // act
        searchedSpecificNumberEventTrigger();
      },
    );

    test(
      'Should return [loading & error] when the error is cacheFailure',
      () async {
        // arrange
        mockInputConverterIsSuccess();
        useCaseTriggerIsCacheFailure();
        //assert later
        final expectedStates = [
          LoadingTrivia(),
          ErrorTrivia(message: FailureMessages.CACHE_FAILURE_MESSAGE),
        ];
        expectLater(triviaBloc.stream, emitsInOrder(expectedStates));
        // act
        searchedSpecificNumberEventTrigger();
      },
    );
  });
  group("Queried_Random_Number event", () {
    final tNumberCharacter = NumberCharacter(id: 11, name: "test data");
    final tNumber = 5;
    void QueriedRandomNumbeEventTrigger() =>
        triviaBloc.add(QueriedRandomNumber());

    void useCaseTriggerIsSuccess() =>
        when(getCharacterNameRandom(params: anyNamed("params")))
            .thenAnswer((_) async => Right(tNumberCharacter));

    void useCaseTriggerIsServerFailure() =>
        when(getCharacterNameRandom(params: anyNamed("params")))
            .thenAnswer((_) async => Left(ServerFailure([])));

    void useCaseTriggerIsCacheFailure() =>
        when(getCharacterNameRandom(params: anyNamed("params")))
            .thenAnswer((_) async => Left(CacheFailure([])));

    test('Should return data from the usecase ', () async {
      // arrange
      useCaseTriggerIsSuccess();
      // act
      triviaBloc.getCharacterNameRandom(params: Params(id: tNumber));
      await untilCalled(getCharacterNameRandom(params: Params(id: tNumber)));
      // assert
      verify(getCharacterNameRandom(params: Params(id: 5)));
    });
    test(
      'Should emit [Loading & Loaded] when the event is being processed',
      () async {
        // arrange

        useCaseTriggerIsSuccess();

        // assert
        final expectedStates = [
          LoadingTrivia(),
          LoadedTrivia(numberCharacter: tNumberCharacter),
        ];
        expectLater(triviaBloc.stream, emitsInOrder(expectedStates));
        // act
        QueriedRandomNumbeEventTrigger();
      },
    );

    test(
      'Should return [loading & error] when the error is ServerFailure',
      () async {
        // arrange
        useCaseTriggerIsServerFailure();
        //assert later
        final expectedStates = [
          LoadingTrivia(),
          ErrorTrivia(message: FailureMessages.SERVER_FAILURE_MESSAGE),
        ];
        expectLater(triviaBloc.stream, emitsInOrder(expectedStates));
        // act
        QueriedRandomNumbeEventTrigger();
      },
    );

    test(
      'Should return [loading & error] when the error is cacheFailure',
      () async {
        // arrange
        useCaseTriggerIsCacheFailure();
        //assert later
        final expectedStates = [
          LoadingTrivia(),
          ErrorTrivia(message: FailureMessages.CACHE_FAILURE_MESSAGE),
        ];
        expectLater(triviaBloc.stream, emitsInOrder(expectedStates));
        // act
        QueriedRandomNumbeEventTrigger();
      },
    );
  });
}
