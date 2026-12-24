import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height / 3,
      width: MediaQuery.sizeOf(context).width,
      child: Center(child: CircularProgressIndicator()),
    );
  }
}
