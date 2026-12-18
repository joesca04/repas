// ============================================================================
// navigator_pop_screen.dart  ->  PANTALLA DESTINO SENCILLA
// ============================================================================
// [Repo bloc1: navigatorpop_screen.dart] Sirve de destino para probar push y
// pushReplacement desde navigator_screen.dart.
import 'package:flutter/material.dart';

class NavigatorPopScreen extends StatelessWidget {
  const NavigatorPopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Pantalla destino'),
      ),
      body: Center(
        child: FilledButton(
          // pop = quita ESTA pantalla de la pila y muestra la de debajo.
          onPressed: () => Navigator.pop(context),
          child: const Text('Navigator.pop: tornar'),
        ),
      ),
    );
  }
}
