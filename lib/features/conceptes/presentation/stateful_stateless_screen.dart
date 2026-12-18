// ============================================================================
// stateful_stateless_screen.dart  ->  STATELESS vs STATEFUL
// ============================================================================
// [Apuntes: "StatelessWidget i StatefulWidget"] + [Repo bloc1: stateful_stateless.dart]
//
// REGLA RÁPIDA:
//   ¿La pantalla puede CAMBIAR por una interacción/tiempo/red? -> StatefulWidget
//   ¿Solo pinta lo que le pasan y no cambia?                   -> StatelessWidget
//
// StatelessWidget: textos, iconos, tarjetas, botones que solo llaman a una
//                  función recibida (onPressed), Padding/Row/Column.
// StatefulWidget : formularios (TextEditingController), Switch, Checkbox,
//                  animaciones, contadores, spinner de carga...
//
// En apps GRANDES se usa un gestor de estado (Riverpod) en vez de abusar de
// setState. Ver features/auth.
import 'package:flutter/material.dart';

// 1) El widget Stateful es solo una "carcasa" inmutable...
class StatefulStatelessScreen extends StatefulWidget {
  const StatefulStatelessScreen({super.key});

  @override
  State<StatefulStatelessScreen> createState() =>
      _StatefulStatelessScreenState();
}

// 2) ...y las variables que CAMBIAN viven en la clase State (la del "_").
class _StatefulStatelessScreenState extends State<StatefulStatelessScreen> {
  int _comptador = 0;
  int _comptadorSenseSetState = 0;
  bool _interruptor = false;
  final _controller = TextEditingController();

  // initState: se ejecuta UNA vez, al crear la pantalla, antes del 1r build.
  // Sitio ideal para inicializar cosas o cargar datos.
  @override
  void initState() {
    super.initState(); // siempre primero
    _controller.text = 'Text inicial';
  }

  // dispose: se ejecuta UNA vez, al destruir la pantalla.
  // Aquí se LIBERAN los recursos (controllers). Si no, hay fugas de memoria.
  @override
  void dispose() {
    _controller.dispose();
    super.dispose(); // siempre último
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Stateless vs Stateful'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Stateless: nunca cambia. 'const' = Flutter ni lo reconstruye.
          const _TitolEstatic('Yo soy un StatelessWidget: nunca cambio'),
          const SizedBox(height: 24),

          // --- setState: la forma de decir "he cambiado algo, redibuja" ---
          Text('Contador con setState: $_comptador'),
          FilledButton(
            onPressed: () {
              setState(() {
                _comptador++; // se cambia DENTRO de setState
              });
            },
            child: const Text('+1 (redibuja)'),
          ),
          const SizedBox(height: 16),

          // --- Lo que pasa SIN setState ---
          // La variable SÍ cambia, pero la pantalla no se redibuja, así que
          // sigues viendo el número viejo hasta que otro setState redibuje.
          Text('Contador SIN setState: $_comptadorSenseSetState'),
          FilledButton.tonal(
            onPressed: () {
              _comptadorSenseSetState++; // ¡no redibuja!
            },
            child: const Text('+1 (NO redibuja)'),
          ),
          const SizedBox(height: 24),

          // --- Control que cambia: Switch ---
          SwitchListTile(
            title: Text('Interruptor: ${_interruptor ? "ON" : "OFF"}'),
            value: _interruptor,
            onChanged: (valor) => setState(() => _interruptor = valor),
          ),
          const SizedBox(height: 16),

          // --- Entrada de texto: necesita TextEditingController ---
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Escribe algo',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}), // redibuja para mostrar el eco
          ),
          const SizedBox(height: 8),
          Text('Has escrito: ${_controller.text}'),
        ],
      ),
    );
  }
}

// Widget Stateless propio: recibe datos por constructor y los pinta.
class _TitolEstatic extends StatelessWidget {
  const _TitolEstatic(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.titleMedium);
  }
}
