import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:number_trivia_app/features/number_trivia/presentation/bloc/number_bloc/trivia_bloc.dart';

TextEditingController numbersController = TextEditingController();

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Number Trivia"),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),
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
            TextFormField(
              controller: numbersController,
              decoration: InputDecoration(
                border: ShapedInputBorder(shape: BoxBorder.all()),
                hint: Text("Input a number"),
              ),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.green,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),

                    onPressed: () {},
                    child: Text('Search'),
                  ),
                ),
                SizedBox(width: 5),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.grey,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),

                    onPressed: () {},
                    child: Text('Get random trivia'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}
