// ============================================================================
// pantalla_parametres.dart  ->  PANTALLA QUE RECIBE UN PARÁMETRO
// ============================================================================
// [Apuntes: "Navegació entre pantalles amb Navigator" + imágenes 7 y 8]
// El parámetro se declara en el CONSTRUCTOR del widget destino:
//   const PantallaParametres({super.key, required this.nom});
// y quien navega lo pasa así:
//   Navigator.push(context, MaterialPageRoute(
//     builder: (context) => PantallaParametres(nom: 'Joan')));
import 'package:flutter/material.dart';

class PantallaParametres extends StatelessWidget {
  const PantallaParametres({super.key, required this.nom});

  final String nom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El AppBar pone SOLO una flecha "atrás" que hace Navigator.pop.
      appBar: AppBar(title: Text(nom)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Usuari $nom', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(context), // volver atrás
              child: const Text('Tornar'),
            ),
          ],
        ),
      ),
    );
  }
}
