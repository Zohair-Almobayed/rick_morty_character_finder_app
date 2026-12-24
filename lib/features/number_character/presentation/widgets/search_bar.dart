import 'package:flutter/material.dart';

final class FeatureSearchBar extends StatelessWidget {
  final TextEditingController _numbersController;
  final String? Function(String?)? _validator;
  const new({
    super.key,
    required this._numbersController,
    required this._validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: (value) {},
      keyboardType: TextInputType.number,
      controller: _numbersController,
      decoration: InputDecoration(
        border: ShapedInputBorder(shape: BoxBorder.all()),
        hint: Text("Input a number"),
      ),
      validator: _validator,
    );
  }
}
