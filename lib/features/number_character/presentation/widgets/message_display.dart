import 'package:flutter/material.dart';

class MessageDisplay extends StatelessWidget {
  final String message;

  const new({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height / 3,
      width: MediaQuery.sizeOf(context).width,

      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 35,
            color: Colors.blueGrey,
            fontWeight: FontWeight(1000),
          ),
        ),
      ),
    );
  }
}
