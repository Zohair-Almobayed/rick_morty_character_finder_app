import 'package:flutter/material.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';

class RickAndMortyData extends StatelessWidget {
  final NumberCharacter numberCharacterEntity;
  const new({super.key, required this.numberCharacterEntity});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height / 3,
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        children: [
          Center(
            child: Text(
              '${numberCharacterEntity.id}',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 60, color: Colors.blueGrey),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: Row(
              children: [
                Container(color: Colors.amber, width: 300, height: 300),
                SizedBox(width: 10),
                Column(
                  children: [
                    Text(
                      numberCharacterEntity.name,
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      numberCharacterEntity.name,
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      numberCharacterEntity.name,
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      numberCharacterEntity.name,
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      numberCharacterEntity.name,
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
