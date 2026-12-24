import 'dart:io';

import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:number_trivia_app/core/network/network_info.dart';
import 'package:number_trivia_app/core/utils/input_converter.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source/number_character_local_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_local_data_source/number_character_local_data_source_impl.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source/number_character_remote_data_source.dart';
import 'package:number_trivia_app/features/number_character/data/data_sources/number_character_remote_data_source/number_character_remote_data_source_impl.dart';
import 'package:number_trivia_app/features/number_character/data/repositories/number_character_repository_impl.dart';
import 'package:number_trivia_app/features/number_character/domain/repositories/number_character_repository.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name%20_random.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name.dart';
import 'package:number_trivia_app/features/number_character/presentation/bloc/number_bloc/trivia_bloc.dart';
//import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

final serviceLocater = GetIt.instance;
Future<void> init() async {
  //! Feature
  //*Factory for a new and fresh instance at each request of the object (in this case it is a bloc)
  serviceLocater.registerFactory(
    () => TriviaBloc(
      //We gave servicelocater() to the arguments of the objects because it will resolve the dependency later on here.
      getCharacterNameUseCase: GetCharacterName(serviceLocater()),
      inputConverterTool: InputConverter(),
      getCharacterNameRandom: GetCharacterNameRandom(serviceLocater()),
    ),
  );
  //Usecases
  //*LazySingletone is for creating the instance once , cache it and reuse it for different requests later on however it is lazy because it's going to be created on demand and not immediately
  serviceLocater.registerLazySingleton(
    () => GetCharacterName(serviceLocater()),
  );
  serviceLocater.registerLazySingleton(
    () => GetCharacterNameRandom(serviceLocater()),
  );

  //Repository(ies)
  //* Hey link the contract : NumberCharacterRepository with the implemenation :NumberCharacterRepositoryImpl
  serviceLocater.registerLazySingleton<NumberCharacterRepository>(
    () => NumberCharacterRepositoryImpl(
      numberCharacterLocalDataSource: serviceLocater(),
      numberCharacterRemoteDataSource: serviceLocater(),
      networkInfo: serviceLocater(),
    ),
  );
  //DataSource(s)
  serviceLocater.registerLazySingleton<NumberCharacterLocalDataSource>(
    () =>
        NumberCharacterLocalDataSourceImpl(sharedPreferences: serviceLocater()),
  );
  serviceLocater.registerLazySingleton<NumberCharacterRemoteDataSource>(
    () => NumberCharacterRemoteDataSourceImpl(client: serviceLocater()),
  );

  //! Core
  //Utils
  serviceLocater.registerLazySingleton(() => InputConverter());
  //Network
  serviceLocater.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(serviceLocater()),
  );

  //! External
  //* External stands here for the "external data getters" like sharedprefrences for caching or http client requests for API requests.
  final sharedPreferences = await SharedPreferences.getInstance();
  serviceLocater.registerLazySingleton<SharedPreferences>(
    () => sharedPreferences,
  );

  serviceLocater.registerLazySingleton<http.Client>(() => http.Client());
  final internetConnection = InternetConnection.createInstance();
  serviceLocater.registerLazySingleton<InternetConnection>(
    () => internetConnection,
  );
}
