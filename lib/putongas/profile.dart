// Página del perfil del usuario en la aplicación Putongas
// Muestra el nombre del usuario pasado como argumento de la ruta

import 'package:flutter/material.dart';

// Widget sin estado para el perfil
class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtiene el nombre del usuario de los argumentos de la ruta
    final name = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(title: const Text("Perfil")),
      body: Center(
        // Muestra el nombre del usuario
        child: Text("Usuario: $name"),
      ),
    );
  }
}
