import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:number_trivia_app/core/error/failure_messages.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/utils/input_converter.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name%20_random.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name.dart';

part 'trivia_state.dart';
part 'trivia_events.dart';

final class TriviaBloc extends Bloc<TriviaEvents, TriviaState> {
  //We will put here the tools and use cases to work with so in our case they are : the getCharacterName use case and the input converter tool.
  //The initiall could be the cached values if they exist!
  final GetCharacterName getCharacterNameUseCase;
  final GetCharacterNameRandom getCharacterNameRandom;
  final InputConverter inputConverterTool;

  TriviaBloc({
    required this.getCharacterNameUseCase,
    required this.inputConverterTool,
    required this.getCharacterNameRandom,
  }) : super(TriviaIntitalState()) {
    on<SearchedSpecificNumber>(_onSearchedSpecificNumber);
    on<QueriedRandomNumber>(_onQueriedRandomNumber);
  }
  Future<void> _onSearchedSpecificNumber(
    SearchedSpecificNumber event,
    Emitter<TriviaState> emit,
  ) async {
    final inputEither = inputConverterTool.StringToUnsignedInteger(
      event.numberString,
    );
    await inputEither.fold(
      (failure) {
        emit(
          ErrorTrivia(
            message: FailureMessages.INPUT_CONVERSION_FAILURE_MESSAGE,
          ),
        );
      },
      (integerSuccess) async {
        emit(LoadingTrivia());

        final useCaseEither = await getCharacterNameUseCase(
          params: Params(id: integerSuccess),
        );

        useCaseEither.fold(
          (failure) {
            switch (failure) {
              case CacheFailure():
                emit(
                  ErrorTrivia(message: FailureMessages.CACHE_FAILURE_MESSAGE),
                );
              case ServerFailure():
                emit(
                  ErrorTrivia(message: FailureMessages.SERVER_FAILURE_MESSAGE),
                );
            }
          },
          (entity) {
            emit(LoadedTrivia(numberCharacter: entity));
          },
        );
      },
    );
  }

  Future<void> _onQueriedRandomNumber(
    QueriedRandomNumber event,
    Emitter<TriviaState> emit,
  ) async {
    emit(LoadingTrivia());
    final random = Random();
    final number = random.nextInt(826) + 1;

    final useCaseResultEither = await getCharacterNameRandom(
      params: Params(id: number),
    );
    useCaseResultEither.fold(
      (failure) {
        switch (failure) {
          case CacheFailure():
            emit(ErrorTrivia(message: FailureMessages.CACHE_FAILURE_MESSAGE));
          case ServerFailure():
            emit(ErrorTrivia(message: FailureMessages.SERVER_FAILURE_MESSAGE));
        }
      },
      (entity) {
        emit(LoadedTrivia(numberCharacter: entity));
      },
    );
  }
}
