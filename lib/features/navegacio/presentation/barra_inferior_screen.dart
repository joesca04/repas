// ============================================================================
// barra_inferior_screen.dart  ->  BARRA DE NAVEGACIÓN INFERIOR
// ============================================================================
// [Repo bloc1: barra_navegacio_screen.dart]
// Nota: los apuntes NO explican esto; sale del repo.
//
// Piezas clave:
//   NavigationBar (en Scaffold.bottomNavigationBar) = los botones de abajo.
//   IndexedStack (en body)                          = muestra UNA de sus
//        pantallas según 'index', pero MANTIENE vivas las demás (conservan
//        scroll y estado). Si usaras un simple "if/switch" se reconstruirían
//        desde cero cada vez que cambias de pestaña.
//
// ¿Drawer o barra inferior? Barra inferior: pocas secciones (2-5) siempre
// visibles. Drawer: muchas secciones o secundarias, para no ocupar pantalla.
import 'package:flutter/material.dart';

import '../../llistats/presentation/llistat_llarg_screen.dart';

class BarraInferiorScreen extends StatefulWidget {
  const BarraInferiorScreen({super.key});

  @override
  State<BarraInferiorScreen> createState() => _BarraInferiorScreenState();
}

class _BarraInferiorScreenState extends State<BarraInferiorScreen> {
  int _index = 0; // pestaña activa
  static const _titols = ['Inici', 'Llistat', 'Config'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Barra inferior · ${_titols[_index]}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: IndexedStack(
        index: _index,
        children: const [
          Center(child: Icon(Icons.home, size: 64)),
          LlistatLlargScreen(mostrarAppBar: false), // reutilizamos una pantalla
          Center(child: Icon(Icons.settings, size: 64)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        // value = índice de la pestaña tocada. setState -> redibuja.
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined), // icono sin seleccionar
            selectedIcon: Icon(Icons.home), // icono seleccionado
            label: 'Inici',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_outlined),
            selectedIcon: Icon(Icons.list),
            label: 'Llistat',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Config',
          ),
        ],
      ),
    );
  }
}
