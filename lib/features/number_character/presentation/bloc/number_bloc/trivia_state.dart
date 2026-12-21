part of 'trivia_bloc.dart';

sealed class TriviaState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class TriviaIntitalState extends TriviaState {}

final class LoadingTrivia extends TriviaState {}

final class LoadedTrivia extends TriviaState {
  //entity
  final NumberCharacter numberCharacter;

  new({required this.numberCharacter});
  @override
  List<Object?> get props => [numberCharacter];
}

final class ErrorTrivia extends TriviaState {
  final String message;
  new({required this.message});
  @override
  List<Object?> get props => [message];
}
