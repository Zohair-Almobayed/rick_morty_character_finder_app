import 'package:dartz/dartz.dart';
import 'package:number_trivia_app/core/error/excecptions.dart';
import 'package:number_trivia_app/core/error/failures.dart';

import 'package:number_trivia_app/core/platform/network_info.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';
import 'package:number_trivia_app/features/number_character/domain/repositories/number_character_repository.dart';

class NumberCharacterRepositoryImpl implements NumberCharacterRepository {
  //why these are the attributes???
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
      final characterEntity = await numberCharacterLocalDataSource
          .getLastNumberCharacter();
      return Right(characterEntity);
    }
  }
}
