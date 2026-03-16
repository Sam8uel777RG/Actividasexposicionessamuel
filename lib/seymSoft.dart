/*
import 'package:flutter/material.dart';

/// Función principal que inicia la aplicación Flutter.
/// Esta es el punto de entrada de cualquier app Flutter.
/// Aquí configuramos la aplicación para que inicie con la pantalla Page1.
void main() {
  // Punto de entrada de la app. Cargamos MaterialApp con Page1 como inicio.
  runApp(const MaterialApp(home: Page1()));
}

/// Primera pantalla de la aplicación.
/// Esta pantalla muestra un botón que permite navegar a la segunda pantalla
/// con una animación personalizada de deslizamiento desde abajo.
class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Página 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Usamos Navigator para ir a la siguiente pantalla
            // pero llamamos a nuestra función de ruta personalizada.
            Navigator.of(context).push(_createRoute());
          },
          child: const Text('¡Ir a la Página 2!'),
        ),
      ),
    );
  }
}

/// Función que define la transición personalizada entre pantallas.
/// Utiliza PageRouteBuilder para crear una ruta con animación personalizada.
/// En este caso, la nueva pantalla (Page2) entra deslizándose desde abajo.
Route<void> _createRoute() {
  return PageRouteBuilder(
    // pageBuilder define qué pantalla vamos a mostrar
    pageBuilder: (context, animation, secondaryAnimation) => const Page2(),
    
    // transitionsBuilder define CÓMO se va a ver el movimiento
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // Definimos el inicio (fuera de pantalla, abajo) y el fin (posición original)
      const begin = Offset(0.0, 1.0); // x: 0 (centrado), y: 1 (abajo del todo)
      const end = Offset.zero;        // Posición final (0,0)
      
      // Elegimos una curva de animación para que no sea un movimiento rígido
      const curve = Curves.ease;

      // Combinamos la posición con la curva usando un Tween
      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      // SlideTransition toma la animación 'driveada' por nuestro tween y mueve al 'child' (Page2)
      return SlideTransition(
        position: animation.drive(tween), 
        child: child,
      );
    },
  );
}

/// Segunda pantalla de la aplicación.
/// Esta pantalla se muestra después de la animación y tiene un fondo gris.
/// Es un ejemplo simple de cómo crear una nueva pantalla en Flutter.
class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 182, 182, 182),
      appBar: AppBar(title: const Text('Página 2')),
      body: const Center(
        child: Text('Página 2 con animación'),
      ),
    );
  }
}
*/






import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

/// Función principal que inicia la aplicación Flutter.
/// Esta es el punto de entrada de cualquier app Flutter.
/// Aquí configuramos la aplicación para que inicie con la pantalla PhysicsCardDragDemo.
void main() {
  runApp(const MaterialApp(home: PhysicsCardDragDemo()));
}

/// Pantalla principal de la aplicación que demuestra el arrastre físico de una tarjeta.
/// Esta pantalla muestra un Scaffold con una AppBar vacía y un cuerpo que contiene
/// una DraggableCard con el logo de Flutter.
class PhysicsCardDragDemo extends StatelessWidget {
  const PhysicsCardDragDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 213, 213, 213),
      appBar: AppBar(),
      body: const DraggableCard(child: FlutterLogo(size: 150)),
    );
  }
}

/// Widget que representa una tarjeta arrastrable que regresa al centro usando física.
/// Esta clase define un StatefulWidget porque necesita mantener estado durante el arrastre
/// y la animación. El 'child' es el contenido de la tarjeta (en este caso, FlutterLogo).
class DraggableCard extends StatefulWidget {
  const DraggableCard({required this.child, super.key});

  final Widget child;

  @override
  State<DraggableCard> createState() => _DraggableCardState();
}

/// Estado privado de DraggableCard.
/// Maneja la lógica de arrastre, animación y simulación física.
/// Usa SingleTickerProviderStateMixin para proporcionar un vsync al AnimationController.
class _DraggableCardState extends State<DraggableCard>
    with SingleTickerProviderStateMixin {
  /// Controlador de animación que maneja el tiempo y la interpolación de la animación.
  /// Se usa para ejecutar la simulación física cuando se suelta la tarjeta.
  late AnimationController _controller;

  /// Alineación actual de la tarjeta durante el arrastre o animación.
  /// Durante el arrastre, se actualiza en onPanUpdate. Durante la animación,
  /// se establece al valor de _animation.
  Alignment _dragAlignment = Alignment.center;

  /// Animación que define cómo cambia la alineación de la tarjeta.
  /// Se crea en _runAnimation y se usa para mover la tarjeta de vuelta al centro.
  late Animation<Alignment> _animation;

  /// Calcula y ejecuta una simulación de resorte (SpringSimulation).
  /// Esta función toma la velocidad del gesto y el tamaño de la pantalla para
  /// crear una animación física realista que simula un resorte.
  void _runAnimation(Offset pixelsPerSecond, Size size) {
    // Crea una animación que va desde la alineación actual al centro.
    _animation = _controller.drive(
      AlignmentTween(begin: _dragAlignment, end: Alignment.center),
    );
    // Calcula la velocidad relativa al intervalo unitario [0,1] usado por el controlador.
    final unitsPerSecondX = pixelsPerSecond.dx / size.width;
    final unitsPerSecondY = pixelsPerSecond.dy / size.height;
    final unitsPerSecond = Offset(unitsPerSecondX, unitsPerSecondY);
    final unitVelocity = unitsPerSecond.distance;

    // Define las propiedades del resorte: masa, rigidez y amortiguamiento.
    const spring = SpringDescription(mass: 1, stiffness: 1, damping: 1);

    // Crea la simulación de resorte con la velocidad calculada.
    final simulation = SpringSimulation(spring, 0, 1, -unitVelocity);

    // Ejecuta la animación usando la simulación física.
    _controller.animateWith(simulation);
  }

  @override
  void initState() {
    super.initState();
    // Inicializa el AnimationController con vsync para optimizar el rendimiento.
    _controller = AnimationController(vsync: this);

    // Agrega un listener que actualiza el estado cada vez que cambia la animación.
    _controller.addListener(() {
      setState(() {
        _dragAlignment = _animation.value;
      });
    });
  }

  @override
  void dispose() {
    // Libera los recursos del AnimationController cuando se destruye el widget.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Obtiene el tamaño de la pantalla para calcular las posiciones relativas.
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      // Detiene la animación cuando se inicia un nuevo gesto de arrastre.
      onPanDown: (details) {
        _controller.stop();
      },
      // Actualiza la alineación de la tarjeta basada en el movimiento del dedo.
      onPanUpdate: (details) {
        setState(() {
          _dragAlignment += Alignment(
            details.delta.dx / (size.width / 2),
            details.delta.dy / (size.height / 2),
          );
        });
      },
      // Inicia la animación física cuando se suelta el dedo.
      onPanEnd: (details) {
        _runAnimation(details.velocity.pixelsPerSecond, size);
      },
      child: Align(
        alignment: _dragAlignment,
        child: Card(child: widget.child),
      ),
    );
  }
}