// ============================================================================
// shared_preferences_screen.dart  ->  GUARDAR DATOS EN EL DISPOSITIVO
// ============================================================================
// [Apuntes: "Flutter i Dart" (SharedPreferences)] + [Repo bloc1:
//  shared_preferences_screen.dart] + imagen 9.
//
// SharedPreferences guarda pares clave -> valor (String, int, bool...) en el
// disco, así que SOBREVIVEN al cerrar la app. Ideal para ajustes pequeños.
//
// PASOS:
//  1) Dependencia en pubspec.yaml:   shared_preferences: ^2.5.5
//  2) Leer los valores en initState (a través de una función async auxiliar).
//  3) Escribir con await cuando el usuario cambia algo.
//
// ¿POR QUÉ async / await?
//   Leer/escribir en disco (I/O) NO es instantáneo. 'async' deja que la app
//   siga fluida; 'await' PAUSA esa función hasta tener el dato real. Sin await
//   obtendrías un Future sin resolver (no el valor).
//
// ¿POR QUÉ initState no es async?
//   Porque initState no puede devolver Future. Se llama a una función async
//   aparte (_carregarDades) sin 'await'.
//
// ¿POR QUÉ "if (!mounted) return;"?
//   Durante un await el usuario puede haber salido de la pantalla. Si luego
//   llamas a setState, da error "setState() called after dispose()".
//   'mounted' = true mientras el widget sigue vivo en el árbol.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Claves como constantes: evita errores de escritura en los textos.
const _kVisites = 'chuleta_visites';
const _kSobrenom = 'chuleta_sobrenom';
const _kConsells = 'chuleta_consells';
const _clausDemo = {_kVisites, _kSobrenom, _kConsells}; // Set de claves

class SharedPreferencesScreen extends StatefulWidget {
  const SharedPreferencesScreen({super.key});

  @override
  State<SharedPreferencesScreen> createState() => _SharedPreferencesScreenState();
}

class _SharedPreferencesScreenState extends State<SharedPreferencesScreen> {
  // Versión "Async" de la API: cada get/set devuelve un Future (hay que await).
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();
  final _sobrenomController = TextEditingController();

  bool _carregant = true; // true mientras leemos del disco -> spinner
  int _visites = 0;
  bool _mostrarConsells = true;

  @override
  void initState() {
    super.initState();
    _carregarDades(); // inicia la carga; no se espera aquí
  }

  @override
  void dispose() {
    _sobrenomController.dispose();
    super.dispose();
  }

  // LEER ------------------------------------------------------------------
  Future<void> _carregarDades() async {
    // await ANTES del setState: así las variables ya tienen su valor real.
    final visites = await _prefs.getInt(_kVisites);
    final sobrenom = await _prefs.getString(_kSobrenom);
    final consells = await _prefs.getBool(_kConsells);

    if (!mounted) return; // ¿sigue viva la pantalla? Si no, salimos.

    setState(() {
      // Si no hay nada guardado, el valor es null -> usamos uno por defecto (??)
      _visites = visites ?? 0;
      _sobrenomController.text = sobrenom ?? '';
      _mostrarConsells = consells ?? true;
      _carregant = false; // ya podemos mostrar la pantalla
    });
  }

  // ESCRIBIR --------------------------------------------------------------
  Future<void> _sumarVisita() async {
    final nou = _visites + 1;
    await _prefs.setInt(_kVisites, nou); // 1) guardar en disco
    if (!mounted) return; // 2) comprobar
    setState(() => _visites = nou); // 3) redibujar
  }

  Future<void> _desarSobrenom() async {
    final text = _sobrenomController.text.trim();
    await _prefs.setString(_kSobrenom, text);
    if (!mounted) return; // obligatorio antes de usar 'context' tras un await
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Sobrenom "$text" desat')));
  }

  Future<void> _canviarConsells(bool valor) async {
    await _prefs.setBool(_kConsells, valor);
    if (!mounted) return;
    setState(() => _mostrarConsells = valor);
  }

  Future<void> _esborrar() async {
    // allowList: borra SOLO estas claves, no todo lo de la app.
    await _prefs.clear(allowList: _clausDemo);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Claus esborrades')));
    await _carregarDades(); // releer para reflejarlo en pantalla
  }

  @override
  Widget build(BuildContext context) {
    // Mientras se lee del disco mostramos un spinner.
    if (_carregant) {
      return Scaffold(
        appBar: AppBar(title: const Text('SharedPreferences')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('SharedPreferences')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: const Text('Visites (int)'),
              subtitle: Text('Valor guardat: $_visites'),
              trailing: FilledButton(onPressed: _sumarVisita, child: const Text('+1')),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _sobrenomController,
            decoration: const InputDecoration(
              labelText: 'Sobrenom (String)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton.tonal(
              onPressed: _desarSobrenom,
              child: const Text('Desar sobrenom'),
            ),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Mostrar consells (bool)'),
            value: _mostrarConsells,
            onChanged: _canviarConsells,
          ),
          if (_mostrarConsells)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text('Consell: cierra y reabre la app; los datos siguen aquí.'),
              ),
            ),
          const SizedBox(height: 24),
          TextButton.icon(
            onPressed: _esborrar,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Esborrar només aquestes claus'),
          ),
        ],
      ),
    );
  }
}
