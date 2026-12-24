import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:number_trivia_app/features/number_character/domain/entities/number_character.dart';
import 'package:number_trivia_app/features/number_character/presentation/bloc/number_bloc/trivia_bloc.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/loading_widget.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/message_display.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/query_button.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/rick_and_morty_data.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/search_bar.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/trivia_appbar.dart';
import 'package:number_trivia_app/injections_container.dart' as disl;

final _numbersController = TextEditingController();
final _formKey = GlobalKey<FormState>();

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TriviaAppbar(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            SizedBox(height: 10),
            BlocBuilder<TriviaBloc, TriviaState>(
              builder: (context, state) {
                return switch (state) {
                  TriviaIntitalState() => const MessageDisplay(
                    message: "Start Searching !",
                  ),
                  LoadingTrivia() => const LoadingWidget(),
                  LoadedTrivia(:final numberCharacter) => RickAndMortyData(
                    numberCharacterEntity: numberCharacter,
                  ),
                  ErrorTrivia(:final message) => MessageDisplay(
                    message: message,
                  ),
                };
              },
            ),
    
            SizedBox(height: 10),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  FeatureSearchBar(
                    numbersController: _numbersController,
                    validator: (p0) {
                      // p0 = _numbersController.text;
                      if (p0!.isEmpty) {
                        return "$p0 Number is missing";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: QueryButton(
                          textColor: Colors.white,
                          buttonColor: const Color.fromARGB(
                            255,
                            63,
                            226,
                            226,
                          ),
                          buttonText: "Go",
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              searchCharacter(context);
                              _numbersController.clear();
                            }
                            log(_numbersController.text);
                          },
                        ),
                      ),
    
                      SizedBox(width: 5),
                      Expanded(
                        child: QueryButton(
                          textColor: Colors.black,
                          buttonColor: const Color.fromARGB(
                            255,
                            223,
                            218,
                            218,
                          ),
                          buttonText: "Get random Trivia",
                          onPressed: () {
                            searchRandomCharacter(context);
                            _numbersController.clear();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void searchCharacter(BuildContext context) {
  context.read<TriviaBloc>().add(
    SearchedSpecificNumber(_numbersController.text),
  );
}

void searchRandomCharacter(BuildContext context) {
  context.read<TriviaBloc>().add(QueriedRandomNumber());
}
