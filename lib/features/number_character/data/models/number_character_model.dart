import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

class NumberCharacterModel extends NumberCharacter {
  const new({
    required super.id,
    required super.name,
    required super.status,
    required super.species,
    required super.type,
    required super.gender,
    required super.imageUrl,
  });

  ///A named constructor for constructing a model object directly from the API values.
  factory NumberCharacterModel.fromJson(Map<String, dynamic> json) {
    return NumberCharacterModel(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      type: json['type'],
      gender: json['gender'],
      imageUrl: json['image'],
    );
  }

  ///A method for converting the model object's values into a map.(to be taken as a JSON string later on)
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "status": status,
      "species": species,
      "type": type,
      "gender": gender,
      "image": imageUrl,
    };
  }
}
