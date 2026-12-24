import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:number_trivia_app/core/routes/routes.dart';
import 'package:number_trivia_app/core/utils/input_converter.dart';
import 'package:number_trivia_app/features/number_character/domain/repositories/number_character_repository.dart';
import 'package:number_trivia_app/features/number_character/domain/use_cases/get_character_name.dart';
import 'package:number_trivia_app/features/number_character/presentation/bloc/number_bloc/trivia_bloc.dart';
import 'package:number_trivia_app/features/number_character/presentation/pages/home.dart';
import 'package:number_trivia_app/injections_container.dart' as disl;

//!disl stands for dependency injection service locater.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await disl.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => disl.serviceLocater<TriviaBloc>(),      
      child: MaterialApp(      
        initialRoute: RoutesOfFeature1.home,
        routes: {RoutesOfFeature1.home: (context) => const Home()},
      ),
    );
  }
}
