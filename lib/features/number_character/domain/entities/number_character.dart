import 'package:equatable/equatable.dart';

class NumberCharacter extends Equatable {
  final int id;
  final String name;

  const new({required this.id, required this.name});

  @override
  List<Object?> get props => [name, id];
}
