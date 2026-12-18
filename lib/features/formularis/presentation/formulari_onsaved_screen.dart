// ============================================================================
// formulari_onsaved_screen.dart  ->  FORMULARIO "CLÁSICO": validator + onSaved
// ============================================================================
// [Apuntes: "Formularis"] + [Repo bloc1: formulari1_screen.dart]
//
// PIEZAS:
//   Form(key: _formKey)  = contenedor que agrupa los campos.
//   GlobalKey<FormState> = "mando a distancia" para validar/guardar TODO a la vez.
//   TextFormField        = campo de texto preparado para vivir dentro de un Form.
//     decoration    -> aspecto (label, hint, iconos, borde)
//     textInputAction -> botón de acción del teclado (next / done)
//     validator     -> devuelve un String con el error, o null si es válido
//     onSaved       -> se ejecuta en form.save(); guarda el valor en una variable
//
// FLUJO AL PULSAR "ENVIAR":
//   1) form.validate()  -> lanza todos los validator. Si falla: return.
//   2) form.save()      -> lanza todos los onSaved y rellena las variables.
//   3) setState(...)    -> usa los datos guardados y redibuja.
//
// Aquí NO usamos TextEditingController: el valor lo recogemos en onSaved.
// (Compáralo con formulari_controllers_screen.dart)
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // para FilteringTextInputFormatter

class FormulariOnSavedScreen extends StatefulWidget {
  const FormulariOnSavedScreen({super.key});

  @override
  State<FormulariOnSavedScreen> createState() => _FormulariOnSavedScreenState();
}

class _FormulariOnSavedScreenState extends State<FormulariOnSavedScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _amagarContrasenya = true;
  static const _regions = ['Barcelona', 'Girona', 'Lleida', 'Tarragona'];

  // Variables donde onSaved deja los valores finales.
  String _savedNom = '';
  String _savedEmail = '';
  String _savedContrasenya = '';
  String _savedCodi = '';
  String _savedRegio = '';
  bool _savedCondicions = false;
  String _savedResum = '';

  void _enviar() {
    final form = _formKey.currentState!; // "!" = estoy seguro de que no es null
    if (!form.validate()) return; // 1) validar
    form.save(); // 2) guardar
    setState(() {
      // 3) construir el resumen. trim() quita espacios sobrantes; el ternario
      // (condición ? texto : '') muestra solo los campos con contenido.
      _savedResum = 'Nom: ${_savedNom.trim()}\n'
          'Email: ${_savedEmail.trim()}'
          '${_savedRegio.isNotEmpty ? '\nRegió: $_savedRegio' : ''}'
          '${_savedCodi.isNotEmpty ? '\nCodi: $_savedCodi' : ''}'
          '\nContrasenya: ${'*' * _savedContrasenya.length}'
          '\nCondicions: ${_savedCondicions ? 'Sí' : 'No'}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form: validator + onSaved')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ---------------- Texto obligatorio ----------------
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next, // salta al siguiente campo
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'El nom és obligatori.';
                if (v.trim().length < 2) return 'Massa curt (mín. 2 caràcters).';
                return null; // null = todo correcto
              },
              onSaved: (v) => _savedNom = v ?? '', // ?? '' por si fuera null
            ),
            const SizedBox(height: 12),

            // ---------------- Email con RegExp ----------------
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Correu',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress, // teclado con @
              textInputAction: TextInputAction.next,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'L\'email és obligatori.';
                final ok = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim());
                return ok ? null : 'Format d\'email no vàlid.';
              },
              onSaved: (v) => _savedEmail = v ?? '',
            ),
            const SizedBox(height: 12),

            // ---------------- Contraseña con ojo ----------------
            TextFormField(
              obscureText: _amagarContrasenya, // true = puntitos
              decoration: InputDecoration(
                labelText: 'Contrasenya',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lock_outline), // icono a la izquierda
                suffixIcon: IconButton(
                  // icono a la derecha, pulsable
                  onPressed: () =>
                      setState(() => _amagarContrasenya = !_amagarContrasenya),
                  icon: Icon(_amagarContrasenya
                      ? Icons.visibility
                      : Icons.visibility_off),
                ),
              ),
              validator: (v) => (v == null || v.length < 8 || v.length > 30)
                  ? 'Entre 8 i 30 caràcters.'
                  : null,
              onSaved: (v) => _savedContrasenya = v ?? '',
            ),
            const SizedBox(height: 12),

            // ---------------- Solo números ----------------
            TextFormField(
              keyboardType: TextInputType.number,
              // inputFormatters FILTRA lo que se puede teclear.
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'Codi numèric (6 dígits)',
                border: OutlineInputBorder(),
                prefixText: '# ',
              ),
              validator: (v) =>
                  (v != null && v.length < 6) ? 'Cal introduir 6 dígits.' : null,
              onSaved: (v) => _savedCodi = v ?? '',
            ),
            const SizedBox(height: 12),

            // ---------------- Desplegable DENTRO de un Form ----------------
            // DropdownButton no se integra solo en el Form. Se envuelve:
            //   FormField<String>   -> conecta con validate()/save()/reset()
            //   InputDecorator      -> le da borde y etiqueta como a un TextFormField
            //   DropdownButtonHideUnderline + DropdownButton -> el desplegable
            FormField<String>(
              initialValue: null, // null = sin selección inicial
              validator: (v) => v == null ? 'Tria una regió.' : null,
              onSaved: (v) => _savedRegio = v ?? '',
              // 'state' = FormFieldState: state.value (valor), state.errorText (error)
              builder: (state) {
                return InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Regió',
                    border: const OutlineInputBorder(),
                    errorText: state.errorText, // pinta el error en rojo
                  ),
                  child: DropdownButtonHideUnderline(
                    // quita la línea gris de abajo
                    child: DropdownButton<String>(
                      isExpanded: true, // ocupa todo el ancho
                      hint: const Text('Selecciona'), // se ve mientras value == null
                      value: state.value,
                      items: [
                        for (final r in _regions)
                          DropdownMenuItem(value: r, child: Text(r)),
                      ],
                      // didChange actualiza el valor, redibuja y limpia el error.
                      onChanged: state.didChange,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),

            // ---------------- Checkbox DENTRO de un Form ----------------
            FormField<bool>(
              initialValue: false,
              validator: (v) => v == true ? null : 'Cal confirmar les condicions.',
              onSaved: (v) => _savedCondicions = v ?? false,
              builder: (state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckboxListTile(
                      title: const Text('Accepto el tractament de dades'),
                      value: state.value ?? false, // CheckboxListTile no admite null
                      onChanged: (b) => state.didChange(b ?? false),
                      // leading = casilla a la izquierda; trailing (defecto) = derecha
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                    if (state.hasError) // mostrar el error a mano
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Text(
                          state.errorText!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),

            FilledButton(
              onPressed: _enviar,
              child: const Text('Validar i desar (onSaved)'),
            ),

            // Solo se muestra si hay resumen ('if' dentro de una lista).
            if (_savedResum.isNotEmpty) ...[
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  title: const Text('Últim guardat vàlid'),
                  subtitle: Text(_savedResum),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
