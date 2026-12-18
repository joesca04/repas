// ============================================================================
// usuari_card.dart  ->  WIDGET PROPIO PARA PINTAR UN OBJETO
// ============================================================================
// [Apuntes: "Tips" -> "Crear el nostre propi Widget"] + [Tu práctica pt4]
// Recibe un Usuari por constructor y lo dibuja. Así las listas quedan cortas:
// en vez de repetir el diseño, repiten UsuariCard(usuari: ...).
import 'package:flutter/material.dart';

import '../../navegacio/presentation/pantalla_parametres.dart';
import '../domain/usuari.dart';

class UsuariCard extends StatelessWidget {
  const UsuariCard({super.key, required this.usuari});

  final Usuari usuari;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Al tocar: navegar pasando un dato (el nombre) a la otra pantalla.
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PantallaParametres(nom: usuari.nom),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Se usa la INSTANCIA recibida: usuari.nom, usuari.email
              Text(
                usuari.nom,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(usuari.email),
            ],
          ),
        ),
      ),
    );
  }
}
