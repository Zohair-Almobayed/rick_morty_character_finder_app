import 'package:flutter/material.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

String type = "";
bool isUnknown(String type) {
  return type.isEmpty;
}

class RickAndMortyData extends StatelessWidget {
  final NumberCharacter numberCharacterEntity;
  const new({super.key, required this.numberCharacterEntity});

  @override
  Widget build(BuildContext context) {
    if (isUnknown(numberCharacterEntity.type)) {
      type = "unknown";
    } else {
      type = numberCharacterEntity.type;
    }
    return SizedBox(
      height: MediaQuery.sizeOf(context).height / 1.5,
      width: MediaQuery.sizeOf(context).width,
      child: FutureBuilder(
        future: precacheImage(
          NetworkImage(numberCharacterEntity.imageUrl),
          context,
        ),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Text("");
          }
          return Column(
            children: [
              Center(child: Image.network(numberCharacterEntity.imageUrl)),
              SizedBox(height: 20),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(width: 10),
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                numberCharacterEntity.name,
                                style: TextStyle(fontSize: 20),
                              ),
                              Text(
                                numberCharacterEntity.species,
                                style: TextStyle(fontSize: 20),
                              ),
                              Text(
                                numberCharacterEntity.gender,
                                style: TextStyle(fontSize: 20),
                              ),
                              Text(
                                numberCharacterEntity.status,
                                style: TextStyle(fontSize: 20),
                              ),
                              Text(type, style: TextStyle(fontSize: 20)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
