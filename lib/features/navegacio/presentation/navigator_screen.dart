// ============================================================================
// navigator_screen.dart  ->  push, pop y pushReplacement
// ============================================================================
// [Apuntes: "Navegació entre pantalles amb Navigator"] +
// [Repo bloc1: navigator_screen.dart] + [Tu práctica pt4: home_screen.dart]
//
// Navigator maneja una PILA (stack) de pantallas. La de arriba es la que ves.
//
//   push             -> AÑADE una pantalla encima.   Pila: [A]      -> [A, B]
//   pop              -> QUITA la de arriba (volver). Pila: [A, B]   -> [A]
//   pushReplacement  -> REEMPLAZA la actual por otra. Pila: [A, B]  -> [A, C]
//
// ¿push o pushReplacement? Usa pushReplacement cuando NO quieres que el
// usuario pueda volver (pantalla de loading o login -> primera pantalla real).
// Si no, push: así el botón "atrás" funciona.
import 'package:flutter/material.dart';

import 'navigator_pop_screen.dart';
import 'pantalla_parametres.dart';

class NavigatorScreen extends StatelessWidget {
  const NavigatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Navigator'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // 1) PUSH SIN PARÁMETROS
          _Bloc(
            titol: 'Navigator.push',
            explicacio: 'Va a otra pantalla (la AÑADE a la pila). Atrás vuelve aquí.',
            boto: FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NavigatorPopScreen()),
                );
              },
              child: const Text('Anar a la pantalla següent'),
            ),
          ),

          // 2) PUSH CON PARÁMETROS
          _Bloc(
            titol: 'Navigator.push con parámetros',
            explicacio: 'Pasa datos por el constructor de la pantalla destino.',
            boto: FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PantallaParametres(nom: 'Joan'),
                  ),
                );
              },
              child: const Text('Anar amb el paràmetre "Joan"'),
            ),
          ),

          // 3) POP
          _Bloc(
            titol: 'Navigator.pop',
            explicacio: 'Quita ESTA pantalla de la pila y vuelve a la anterior. '
                'El botón "atrás" del AppBar hace exactamente lo mismo.',
            boto: FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tornar al menú'),
            ),
          ),

          // 4) PUSH REPLACEMENT
          _Bloc(
            titol: 'Navigator.pushReplacement',
            explicacio: 'Va a otra pantalla SACANDO la actual de la pila. '
                'En la pantalla destino, "atrás" te lleva al menú, no a esta.',
            boto: FilledButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const NavigatorPopScreen()),
                );
              },
              child: const Text('Anar i substituir aquesta pantalla'),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget privado para no repetir título + texto + botón 4 veces.
class _Bloc extends StatelessWidget {
  const _Bloc({required this.titol, required this.explicacio, required this.boto});

  final String titol;
  final String explicacio;
  final Widget boto; // un Widget también puede pasarse por constructor

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titol, style: theme.headlineSmall),
          const SizedBox(height: 8),
          Text(explicacio, style: theme.bodyLarge),
          const SizedBox(height: 8),
          boto,
        ],
      ),
    );
  }
}
