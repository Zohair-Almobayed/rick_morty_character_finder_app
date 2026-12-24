import 'package:flutter/material.dart';

final class QueryButton extends StatelessWidget {
  final String buttonText;
  final Color buttonColor;
  final Color textColor;
  final void Function()? _onPressed;
  const new({
    super.key,
    required this.buttonColor,
    required this.buttonText,
    required this.textColor,
    required this._onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: buttonColor,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),

      onPressed: _onPressed,
      child: Text(buttonText, style: TextStyle(color: textColor)),
    );
  }
}
