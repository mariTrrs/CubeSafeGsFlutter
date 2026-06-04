import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double height;

  const AppLogo({super.key, this.height = 48});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/LogoCubeSafe.png',
      height: height,
    );
  }
}