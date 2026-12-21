import 'package:number_trivia_app/core/use_cases/use_case.dart';
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';

abstract class NumberCharacterRemoteDataSource {
  ///This method will call the API endpoint at id in terms of success
  ///In terms of failure it will throw a Server_Exception
  Future<NumberCharacterModel> getCharacterName(int id);
}
