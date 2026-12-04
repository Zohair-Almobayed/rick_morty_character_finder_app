import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:number_trivia_app/core/error/excecptions.dart';
import 'package:number_trivia_app/core/error/failures.dart';
import 'package:number_trivia_app/core/network/network_info.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source/number_character_local_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source/number_character_remote_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';
import 'package:number_trivia_app/features/number_character/data/repositories/number_character_repository_impl.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

import 'number_character_repository_impl_test.mocks.dart';

@GenerateMocks([
  NumberCharacterRemoteDataSource,
  NumberCharacterLocalDataSource,
  NetworkInfo,
])
void main() {
  //variables
  late NumberCharacterRepositoryImpl numberCharacterRepositoryImpl;
  late MockNumberCharacterLocalDataSource mockCharacterLocalDataSource;
  late MockNumberCharacterRemoteDataSource mockCharacterRemoteDataSource;
  late MockNetworkInfo mockNetworkInfo;
  //setUp((){});
  setUp(() {
    mockCharacterRemoteDataSource = MockNumberCharacterRemoteDataSource();
    mockCharacterLocalDataSource = MockNumberCharacterLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();
    //interesting point here
    numberCharacterRepositoryImpl = NumberCharacterRepositoryImpl(
      numberCharacterLocalDataSource: mockCharacterLocalDataSource,
      numberCharacterRemoteDataSource: mockCharacterRemoteDataSource,
      networkInfo: mockNetworkInfo,
    );
  });
  //test('',() async{//arrange //act //assert});
  group("Testing getCharacterName method ", () {
    final int testNumber = 1;
    final NumberCharacterModel testNumberCharacterModel = NumberCharacterModel(
      id: 1,
      name: "Zaidoooo",
    );
    final NumberCharacter testNumberCharacter = testNumberCharacterModel;
    group('device is online', () {
      test('Testing if the feature is connected to the network', () async {
        // arrange
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
        when(mockCharacterRemoteDataSource.getCharacterName(any))
            .thenAnswer((_) async => testNumberCharacterModel);
        when(mockCharacterLocalDataSource.cacheNumberCharacter(any))
            .thenAnswer((_) async => {});
        // act
        await numberCharacterRepositoryImpl.getCharacterName(testNumber);
        // assert
        verify(mockNetworkInfo.isConnected);
      });
      group("The feature is connected to the network", () {
        setUp(() {
          when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
        });

        test('should return remote data from the remotedDataSource call if it was successful', () async {
          // arrange
          when(mockCharacterRemoteDataSource.getCharacterName(any))
              .thenAnswer((_) async => testNumberCharacterModel);
          // act
          final result = await numberCharacterRepositoryImpl.getCharacterName(
            testNumber,
          );
          // assert
          verify(mockCharacterRemoteDataSource.getCharacterName(testNumber));
          expect(result, equals(Right(testNumberCharacter)));
        });
        test('should cache the model/data if the remotedDataSource call was successful', () async {
          // arrange
          when(mockCharacterRemoteDataSource.getCharacterName(any))
              .thenAnswer((_) async => testNumberCharacterModel);
          // act
          final result = await numberCharacterRepositoryImpl.getCharacterName(
            testNumber,
          );
          // assert
          verify(mockCharacterRemoteDataSource.getCharacterName(testNumber));
          verify(
            mockCharacterLocalDataSource.cacheNumberCharacter(
              testNumberCharacterModel,
            ),
          );
          expect(result, equals(Right(testNumberCharacter)));
        });

        test('should throw a ServerException when the call to remoteDataSource is unsuccessful', () async {
          // arrange
          when(mockCharacterRemoteDataSource.getCharacterName(any))
              .thenThrow(ServerException());

          // act
          final result = await numberCharacterRepositoryImpl.getCharacterName(
            testNumber,
          );
          // assert
          verify(mockCharacterRemoteDataSource.getCharacterName(testNumber));
          //so there is no caching happening here ! (no internet no caching)
          verifyZeroInteractions(mockCharacterLocalDataSource);
          expect(result, equals(Left(ServerFailure([]))));
        });
      });
    });
    group('device is offline', () {
      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      });
      test('should return last locally cached data when the cached data is present', () async {
        // arrange
        when(mockCharacterLocalDataSource.getLastNumberCharacter())
            .thenAnswer((_) async => testNumberCharacterModel);
        // act
        final result = await numberCharacterRepositoryImpl.getCharacterName(
          testNumber,
        );
        // assert
        verifyZeroInteractions(mockCharacterRemoteDataSource);
        verify(mockCharacterLocalDataSource.getLastNumberCharacter());
        expect(result, Right(testNumberCharacter));
      });
      test(
        'should throw a CacheFailure when the cached data is not present',
        () async {
          // arrange
          when(mockCharacterLocalDataSource.getLastNumberCharacter())
              .thenThrow(CacheException());
          // act
          final result = await numberCharacterRepositoryImpl.getCharacterName(
            testNumber,
          );
          // assert
          verifyZeroInteractions(mockCharacterRemoteDataSource);
          verify(mockCharacterLocalDataSource.getLastNumberCharacter());
          expect(result, Left(CacheFailure([])));
        },
      );
    });
  });
}
