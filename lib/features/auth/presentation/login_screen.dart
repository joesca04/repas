// ============================================================================
// presentation/login_screen.dart  ->  PANTALLA CON RIVERPOD (PRESENTATION)
// ============================================================================
// [Imagen de carpetas: "presentation/ --> Pantalla i controlador Riverpod"]
// ⚠️ Igual que auth_controller.dart: el código Riverpod no sale de tus fuentes.
//
// ConsumerStatefulWidget = StatefulWidget + acceso a 'ref'.
// Se usa Stateful (y no ConsumerWidget) porque necesitamos TextEditingController
// con su dispose(). Si no necesitaras State propio: ConsumerWidget.
//
// La pantalla NO sabe de repositorios ni de internet: solo mira el estado y
// llama a los métodos del controlador. Toda la lógica está en otras capas.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController(text: 'joan@exemple.com');
  final _passwordController = TextEditingController(text: '123456');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // watch: cada vez que el estado cambie, build() se ejecuta de nuevo.
    final estat = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login (capas + Riverpod)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        // Según el estado se muestra una cosa u otra.
        child: estat.usuari != null
            ? _benvinguda(estat.usuari!.nom)
            : _formulari(estat),
      ),
    );
  }

  Widget _benvinguda(String nom) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Benvingut, $nom', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          FilledButton(
            // read: solo ejecutar una acción, sin escuchar cambios.
            onPressed: () => ref.read(authControllerProvider.notifier).logout(),
            child: const Text('Tancar sessió'),
          ),
        ],
      ),
    );
  }

  Widget _formulari(AuthState estat) {
    return ListView(
      children: [
        TextField(
          controller: _emailController,
          decoration: const InputDecoration(
            labelText: 'Correu',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Contrasenya (prova 123456)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        if (estat.error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              estat.error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        // Spinner mientras carga; si no, el botón.
        if (estat.carregant)
          const Center(child: CircularProgressIndicator())
        else
          FilledButton(
            onPressed: () => ref.read(authControllerProvider.notifier).login(
                  email: _emailController.text.trim(),
                  password: _passwordController.text,
                ),
            child: const Text('Entrar'),
          ),
      ],
    );
  }
}
