import 'dart:convert';

import 'package:number_trivia_app/core/error/excecptions.dart';
import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source/number_character_remote_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';
import 'package:http/http.dart' as http;

class NumberCharacterRemoteDataSourceImpl
    implements NumberCharacterRemoteDataSource {
  final http.Client client;
  new({required this.client});
  Future<NumberCharacterModel> _getCharacterFromUrl(String url) async {
    final response = await client.get(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode == 200) {
      //response.body is a jsonString , and json.decode(response.body) will result in decoding that jsonString and computing a map resembling the original json data.
      return NumberCharacterModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException();
    }
  }

  @override
  Future<NumberCharacterModel> getCharacterName(int id) async {
    return _getCharacterFromUrl(
      "https://rickandmortyapi.com/api/character/$id",
    );
  }
}
