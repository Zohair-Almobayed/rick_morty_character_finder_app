import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

class NumberCharacterModel extends NumberCharacter {
  const new({required super.id, required super.name});

  factory NumberCharacterModel.fromJson(Map<String, dynamic> json) {
    return NumberCharacterModel(id: json['id'], name: json['name']);
  }
  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}
