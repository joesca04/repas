// ============================================================================
// tema_tile.dart  ->  UN WIDGET PROPIO REUTILIZABLE
// ============================================================================
// [Apuntes: "Tips" -> "Crear el nostre propi Widget"]
// En vez de repetir 11 veces el mismo ListTile con borde y onTap, lo escribimos
// UNA vez aquí y lo reutilizamos pasándole datos por el CONSTRUCTOR.
//
// Es StatelessWidget porque solo pinta lo que le pasan (no tiene estado propio).
import 'package:flutter/material.dart';

class TemaTile extends StatelessWidget {
  const TemaTile({super.key, required this.titol, required this.pantalla});

  // "final" = se asigna una vez en el constructor y ya no cambia.
  final String titol;
  final Widget pantalla; // La pantalla a la que navegamos al tocar

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16), // separación entre tiles
      child: ListTile(
        title: Text(titol, style: Theme.of(context).textTheme.titleLarge),
        // Borde redondeado con el color principal del tema.
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Theme.of(context).colorScheme.primary),
          borderRadius: BorderRadius.circular(8),
        ),
        // Navigator.push: añade una pantalla ENCIMA de la pila (ver navegacio/).
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => pantalla),
        ),
      ),
    );
  }
}
