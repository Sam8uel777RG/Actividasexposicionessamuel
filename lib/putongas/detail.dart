// Página de detalles de la mascota en la aplicación Putongas
// Muestra el nombre y tipo de la mascota pasada como parámetro

import 'package:flutter/material.dart';
import 'pet.dart';

// Widget sin estado para mostrar detalles de la mascota
class Detail extends StatelessWidget {
  final Pet pet; // Mascota a mostrar
  const Detail(this.pet, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detalle Mascota")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Muestra el nombre de la mascota
            Text("Nombre: ${pet.name}"),
            // Muestra el tipo de la mascota
            Text("Tipo: ${pet.type}"),
          ],
        ),
      ),
    );
  }
}
