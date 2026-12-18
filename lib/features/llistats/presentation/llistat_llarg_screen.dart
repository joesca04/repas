// ============================================================================
// llistat_llarg_screen.dart  ->  ListView.builder (MUCHOS elementos)
// ============================================================================
// [Apuntes: "Llistes de dades"] + [Tu práctica pt4: llistat_llarg_screen.dart]
//
// ListView.builder: crea los elementos A MEDIDA que aparecen en pantalla; los
// que salen de la vista se destruyen o se reciclan => ahorra memoria.
//   => Mejor que ListView cuando hay muchos elementos (o no sabes cuántos).
//   itemCount   = cuántos elementos hay en total
//   itemBuilder = función que construye el elemento número 'index'
import 'package:flutter/material.dart';

import '../domain/usuari.dart';
import 'usuari_card.dart';

class LlistatLlargScreen extends StatelessWidget {
  // Parámetro con valor por defecto: si no lo pasas, mostrarAppBar = true.
  const LlistatLlargScreen({super.key, this.mostrarAppBar = true});

  // Si es false no se dibuja el AppBar. Útil cuando esta pantalla va DENTRO de
  // otro Scaffold (menú lateral, barra inferior), que ya tiene el suyo.
  final bool mostrarAppBar;

  @override
  Widget build(BuildContext context) {
    // List.generate(n, función) crea n elementos. Simula una lista de 100.
    final List<Usuari> usuaris = List.generate(
      100,
      (index) => Usuari(
        nom: 'Usuari ${index + 1}',
        email: 'usuari${index + 1}@gmail.com',
      ),
    );

    return Scaffold(
      // Operador ternario: condición ? siSí : siNo
      appBar: mostrarAppBar
          ? AppBar(
              title: const Text('ListView.builder (largo)'),
              backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            )
          : null,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: usuaris.length,
        // Solo se llama para los elementos VISIBLES.
        itemBuilder: (BuildContext context, int index) {
          return UsuariCard(usuari: usuaris[index]);
        },
      ),
    );
  }
}
