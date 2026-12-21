import 'package:dartz/dartz.dart';
import 'package:number_trivia_app/core/error/excecptions.dart';
import 'package:number_trivia_app/core/error/failures.dart';

import 'package:number_trivia_app/core/network/network_info.dart';
import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source/number_character_local_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source/number_character_remote_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';
import 'package:number_trivia_app/features/number_character/domain/repositories/number_character_repository.dart';

class NumberCharacterRepositoryImpl implements NumberCharacterRepository {
  final NumberCharacterLocalDataSource numberCharacterLocalDataSource;
  final NumberCharacterRemoteDataSource numberCharacterRemoteDataSource;
  final NetworkInfo networkInfo;

  new({
    required this.numberCharacterLocalDataSource,
    required this.numberCharacterRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, NumberCharacter>> getCharacterName(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteDateSource = await numberCharacterRemoteDataSource
            .getCharacterName(id);
        await numberCharacterLocalDataSource.cacheNumberCharacter(
          remoteDateSource,
        );
        return Right(remoteDateSource);
      } on ServerException {
        return left(ServerFailure([]));
      }
    } else {
      try {
        final characterEntity = await numberCharacterLocalDataSource
            .getLastNumberCharacter();
        return Right(characterEntity);
      }
      //on CacheException will "catch the thrown error " from the implementation of the "getLastNumberCharacter()" method.
      on CacheException {
        return Left(CacheFailure([]));
      }
    }
  }
}
