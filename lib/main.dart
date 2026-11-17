import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:number_trivia_app/core/routes/routes.dart';
import 'package:number_trivia_app/features/number_character/presentation/bloc/number_bloc/trivia_bloc.dart';
import 'package:number_trivia_app/features/number_character/presentation/pages/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TriviaBloc(),
      child: MaterialApp(        
        initialRoute: RoutesOfFeature1.home,
        routes: {RoutesOfFeature1.home: (context) => const Home()},
      ),
    );
  }
}
