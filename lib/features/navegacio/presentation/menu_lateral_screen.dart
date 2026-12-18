// ============================================================================
// menu_lateral_screen.dart  ->  MENÚ LATERAL (Drawer)
// ============================================================================
// [Tu práctica pt4: menu_lateral_screen.dart] + [Repo bloc1: menu_lateral_screen.dart]
// Nota: los apuntes NO explican el Drawer; esto sale de los dos repos.
//
// Drawer = panel que se desliza desde la izquierda. Se pone en Scaffold(drawer:).
//
// DOS formas de usarlo (las dos aparecen en tus repos):
//   A) bloc1: cada opción hace Navigator.push a OTRA pantalla.
//   B) pt4  : una sola pantalla con un índice (_index) que cambia el contenido
//      del body. <- la usada aquí. Más simple: no apilas pantallas.
import 'package:flutter/material.dart';

import '../../llistats/presentation/llistat_llarg_screen.dart';

class MenuLateralScreen extends StatefulWidget {
  const MenuLateralScreen({super.key});

  @override
  State<MenuLateralScreen> createState() => _MenuLateralScreenState();
}

class _MenuLateralScreenState extends State<MenuLateralScreen> {
  int _index = 0; // qué opción del menú está activa
  static const _titols = ['Inici', 'Llistat', 'Perfil'];

  void _seleccionar(int index) {
    setState(() => _index = index); // cambia el contenido
    Navigator.pop(context); // cierra el drawer (el drawer también está en la pila)
  }

  // Devuelve el contenido según la opción elegida.
  Widget _pagina() {
    switch (_index) {
      case 0:
        return const Center(child: Text('Pantalla inici', style: TextStyle(fontSize: 24)));
      case 1:
        // false = sin AppBar propio, porque ya tenemos el de este Scaffold.
        return const LlistatLlargScreen(mostrarAppBar: false);
      default:
        return const Center(child: Text('Pantalla perfil', style: TextStyle(fontSize: 24)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menú lateral · ${_titols[_index]}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Con drawer, el AppBar muestra el icono "hamburguesa" EN LUGAR de la
        // flecha atrás. Por eso añadimos una flecha manual (como en bloc1).
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // sin hueco arriba: la cabecera llega al borde
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text('Menú', style: TextStyle(fontSize: 24)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inici'),
              selected: _index == 0, // resalta la opción activa
              onTap: () => _seleccionar(0),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Llistat'),
              selected: _index == 1,
              onTap: () => _seleccionar(1),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Perfil'),
              selected: _index == 2,
              onTap: () => _seleccionar(2),
            ),
          ],
        ),
      ),
      body: _pagina(),
    );
  }
}
