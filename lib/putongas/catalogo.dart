// Página del catálogo de mascotas en la aplicación Putongas
// Muestra botones para ver detalles de una mascota y navegar al perfil

import 'package:flutter/material.dart';
import 'pet.dart';
import 'detail.dart';

// Widget sin estado para el catálogo
class Catalogo extends StatelessWidget {
  const Catalogo({super.key});

  @override
  Widget build(BuildContext context) {
    // Crea una instancia de mascota de ejemplo
    Pet pet = Pet("pepe", "gato de samuel");
    return Scaffold(
      appBar: AppBar(title: const Text("Catalogo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Botón para ver los detalles de la mascota
            ElevatedButton(
              child: const Text("Ver a pepe"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Detail(pet)),
                );
              },
            ),
            const SizedBox(height: 15),
            // Botón para ir al perfil del usuario
            ElevatedButton(
              child: const Text("Ir a Perfil"),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/profile',
                  arguments: "samuel y su gato", // Pasa el nombre como argumento
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
