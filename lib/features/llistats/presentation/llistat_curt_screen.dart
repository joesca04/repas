// ============================================================================
// llistat_curt_screen.dart  ->  ListView (POCOS elementos)
// ============================================================================
// [Apuntes: "Llistes de dades"] + [Tu práctica pt4: llistat_curt_screen.dart]
//
// ListView normal: crea TODOS los hijos de golpe, estén o no en pantalla.
//   + Muy simple.   - Con muchos elementos gasta memoria y va lento.
//   => Úsalo SOLO con pocos elementos. Con muchos -> ListView.builder.
import 'package:flutter/material.dart';

import '../domain/usuari.dart';
import 'usuari_card.dart';

class LlistatCurtScreen extends StatelessWidget {
  const LlistatCurtScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de objetos: List<NomClasse> [Apuntes: Tips]
    final List<Usuari> usuaris = [
      const Usuari(nom: 'Juan', email: 'juan@gmail.com'),
      const Usuari(nom: 'Pablo', email: 'pablo@gmail.com'),
      const Usuari(nom: 'Carlos', email: 'carlos@gmail.com'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView (curt)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Cada hijo se escribe a mano, con su posición en la lista.
          UsuariCard(usuari: usuaris[0]),
          const Divider(), // línea separadora
          UsuariCard(usuari: usuaris[1]),
          const Divider(),
          UsuariCard(usuari: usuaris[2]),
          const Divider(),
          // También se pueden poner ListTile directamente:
          const ListTile(
            leading: Icon(Icons.star), // icono a la izquierda
            title: Text('Element 1'),
            subtitle: Text('Descripció del primer element'),
          ),
        ],
      ),
    );
  }
}
