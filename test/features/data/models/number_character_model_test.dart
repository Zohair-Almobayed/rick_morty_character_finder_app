import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

import '../../../fixtures/fixture_reader.dart';

void main() {
  //the first test is for makeing sure that the model is extending the entity
  //special matcher
  /////!!!!!!
  final testNumberCharacterModel = NumberCharacterModel(
    id: 4,
    name: "AboALzooz",
  );
  test(
    'Should make sure that the model is extending the NumberTrivia entity',
    () async {
      expect(testNumberCharacterModel, isA<NumberCharacter>());
    },
  );
  group('fromJson', () {
    test(
      'should return a valid number when the JSON number is an int',
      () async {
        //arange
        final Map<String, dynamic> jsonMap = json.decode(
          fixture('character.json'),
        );
        //act
        final result = NumberCharacterModel.fromJson(jsonMap);
        //assert
        expect(result, testNumberCharacterModel);
      },
    );
  });

  group('ToJson', () {
    test('should return a valid JSON object', () async {
      //arange
      //act
      final result = testNumberCharacterModel.toJson();
      final expectedMap = {"id": 4, "name": "AboALzooz"};
      //assert
      expect(result, expectedMap);
    });
  });
}
