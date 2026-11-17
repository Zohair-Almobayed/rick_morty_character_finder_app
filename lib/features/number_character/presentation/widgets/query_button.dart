import 'package:flutter/material.dart';

final class QueryButton extends StatelessWidget {
  final String buttonText;
  final Color buttonColor;
  final Color textColor;
  const new({super.key, required this.buttonColor, required this.buttonText,required this.textColor});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: buttonColor,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),

      onPressed: () {},
      child: Text(buttonText, style: TextStyle(color: textColor)),
    );
  }
}
