import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

part 'trivia_state.dart';
part 'trivia_events.dart';

final class TriviaBloc extends Bloc<TriviaEvents, TriviaState> {
  //The initiall could be the cached values if they exist!
  TriviaBloc() : super(TriviaIntitalState("Start searching!")) {
    on<SearchedSpecificNumber>(_onSearchedSpecificNumber);
    on<QueriedRandomNumber>(_onQueriedRandomNumber);
  }
  Future<void> _onSearchedSpecificNumber(
    SearchedSpecificNumber event,
    Emitter<TriviaState> emit,
  ) async {
    ///
  }
  Future<void> _onQueriedRandomNumber(
    QueriedRandomNumber event,
    Emitter<TriviaState> emit,
  ) async {
    ///
  }
}
