import 'package:equatable/equatable.dart';

class NumberCharacter extends Equatable {
  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final String imageUrl;

  const new({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [
    name,
    id,
    status,
    species,
    type,
    gender,
    imageUrl,
  ];
}
