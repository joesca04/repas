// ============================================================================
// formulari_controllers_screen.dart  ->  FORMULARIO CON CONTROLLERS
// ============================================================================
// [Tu práctica pt4: menu_lateral_screen.dart, la parte "Perfil"]
//
// En vez de onSaved, cada campo tiene un TextEditingController: un objeto que
// te deja LEER y ESCRIBIR el texto del campo cuando quieras (_nom.text).
//
// ¿onSaved o controller?
//   onSaved    -> el valor solo lo conoces en el momento de guardar. Sencillo y
//                 limpio si solo necesitas los datos al enviar.
//   controller -> puedes leer/cambiar el texto EN CUALQUIER MOMENTO (por ejemplo
//                 rellenar el campo con datos cargados de SharedPreferences).
//                 Coste: hay que crear cada controller y hacer dispose().
//
// ¿FormField<String> + InputDecorator, o DropdownButtonFormField?
//   DropdownButtonFormField (aquí) = el desplegable YA es un campo de Form:
//   mucho menos código. El FormField manual (en el otro archivo) sirve para
//   entender cómo funcionan por dentro los campos de formulario.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FormulariControllersScreen extends StatefulWidget {
  const FormulariControllersScreen({super.key});

  @override
  State<FormulariControllersScreen> createState() =>
      _FormulariControllersScreenState();
}

class _FormulariControllersScreenState extends State<FormulariControllersScreen> {
  final _formKey = GlobalKey<FormState>();

  // Un controller por campo de texto.
  final _nomController = TextEditingController();
  final _correuController = TextEditingController();
  final _contrasenyaController = TextEditingController();
  final _telefonController = TextEditingController();

  // El desplegable y el checkbox guardan su valor en variables del State.
  String? _idioma; // null = nada elegido
  bool _vullRebreInformacio = false;
  bool _mostrarContrasenya = false;

  // Los controllers son recursos: SIEMPRE se liberan en dispose().
  @override
  void dispose() {
    _nomController.dispose();
    _correuController.dispose();
    _contrasenyaController.dispose();
    _telefonController.dispose();
    super.dispose();
  }

  void _confirmar() {
    // Si algún validator devuelve un error, paramos.
    if (!_formKey.currentState!.validate()) return;

    // Leemos los datos directamente de los controllers.
    final resum = 'Nom: ${_nomController.text.trim()} · '
        'Correu: ${_correuController.text.trim()} · '
        'Idioma: ${_idioma ?? "cap"} · '
        'Info: ${_vullRebreInformacio ? "sí" : "no"}';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(resum)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form con controllers')),
      // SingleChildScrollView: permite hacer scroll si el teclado tapa campos.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          // ConstrainedBox limita el ancho máximo (útil en pantallas anchas).
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch, // ancho completo
                children: [
                  TextFormField(
                    controller: _nomController,
                    decoration: const InputDecoration(
                      labelText: 'Nom i cognoms',
                      border: OutlineInputBorder(),
                    ),
                    textInputAction: TextInputAction.next,
                    // Valida mientras el usuario escribe (sin esperar al botón).
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Introdueix el teu nom';
                      if (v.trim().length < 5) return 'Mínim 5 caràcters';
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _correuController,
                    decoration: const InputDecoration(
                      labelText: 'Correu electrònic',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (v) {
                      final correu = v?.trim() ?? ''; // ?. y ?? (null safety)
                      final ok =
                          RegExp(r'^[^\s@]+@[^\s@]+\.[a-zA-Z]{2,}$').hasMatch(correu);
                      return ok ? null : 'Format de correu incorrecte';
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _contrasenyaController,
                    obscureText: !_mostrarContrasenya,
                    decoration: InputDecoration(
                      labelText: 'Contrasenya',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        tooltip: _mostrarContrasenya ? 'Amagar' : 'Mostrar',
                        onPressed: () => setState(
                            () => _mostrarContrasenya = !_mostrarContrasenya),
                        icon: Icon(_mostrarContrasenya
                            ? Icons.visibility_off
                            : Icons.visibility),
                      ),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (v) {
                      final longitud = v?.length ?? 0;
                      return (longitud < 7 || longitud > 25)
                          ? 'Longitud entre 7 i 25 caràcters'
                          : null;
                    },
                  ),
                  const SizedBox(height: 20),
                  // Sin validator: es un campo opcional.
                  TextFormField(
                    controller: _telefonController,
                    decoration: const InputDecoration(
                      labelText: 'Telèfon',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                  const SizedBox(height: 20),

                  // DESPLEGABLE ya integrado en el Form (versión corta).
                  DropdownButtonFormField<String>(
                    initialValue: _idioma,
                    decoration: const InputDecoration(
                      labelText: 'Idioma',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'ES', child: Text('Espanyol')),
                      DropdownMenuItem(value: 'CA', child: Text('Català')),
                      DropdownMenuItem(value: 'FR', child: Text('Francès')),
                    ],
                    onChanged: (value) => setState(() => _idioma = value),
                  ),
                  const SizedBox(height: 20),

                  // CHECKBOX sencillo (sin validar): basta con una variable bool.
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text('Vull rebre informació'),
                    value: _vullRebreInformacio,
                    onChanged: (value) =>
                        setState(() => _vullRebreInformacio = value ?? false),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _confirmar,
                    child: const Text('Confirmar els canvis'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
