// ============================================================================
// main.dart  ->  PUNTO DE ENTRADA DE LA APP
// ============================================================================
// Por convención es el archivo de inicio de cualquier proyecto Flutter.
// [Apuntes: "Estructura d'arxius" y "Pantalles principal i secundàries"]
//
// IDEA CLAVE:
//   main()      -> ejecuta runApp(), que arranca la app.
//   MaterialApp -> es el widget RAÍZ. Configura tema, fuentes, paleta de
//                  colores y el sistema de navegación de TODA la app.
//                  (Solo va UNA vez, aquí. Las demás pantallas usan Scaffold.)
// ============================================================================
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/menu/presentation/menu_principal_screen.dart';

void main() {
  // ProviderScope = "caja" donde Riverpod guarda el estado de los providers.
  // Solo hace falta si usas Riverpod (aquí lo usa la feature "auth").
  // Si NO usaras Riverpod sería simplemente: runApp(const MyApp());
  runApp(const ProviderScope(child: MyApp()));
}

// StatelessWidget porque la raíz no cambia durante la vida de la app.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chuleta Flutter',
      theme: ThemeData(
        // Genera toda una paleta de colores a partir de un color "semilla".
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MenuPrincipalScreen(), // La primera pantalla
    );
  }
}
