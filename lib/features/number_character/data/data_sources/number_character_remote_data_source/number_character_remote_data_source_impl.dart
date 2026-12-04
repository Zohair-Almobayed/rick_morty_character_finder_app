import 'dart:convert';

import 'package:number_trivia_app/core/error/excecptions.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source/number_character_remote_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';
import 'package:http/http.dart' as http;

class NumberCharacterRemoteDataSourceImpl
    implements NumberCharacterRemoteDataSource {
  final http.Client client;
  new({required this.client});

  @override
  /// will call the http endpoint
  /// throws a ServerException incase of server errors.
  Future<NumberCharacterModel> getCharacterName(int id) async {
    return _getCharacterFromUrl(
      "https://rickandmortyapi.com/api/character/$id",
    );
  }

  Future<NumberCharacterModel> _getCharacterFromUrl(String url) async {
    final response = await client.get(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode == 200) {
      return NumberCharacterModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException();
    }
  }
}
