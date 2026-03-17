// Página 1 de la aplicación ElectroSoft
// Esta página muestra un botón con animación de escala y un botón para navegar a la Página 2

import 'package:flutter/material.dart';
import 'package:seyms_soft/electroSoft/page2.dart';

// Widget de estado para la Página 1
class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

// Estado de la Página 1
class _Page1State extends State<Page1> {
  // Variable para controlar el tamaño de la animación
  double size = 1;

  // Función para alternar el tamaño del botón animado
  void animar() {
    setState(() {
      size = size == 1 ? 1.5 : 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejemplo 1")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Botón con animación de escala
            AnimatedScale(
              scale: size,
              duration: const Duration(milliseconds: 500),
              child: ElevatedButton(
                onPressed: animar,
                child: const Text("Animación Agrandar y Achicar"),
              ),
            ),

            const SizedBox(height: 15),

            // Botón para navegar a la Página 2
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Page2()),
                );
              },
              child: const Text("Ir al ejemplo 2"),
            ),
          ],
        ),
      ),
    );
  }
}
