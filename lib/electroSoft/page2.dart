// Página 2 de la aplicación ElectroSoft
// Esta página muestra un botón con animación de cambio de color y un botón para navegar a la Página 3

import 'package:flutter/material.dart';
import 'package:seyms_soft/electroSoft/page3.dart';

// Widget de estado para la Página 2
class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

// Estado de la Página 2
class _Page2State extends State<Page2> {
  // Variable para controlar el color del botón animado
  Color colorBtn = Colors.orangeAccent;

  // Función para alternar el color del botón entre azul y rojo
  void animar() {
    setState(() {
      colorBtn = colorBtn == Colors.orangeAccent ? Colors.yellow : Colors.orangeAccent;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejemplo 2")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contenedor animado con botón que cambia de color
            AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: colorBtn),
                onPressed: animar,
                child: const Text("Animación de color"),
              ),
            ),

            const SizedBox(height: 15),

            // Botón para navegar a la Página 3
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Page3()),
                );
              },
              child: const Text("Ir al ejemplo 3"),
            ),
          ],
        ),
      ),
    );
  }
}
