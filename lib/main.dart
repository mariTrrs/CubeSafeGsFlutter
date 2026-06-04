import 'package:cubesafe/navigation/app_navigation.dart';
import 'package:cubesafe/navigation/app_routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CubeSafeApp());
}

class CubeSafeApp extends StatelessWidget {
  const CubeSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CubeSafe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1565C0),
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppNavigation.generateRoute,
    );
  }
}