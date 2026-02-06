import 'package:flutter/material.dart';

class CircularProgressIndicatorScreen extends StatelessWidget {
  const CircularProgressIndicatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  const Center(heightFactor: CircularProgressIndicator.strokeAlignCenter,
      widthFactor: CircularProgressIndicator.strokeAlignCenter,
      child: CircularProgressIndicator(
       color: Colors.blueAccent,
      ),
    );
  }
}
