// ============================================================================
// variables_screen.dart  ->  VARIABLES, TIPOS, NULL SAFETY Y CONSTRUCTORES
// ============================================================================
// [Repo bloc1: variables_tipus.dart, declaracio_variables.dart, null_safety.dart,
//  constructor_params.dart] — aquí juntados en una sola pantalla.
import 'package:flutter/material.dart';

class VariablesScreen extends StatelessWidget {
  const VariablesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    // ---------------------------------------------------------------------
    // 1) TIPOS BÁSICOS
    // ---------------------------------------------------------------------
    final String nom = 'Bola de drac'; // texto
    final int nivell = 25; // número entero
    final double pes = 6.0; // número con decimales
    final bool esFavorit = true; // verdadero / falso

    // ---------------------------------------------------------------------
    // 2) var / final / const / late / dynamic
    // ---------------------------------------------------------------------
    // var     -> Dart deduce el tipo (aquí String) y se puede REASIGNAR.
    var nomVar = 'Charmander';
    nomVar = 'Charmeleon'; // OK: mismo tipo (String)

    // final   -> se asigna UNA vez, pero el valor puede calcularse al EJECUTAR.
    final momentCaptura = DateTime.now();

    // const   -> valor conocido al COMPILAR. No cambia nunca.
    const maxEquip = 6;

    // late    -> "te prometo que le daré valor antes de usarla".
    late String descripcio;
    descripcio = 'Pokémon de tipus foc';

    // dynamic -> puede cambiar de TIPO. Evitar: pierdes la ayuda del compilador.
    dynamic flexible = 3; // int
    flexible = 'Ara sóc un String'; // ahora String

    // ---------------------------------------------------------------------
    // 3) NULL SAFETY
    // ---------------------------------------------------------------------
    // String  -> NUNCA puede ser null.      String? -> PUEDE ser null.
    final String? sobrenom = null;
    // ?.  -> "si no es null, haz esto; si lo es, devuelve null"
    final longitudONull = sobrenom?.length;
    // ??  -> "si es null, usa este valor de reserva"
    final sobrenomOReserva = sobrenom ?? 'Sense sobrenom';

    return Scaffold(
      appBar: AppBar(title: const Text('Variables y null safety')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Tipos básicos', style: theme.titleLarge),
          _Fila('nom (String)', nom),
          _Fila('nivell (int)', '$nivell'), // $variable dentro de un texto
          _Fila('pes (double)', '$pes kg'),
          _Fila('esFavorit (bool)', '$esFavorit'),
          const Divider(height: 32),
          Text('var / final / const / late / dynamic', style: theme.titleLarge),
          _Fila('var nomVar', nomVar),
          _Fila('final momentCaptura', momentCaptura.toString()),
          _Fila('const maxEquip', '$maxEquip'),
          _Fila('late descripcio', descripcio),
          // ${ ... } cuando dentro hay una expresión (no solo un nombre).
          _Fila('dynamic flexible', '$flexible (${flexible.runtimeType})'),
          const Divider(height: 32),
          Text('Null safety', style: theme.titleLarge),
          _Fila('sobrenom (String?)', sobrenom ?? 'null'),
          _Fila('sobrenom?.length', '$longitudONull'),
          _Fila('sobrenom ?? reserva', sobrenomOReserva),
          const Divider(height: 32),
          Text('Constructor y parámetros', style: theme.titleLarge),
          // name es OPCIONAL (String?) -> puedo no pasarlo.
          const EtiquetaOpcional(),
          const EtiquetaOpcional(nom: 'Text passat al constructor'),
          // nom es OBLIGATORIO (required) -> el compilador te obliga a pasarlo.
          const EtiquetaObligatoria(nom: 'Obligatori'),
        ],
      ),
    );
  }
}

// Widget privado (empieza por _): solo se puede usar dentro de este archivo.
class _Fila extends StatelessWidget {
  const _Fila(this.etiqueta, this.valor);
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Expanded reparte el ancho: flex 2 + flex 3 = 2/5 y 3/5 de la fila.
          Expanded(flex: 2, child: Text(etiqueta, style: theme.bodySmall)),
          Expanded(
            flex: 3,
            child: Text(
              valor,
              style: theme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

// ---- CONSTRUCTORES ----------------------------------------------------------
// "this.nom" en el constructor = asigna el parámetro directamente al atributo.
// "super.key" = pasa la 'key' del widget al padre (siempre se pone).
class EtiquetaOpcional extends StatelessWidget {
  const EtiquetaOpcional({super.key, this.nom}); // sin required -> opcional
  final String? nom; // ? porque puede no llegar

  @override
  Widget build(BuildContext context) {
    return Text(nom ?? 'Sense valor passat al constructor');
  }
}

class EtiquetaObligatoria extends StatelessWidget {
  const EtiquetaObligatoria({super.key, required this.nom}); // required
  final String nom; // sin ? -> nunca null

  @override
  Widget build(BuildContext context) => Text(nom);
}
