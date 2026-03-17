// Archivo principal de la aplicación ElectroSoft
// Este archivo inicializa la aplicación Flutter y establece la página inicial como Page1

import 'package:flutter/material.dart';
import 'package:seyms_soft/electroSoft/page1.dart';

// Función principal que inicia la aplicación
void main() {
  runApp(const MainApp());
}

// Widget principal de la aplicación, sin estado
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Retorna un MaterialApp con Page1 como página de inicio
    return const MaterialApp(home: Page1());
  }
}
