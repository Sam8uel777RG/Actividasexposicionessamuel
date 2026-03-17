// Página 3 de la aplicación ElectroSoft
// Esta página muestra un botón con animación de movimiento lateral y un botón para volver a la página anterior

import 'package:flutter/material.dart';

// Widget de estado para la Página 3
class Page3 extends StatefulWidget {
  const Page3({super.key});

  @override
  State<Page3> createState() => _Page3State();
}

// Estado de la Página 3
class _Page3State extends State<Page3> {
  // Variable para controlar la posición del botón animado
  double position = 0;

  // Función para alternar la posición del botón entre 0 y 100 píxeles
  void animar() {
    setState(() {
      position = position == 0 ? 50 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejemplo 3")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contenedor animado con botón que se mueve lateralmente
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(left: position),
              child: ElevatedButton(
                onPressed: animar,
                child: const Text("Animación de movimiento"),
              ),
            ),

            const SizedBox(height: 20),

            // Botón para volver a la página anterior
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Volver"),
            ),
          ],
        ),
      ),
    );
  }
}
