// ============================================================================
// menu_principal_screen.dart  ->  ÍNDICE DE LA CHULETA
// ============================================================================
// Cada entrada abre una pantalla con UN tema explicado en sus comentarios.
// Estructura de una pantalla secundaria [Apuntes: "Pantalles principal i secundàries"]:
//   Scaffold  -> esqueleto visual estándar (fondo, barra superior, cuerpo...)
//   AppBar    -> barra superior (opcional)
//   body      -> contenido principal (esencial)
import 'package:flutter/material.dart';

import '../../auth/presentation/login_screen.dart';
import '../../conceptes/presentation/stateful_stateless_screen.dart';
import '../../conceptes/presentation/variables_screen.dart';
import '../../formularis/presentation/formulari_controllers_screen.dart';
import '../../formularis/presentation/formulari_onsaved_screen.dart';
import '../../formularis/presentation/shared_preferences_screen.dart';
import '../../layouts/presentation/layouts_screen.dart';
import '../../llistats/presentation/llistat_curt_screen.dart';
import '../../llistats/presentation/llistat_llarg_screen.dart';
import '../../navegacio/presentation/barra_inferior_screen.dart';
import '../../navegacio/presentation/menu_lateral_screen.dart';
import '../../navegacio/presentation/navigator_screen.dart';
import 'tema_tile.dart';

class MenuPrincipalScreen extends StatelessWidget {
  const MenuPrincipalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // inversePrimary = color del tema pensado para fondos de AppBar.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Chuleta Flutter'),
      ),
      // ListView porque son varias entradas y puede no caber en pantalla.
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          TemaTile(titol: '1. Variables y null safety', pantalla: VariablesScreen()),
          TemaTile(titol: '2. Stateless vs Stateful', pantalla: StatefulStatelessScreen()),
          TemaTile(titol: '3. Layouts (Column, Row, Card...)', pantalla: LayoutsScreen()),
          TemaTile(titol: '4a. ListView (lista corta)', pantalla: LlistatCurtScreen()),
          TemaTile(titol: '4b. ListView.builder (lista larga)', pantalla: LlistatLlargScreen()),
          TemaTile(titol: '5. Navigator (push, pop, replace)', pantalla: NavigatorScreen()),
          TemaTile(titol: '6. Menú lateral (Drawer)', pantalla: MenuLateralScreen()),
          TemaTile(titol: '7. Barra de navegación inferior', pantalla: BarraInferiorScreen()),
          TemaTile(titol: '8. Formulario con onSaved', pantalla: FormulariOnSavedScreen()),
          TemaTile(titol: '9. Formulario con controllers', pantalla: FormulariControllersScreen()),
          TemaTile(titol: '10. SharedPreferences', pantalla: SharedPreferencesScreen()),
          TemaTile(titol: '11. Capas + Riverpod (login)', pantalla: LoginScreen()),
        ],
      ),
    );
  }
}
