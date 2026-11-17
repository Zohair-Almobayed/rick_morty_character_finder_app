import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:number_trivia_app/features/number_character/presentation/bloc/number_bloc/trivia_bloc.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/query_button.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/search_bar.dart';
import 'package:number_trivia_app/features/number_character/presentation/widgets/trivia_appbar.dart';

TextEditingController numbersController = TextEditingController();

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
            SizedBox(
              height: MediaQuery.sizeOf(context).height / 2.8,
              width: MediaQuery.sizeOf(context).width,
              child: Center(
                child: BlocBuilder<TriviaBloc, TriviaState>(
                  builder: (context, state) {
                    return Text(
                      state.triviaData,
                      style: TextStyle(fontSize: 30),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            FeatureSearchBar(numbersController: numbersController),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: QueryButton(
                    textColor: Colors.white,
                    buttonColor: Colors.green,
                    buttonText: "Search",
                  ),
                ),
                SizedBox(width: 5),
                Expanded(
                  child: QueryButton(
                    textColor: Colors.black,
                    buttonColor: const Color.fromARGB(255, 223, 218, 218),
                    buttonText: "Get random Trivia",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
