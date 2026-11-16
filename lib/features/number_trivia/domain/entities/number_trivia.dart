import 'package:equatable/equatable.dart';

final class NumberTrivia extends Equatable {
  final String text;
  final int number;

  const new({required this.text, required this.number});

  @override
  List<Object?> get props => [text, number];
}
