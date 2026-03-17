// Archivo principal de la aplicación Putongas
// Este archivo inicializa la aplicación Flutter con rutas nombradas para el catálogo y el perfil

import 'package:flutter/material.dart';
import 'catalogo.dart';
import 'profile.dart';

// Función principal que inicia la aplicación
void main() {
  runApp(const MyApp());
}

// Widget principal de la aplicación, sin estado
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Configura el MaterialApp con rutas iniciales y nombradas
    return MaterialApp(
      initialRoute: '/',

      routes: {
        '/': (context) => const Catalogo(), // Ruta inicial al catálogo
        '/profile': (context) => const Profile(), // Ruta al perfil
      },
    );
  }
}
