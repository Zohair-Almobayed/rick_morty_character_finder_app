import 'package:flutter/material.dart';

final class FeatureSearchBar extends StatelessWidget {
  final TextEditingController numbersController;
  const new({super.key, required this.numbersController});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: () {},
      controller: numbersController,
      decoration: InputDecoration(
        border: ShapedInputBorder(shape: BoxBorder.all()),
        hint: Text("Input a number"),
      ),
    );
  }
}
