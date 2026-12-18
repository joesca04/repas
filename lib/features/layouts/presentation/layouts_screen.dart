// ============================================================================
// layouts_screen.dart  ->  LAYOUTS: Column, Row, Padding, Card, Text...
// ============================================================================
// [Apuntes: "Layouts"] + [Repo bloc1: layouts1_widget.dart] + imágenes de
// Scaffold / SafeArea / Card+InkWell.
//
// En Flutter la UI se construye COMPONIENDO widgets pequeños (un widget dentro
// de otro). Los layouts sirven para organizarlos en pantalla.
import 'package:flutter/material.dart';

import '../../navegacio/presentation/pantalla_parametres.dart';

class LayoutsScreen extends StatelessWidget {
  const LayoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final titol = Theme.of(context).textTheme.titleMedium;

    // SCAFFOLD = esqueleto de una pantalla Material (fondo, barra, cuerpo...)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layouts'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // SAFEAREA = evita que el contenido quede tapado por el notch, la cámara
      // o la barra de notificaciones del móvil.
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ---------------------------------------------------------------
            Text('Column + Row + Padding + Card + Text', style: titol),
            // CARD = tarjeta con fondo, esquinas redondeadas y sombra.
            Card(
              elevation: 4, // tamaño de la sombra
              child: Padding(
                // PADDING = espacio interior alrededor de su hijo.
                padding: const EdgeInsets.all(16),
                // COLUMN = hijos en vertical (uno debajo de otro).
                child: Column(
                  mainAxisSize: MainAxisSize.min, // ocupa solo lo necesario
                  crossAxisAlignment: CrossAxisAlignment.start, // a la izquierda
                  children: [
                    const Text(
                      'Usuari',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12), // SizedBox = hueco vacío
                    // ROW = hijos en horizontal (uno al lado de otro).
                    const Row(
                      children: [
                        Icon(Icons.person),
                        SizedBox(width: 8),
                        Text('Nom: Joan Pera'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.email),
                        SizedBox(width: 8),
                        Text('Correu: joan@exemple.com'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ---------------------------------------------------------------
            Text('Row: alineación y Expanded', style: titol),
            // mainAxisAlignment = eje PRINCIPAL (en Row: horizontal).
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('Izquierda'), Text('Derecha')],
            ),
            const SizedBox(height: 8),
            // Expanded + flex = reparte el espacio sobrante en proporción.
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 40,
                    color: Colors.deepPurple.shade100,
                    alignment: Alignment.center,
                    child: const Text('flex 1'),
                  ),
                ),
                Expanded(
                  flex: 2, // el doble de ancho
                  child: Container(
                    height: 40,
                    color: Colors.deepPurple.shade200,
                    alignment: Alignment.center,
                    child: const Text('flex 2'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ---------------------------------------------------------------
            Text('Card CLICABLE (opción A: InkWell)', style: titol),
            // InkWell da el 'onTap' y el efecto de tinta. Dentro puede ir
            // CUALQUIER widget (varias líneas, iconos...).
            Card(
              // Recorta el efecto tinta a las esquinas redondeadas de la Card.
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const PantallaParametres(nom: 'Joan'),
                    ),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Toca la tarjeta',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Abre otra pantalla pasándole el nombre "Joan"'),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text('Card CLICABLE (opción B: ListTile)', style: titol),
            // Si solo hay UN texto, ListTile es más corto: ya trae onTap.
            Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                title: const Text('Nom usuari'),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Has tocado el ListTile')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      // Otro hueco típico del Scaffold: el botón flotante.
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
