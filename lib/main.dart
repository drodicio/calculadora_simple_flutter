import 'package:flutter/material.dart';
import 'vistas/calculadora.dart';

void main() {
  runApp(const AplicacionCalculadora());
}

class AplicacionCalculadora extends StatelessWidget {
  const AplicacionCalculadora({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora básica',
      home: PantallaCalculadora(),
    );
  }
}
