part of 'trivia_bloc.dart';

sealed class TriviaEvents extends Equatable {
  @override
  List<Object?> get props => [];
}

final class SearchedSpecificNumber extends TriviaEvents {
  final String numberString;
  new(this.numberString);
}

final class QueriedRandomNumber extends TriviaEvents {}
