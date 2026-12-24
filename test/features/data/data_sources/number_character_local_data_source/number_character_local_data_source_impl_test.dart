// import 'dart:convert';
// import 'dart:developer';

// import 'package:flutter_test/flutter_test.dart';
// import 'package:mockito/annotations.dart';
// import 'package:mockito/mockito.dart';
// import 'package:number_trivia_app/core/error/excecptions.dart';
// import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source/number_character_local_data_source.dart';
// import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source/number_character_local_data_source_impl.dart';
// import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../../../fixtures/fixture_reader.dart';
// import 'number_character_local_data_source_impl_test.mocks.dart';

// @GenerateMocks([SharedPreferences])
// void main() {
//   late NumberCharacterLocalDataSourceImpl localDataSourceImpl;
//   late MockSharedPreferences mockSharedPreferences;
//   setUp(() {
//     mockSharedPreferences = MockSharedPreferences();
//     localDataSourceImpl = NumberCharacterLocalDataSourceImpl(
//       sharedPreferences: mockSharedPreferences,
//     );
//   });
//   group("getLastNumberCharacter", () {
//     final testNumberCharacterModel = NumberCharacterModel.fromJson(
//       json.decode(fixture('cached_values.json')),
//     );
//     test("get cached value from the cache when it actually exists", () async {
//       // arrange
//       when(mockSharedPreferences.getString(any))
//           .thenReturn(fixture('cached_values.json'));
//       // act
//       final result = await localDataSourceImpl.getLastNumberCharacter();
//       // assert
//       verify(mockSharedPreferences.getString(CACHED_NUMBER_CHARACTER));
//       expect(result, equals(testNumberCharacterModel));
//     });
//     test("throw cachException when there isn't a cach value", () async {
//       // arrange
//       when(mockSharedPreferences.getString(any)).thenReturn(null);
//       // act
//       final call = localDataSourceImpl.getLastNumberCharacter;
//       // assert
//       // the < () => call() > is used to declare a method for "throwsA " to call .
//       //the "throwsA calls the above then using TypeMatcher<CacheException> it can make sure that the caught (that was thrown)object's exception is a cachException. "
//       expect(() => call(), throwsA(TypeMatcher<CacheException>()));
//     });
//   });
//   group("cacheNumberCharacter", () {
//     final testNumberCharacterModel = NumberCharacterModel(id: 5, name: "Zaid");

//     test('should call shared_prefrences to cache the data', () async {
//       // arrange
//       // act
//       localDataSourceImpl.cacheNumberCharacter(testNumberCharacterModel);
//       // assert
//       final expectedJson = json.encode(testNumberCharacterModel.toJson());
//       verify(
//         mockSharedPreferences.setString(CACHED_NUMBER_CHARACTER, expectedJson),
//       );
//     });
//   });
// }
