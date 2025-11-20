import 'package:flutter/material.dart';
import 'features/plato/presentation/screens/plato_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Platos App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PlatoScreen(),
    );
  }
}
