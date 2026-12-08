import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(const DirectorioUsuariosApp());
}

class DirectorioUsuariosApp extends StatelessWidget {
  const DirectorioUsuariosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Directorio de usuarios',
      home: const SplashScreen(),
    );
  }
}