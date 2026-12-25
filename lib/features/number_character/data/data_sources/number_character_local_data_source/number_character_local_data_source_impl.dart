import 'dart:convert';

import 'package:number_trivia_app/core/error/excecptions.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source/number_character_local_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: constant_identifier_names
const String CACHED_NUMBER_CHARACTER = "CACHED_NUMBER_CHARACTER";

class NumberCharacterLocalDataSourceImpl
    implements NumberCharacterLocalDataSource {
  ///Caching package used in this project.
  final SharedPreferences sharedPreferences;
  new({required this.sharedPreferences});
  @override
  Future<NumberCharacterModel> getLastNumberCharacter() {
    final jsonString = sharedPreferences.getString(CACHED_NUMBER_CHARACTER);
    if (jsonString != null) {
      return Future.value(
        NumberCharacterModel.fromJson(json.decode(jsonString)),
      );
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheNumberCharacter(NumberCharacterModel characterToCache) {
    return sharedPreferences.setString(
      CACHED_NUMBER_CHARACTER,
      // json.encode will convert the map value into a jsonString .
      json.encode(characterToCache.toJson()),
    );
  }
}
