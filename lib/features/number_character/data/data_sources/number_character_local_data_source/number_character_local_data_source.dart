//Local data source here refres to the cached date gotten from the internet.
import 'package:number_trivia_app/features/number_character/data/models/number_character_model.dart';

abstract class NumberCharacterLocalDataSource {
  ///gets the last entity stored in the cach memory.
  Future<NumberCharacterModel> getLastNumberCharacter();

  /// Will cach the the gotten characterModel from the internet
  Future<void> cacheNumberCharacter(NumberCharacterModel characterToCache);
}
