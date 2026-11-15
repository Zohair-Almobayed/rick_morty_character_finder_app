part of 'trivia_bloc.dart';

sealed class TriviaState extends Equatable {
  final String triviaData;
  const TriviaState(this.triviaData);
  @override
  List<Object?> get props => [triviaData];
}

final class TriviaIntitalState extends TriviaState {
  const new(super.triviaData);
}

final class LoadingTrivia extends TriviaState {
  const new(super.triviaData);
}

final class LoadedTrivia extends TriviaState {
  const new(super.triviaData);
}

final class CachedTrivia extends TriviaState {
  const new(super.triviaData);
}
