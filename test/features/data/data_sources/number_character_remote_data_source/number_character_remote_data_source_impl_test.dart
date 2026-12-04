import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart%20';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:number_trivia_app/core/error/excecptions.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source/number_character_remote_data_source_impl.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';

import '../../../../fixtures/fixture_reader.dart';
import 'number_character_remote_data_source_impl_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late NumberCharacterRemoteDataSourceImpl numberCharacterRemoteDataSourceImpl;
  late MockClient mockHttpClient;
  setUp(() {
    mockHttpClient = MockClient();
    numberCharacterRemoteDataSourceImpl = NumberCharacterRemoteDataSourceImpl(
      client: mockHttpClient,
    );
  });
  group("getCharacterName", () {
    final testNumber = 1;
    final testNumberCharacterModel = NumberCharacterModel.fromJson(
      json.decode(fixture("character.json")),
    );
    test(
      '''should perform GET for a specific number endpoint 
    with the headers being application/json''',
      () async {
        // arrange
        // The methods of a mocked class will return NULL if they were not setup correctly.!!!!!!!!
        when(mockHttpClient.get(any, headers: anyNamed("headers"))).thenAnswer(
          (_) async => http.Response(fixture("character.json"), 200),
        );
        // act
        numberCharacterRemoteDataSourceImpl.getCharacterName(testNumber);
        // assert
        verify(
          mockHttpClient.get(
            Uri.parse('https://rickandmortyapi.com/api/character/$testNumber'),
            headers: {"Content-Type": "application/json"},
          ),
        );
      },
    );
    test(
      'Should return the NumberCharacterModel when the status code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(any, headers: anyNamed("headers"))).thenAnswer(
          (_) async => http.Response(fixture("character.json"), 200),
        );
        // act
        final result = await numberCharacterRemoteDataSourceImpl
            .getCharacterName(testNumber);
        // assert
        expect(result, testNumberCharacterModel);
      },
    );
    test(
      //testing the method itself , core method testing.
      '''Should throw a ServerException when the status code != 200 or
     the request is unsuccessful''',
      () async {
        // arrange
        when(
          mockHttpClient.get(any, headers: anyNamed("headers")),
        ).thenAnswer((_) async => http.Response('Something went wrong', 404));
        // act
        final call = numberCharacterRemoteDataSourceImpl.getCharacterName;
        // assert
        expect(() => call(testNumber), throwsA(TypeMatcher<ServerException>()));
      },
    );
  });
}
