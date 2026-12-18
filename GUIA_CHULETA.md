# 📘 Guía-chuleta Flutter + Dart

Complementa al proyecto `chuleta_flutter` (cada ejemplo está ahí, ejecutable y comentado).
Aquí: **qué es → para qué sirve → cuándo uso uno u otro**.

**Etiquetas de origen** (solo he usado tus fuentes):
`[Apuntes]` tus 9 documentos · `[bloc1]` repo `flutter_bloc1` · `[pt4]` tu práctica `espinoza_flutter_pt4` · `[Imagen]` capturas / árbol de carpetas · `[⚠️]` no está en tus fuentes: es mi explicación o corrección, contrástala.

**Índice:** 1. Estructura · 2. Pantallas · 3. Variables y null safety · 4. Stateless/Stateful · 5. Layouts · 6. Listas · 7. Clases y widgets propios · 8. Navegación · 9. Formularios · 10. SharedPreferences · 11. Capas y Riverpod · 12. Errores y avisos

---

## 1. Estructura del proyecto `[Apuntes: Estructura d'arxius]`

| Archivo | Para qué sirve |
|---|---|
| `lib/main.dart` | Archivo de inicio. Contiene `main()`, que ejecuta `runApp()`. |
| `pubspec.yaml` | Dependencias, imágenes y tipografías. |
| `lib/` | Todo tu código. Una subcarpeta por funcionalidad (`features/xxx`). |

Dentro de cada feature, 4 capas `[Apuntes + Imagen]`:

```
lib/features/auth/
├── domain/        --> Entidades y contratos puros (user.dart, auth_repository.dart)
├── data/          --> Peticiones externas y repositorio real (auth_repository_impl.dart)
├── application/   --> Orquestación del flujo / casos de uso (login_use_case.dart)
└── presentation/  --> Pantalla y controlador Riverpod (login_screen.dart, auth_controller.dart)
```

> En `[bloc1]` y `[pt4]` solo existe `presentation/` (y `domain/` en pt4 con `usuaris.dart`). Es normal: las otras capas aparecen cuando hay datos externos o lógica.

---

## 2. Pantalla principal y secundarias `[Apuntes + Imágenes 1-3]`

```dart
// main.dart  -> UNA sola vez. Es la RAÍZ de la app
MaterialApp(
  title: 'La Meva App',
  theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
  home: const HomeScreen(),
);

// Cualquier pantalla -> Scaffold
Scaffold(
  appBar: AppBar(title: const Text('Títol')),       // (opcional) barra superior
  body: SafeArea(child: Text('Contingut')),          // (esencial) contenido
  floatingActionButton: FloatingActionButton(onPressed: () {}, child: const Icon(Icons.add)),
);
```

| Widget | Qué es / para qué |
|---|---|
| `MaterialApp` | Widget raíz: tema, fuentes, colores y **sistema de navegación** de toda la app. |
| `Scaffold` | Esqueleto visual de una pantalla (fondo, barra, cuerpo, botón flotante, drawer…). |
| `SafeArea` | Protege el contenido del notch, la cámara y la zona de notificaciones. |

**Regla:** `MaterialApp` 1 vez (en `main.dart`); `Scaffold` 1 por pantalla.

---

## 3. Variables, tipos y null safety `[bloc1]`

```dart
final String nom = 'Bola';  final int nivell = 25;  final double pes = 6.0;  final bool ok = true;

var a = 'x';          a = 'y';              // deduce tipo; SE PUEDE reasignar
final ara = DateTime.now();                 // una sola asignación; valor calculado al EJECUTAR
const max = 6;                              // constante conocida al COMPILAR
late String desc;     desc = 'luego';       // "te prometo asignarla antes de usarla"
dynamic d = 3;        d = 'texto';          // cambia de TIPO (evitar)

String  a1 = 'nunca null';
String? a2 = null;                          // ? = puede ser null
a2?.length;                                 // ?. -> si no es null, hazlo; si lo es, devuelve null
a2 ?? 'reserva';                            // ?? -> si es null, usa la reserva
```

| ¿Cuál uso? | Cuándo |
|---|---|
| `const` | Valor fijo conocido al compilar (y widgets que nunca cambian: `const Text('hola')`). |
| `final` | Se asigna una vez pero el valor puede venir de ejecutar algo (`DateTime.now()`, atributos de clase). **El más habitual.** |
| `var` | Valor que SÍ cambiará más adelante. |
| `late` | No puedes dar valor aún pero lo harás antes de usarla. |
| `dynamic` | Casi nunca: pierdes la ayuda del compilador. |

**Interpolación en textos:** `'$variable'` y `'${expresion.larga}'`.

**Constructores:**
```dart
const Etiqueta({super.key, this.nom});            // nom opcional (String? nom)
const Etiqueta({super.key, required this.nom});   // nom obligatorio (String nom)
```

---

## 4. StatelessWidget vs StatefulWidget `[Apuntes + bloc1]`

```dart
class Titol extends StatelessWidget {            // no cambia
  const Titol({super.key});
  @override
  Widget build(BuildContext context) => const Text('Hola');
}

class Comptador extends StatefulWidget {         // cambia
  const Comptador({super.key});
  @override
  State<Comptador> createState() => _ComptadorState();
}
class _ComptadorState extends State<Comptador> {
  int _n = 0;
  @override void initState() { super.initState(); /* 1 vez al crear */ }
  @override void dispose()   { /* liberar controllers */ super.dispose(); }
  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: () => setState(() => _n++),        // setState = "redibuja"
    child: Text('$_n'),
  );
}
```

| | `StatelessWidget` | `StatefulWidget` |
|---|---|---|
| ¿Cambia con el tiempo/usuario? | No | **Sí** |
| Ejemplos | Textos, iconos, tarjetas, botones que solo llaman a `onPressed`, `Padding/Row/Column` | Formularios, `Switch`, `Checkbox`, contadores, spinner de carga, animaciones |
| Ciclo de vida | Solo `build` | `initState` → `build` (muchas veces) → `dispose` |
| Coste | Más simple y ligero | Más código |

**Cómo elegir:** empieza SIEMPRE por `Stateless`; pásalo a `Stateful` solo cuando necesites guardar algo que cambia y redibujar.
**`setState` vs Riverpod:** `setState` para estado LOCAL de una pantalla; en apps grandes o estado COMPARTIDO entre pantallas, un gestor (Riverpod) `[Apuntes]`.
**Si cambias una variable sin `setState`**, la variable cambia pero la pantalla NO se redibuja.

---

## 5. Layouts `[Apuntes: Layouts + bloc1 + Imagen 6]`

| Widget | Qué hace |
|---|---|
| `Column` | Hijos en **vertical**. |
| `Row` | Hijos en **horizontal**. |
| `Padding` | Espacio **interior** alrededor de un hijo. |
| `Card` | Tarjeta con fondo, esquinas redondeadas y sombra. |
| `Text` | Texto con estilo (`fontSize`, `fontWeight`, color…). |
| `SizedBox` | Hueco vacío (`height:` / `width:`). |
| `Expanded(flex:)` | Reparte el espacio sobrante entre los hijos de una `Row/Column`. |

```dart
Card(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,   // eje CRUZADO (en Column: horizontal)
      mainAxisSize: MainAxisSize.min,                 // ocupa solo lo necesario
      children: [Text('Usuari'), SizedBox(height: 12), Row(children: [Icon(Icons.person), SizedBox(width: 8), Text('Joan')])],
    ),
  ),
)
```

### Card clicable: `InkWell` vs `ListTile` `[Apuntes]`
```dart
// A) InkWell: la Card tiene VARIOS widgets dentro
Card(clipBehavior: Clip.antiAlias,
  child: InkWell(onTap: () { /* acción */ }, child: Padding(/* Column con varios widgets */)));

// B) ListTile: la Card tiene UN solo texto (más corto, ya trae onTap)
Card(clipBehavior: Clip.antiAlias,
  child: ListTile(title: const Text('Nom usuari'), onTap: () { /* acción */ }));
```
**Elige** `ListTile` si es una línea/título simple; `InkWell` si el contenido es libre (columna con título+subtítulo+iconos…). `clipBehavior: Clip.antiAlias` hace que el efecto al tocar respete las esquinas redondeadas.

---

## 6. Listas `[Apuntes: Llistes de dades + Imágenes 4-5]`

```dart
// ListView: pocos elementos (crea TODOS de golpe)
ListView(padding: const EdgeInsets.all(16), children: [ListTile(...), Divider(), ListTile(...)]);

// ListView.builder: muchos elementos (crea solo los VISIBLES)
ListView.builder(
  itemCount: opcions.length,
  itemBuilder: (BuildContext context, int index) => ListTile(title: Text(opcions[index])),
);
```

| | `ListView` | `ListView.builder` |
|---|---|---|
| Cuándo | **Pocos** elementos | **Muchos** (o no sabes cuántos) |
| Cómo crea | Todos a la vez | A medida que aparecen; los que salen se destruyen/reciclan |
| Memoria | Más | **Menos** |
| Sintaxis | `children: [...]` | `itemCount` + `itemBuilder` |

**Trucos:** `List.generate(100, (i) => ...)` crea una lista de prueba · `Divider()` separa elementos · `ListTile(leading:, title:, subtitle:, trailing:, onTap:)` es la fila estándar.

---

## 7. Clases modelo y widgets propios `[Apuntes: Tips + pt4]`

```dart
// 1) Clase modelo (domain)
class Usuari {
  final String nom;
  final String email;
  const Usuari({required this.nom, required this.email});
}

// 2) Lista de objetos
final List<Usuari> usuaris = [Usuari(nom: 'Joan', email: 'joan@gmail.com')];

// 3) Widget propio que pinta UN objeto
class UsuariCard extends StatelessWidget {
  const UsuariCard({super.key, required this.usuari});
  final Usuari usuari;
  @override
  Widget build(BuildContext context) => ListTile(title: Text(usuari.nom), subtitle: Text(usuari.email));
}

// 4) Uso: la lista queda corta
ListView.builder(itemCount: usuaris.length, itemBuilder: (_, i) => UsuariCard(usuari: usuaris[i]));
```
**Por qué widget propio:** no repites diseño, un solo sitio donde cambiarlo y las pantallas se leen mejor. Dentro del widget usa la **instancia recibida** (`usuari.nom`).

---

## 8. Navegación

### 8.1 `Navigator` (pila de pantallas) `[Apuntes + Imágenes 7-8]`
La última pantalla de la pila es la que ves.

```dart
Navigator.push(context, MaterialPageRoute(builder: (context) => const NomWidget()));           // ir
Navigator.push(context, MaterialPageRoute(builder: (context) => PantallaParametres(nom: 'Joan'))); // ir CON dato
Navigator.pop(context);                                                                         // volver
Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PantallaHome())); // reemplazar
```
Con parámetros, el destino los declara en su constructor:
```dart
class PantallaParametres extends StatelessWidget {
  const PantallaParametres({super.key, required this.nom});
  final String nom;
  ...
}
```

| Función | Efecto en la pila | Cuándo |
|---|---|---|
| `push` | `[A]` → `[A, B]` | Ir a una pantalla a la que se puede **volver**. Lo normal. |
| `pop` | `[A, B]` → `[A]` | Volver. (La flecha del `AppBar` hace lo mismo.) |
| `pushReplacement` | `[A, B]` → `[A, C]` | Cuando **no** quieres volver: loading/login → primera pantalla real. |

### 8.2 Menú lateral `Drawer` `[bloc1 + pt4 · ⚠️ no está en los apuntes]`
`Scaffold(drawer: Drawer(child: ListView(children: [DrawerHeader(...), ListTile(...)])))`.
Dos formas vistas en tus repos:
- **bloc1:** cada opción cierra el drawer y hace `push` a otra pantalla.
- **pt4:** una sola pantalla con `int _index` que cambia el `body` (`_seleccionar` hace `setState` + `Navigator.pop`). **Más simple**, no apilas pantallas.

Detalle: con `drawer`, el `AppBar` muestra la "hamburguesa" **en lugar** de la flecha atrás; por eso bloc1 añade un botón `arrow_back` en `actions`.

### 8.3 Barra inferior `[bloc1 · ⚠️ no está en los apuntes]`
`NavigationBar` (en `bottomNavigationBar`) + `IndexedStack` (en `body`).
- `IndexedStack` **mantiene vivas** todas las pestañas (conservan scroll/estado). Con un `if/switch` se reconstruyen desde cero cada vez.

| | Drawer | Barra inferior |
|---|---|---|
| Para | Muchas secciones o secundarias | 2-5 secciones **siempre visibles** |
| Ocupa pantalla | No (oculto) | Sí (fija abajo) |

---

## 9. Formularios `[Apuntes: Formularis + bloc1 + pt4]`

### 9.1 Piezas
| Pieza | Función |
|---|---|
| `Form(key: _formKey)` | Agrupa los campos y permite validarlos/guardarlos **a la vez**. |
| `GlobalKey<FormState>` | "Mando a distancia" del form (`final _formKey = GlobalKey<FormState>();`). |
| `TextFormField` | Campo de texto para usar dentro de un `Form`. |
| `validator` | `(v) => ...` devuelve `String` con el error, o `null` si es válido. |
| `onSaved` | `(v) => ...` se ejecuta en `form.save()`; guarda el valor en una variable. |
| `textInputAction` | Botón del teclado: `next` (siguiente campo) / `done` (cerrar). |
| `decoration: InputDecoration(...)` | `labelText`, `hintText`, `prefixIcon`, `suffixIcon`, `border: OutlineInputBorder()`. |
| `initialValue` | Valor inicial (solo se lee en el 1er build). |

### 9.2 Flujo de envío
```dart
void _enviar() {
  final form = _formKey.currentState!;
  if (!form.validate()) return;   // 1) lanza todos los validator
  form.save();                    // 2) lanza todos los onSaved -> rellena variables
  setState(() { /* 3) usa los datos y redibuja */ });
}
```

### 9.3 Validadores típicos
```dart
validator: (v) {
  if (v == null || v.trim().isEmpty) return 'Obligatori';
  if (v.trim().length < 2) return 'Massa curt';
  return null;                                           // todo OK
}
RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim())       // email
inputFormatters: [FilteringTextInputFormatter.digitsOnly] // solo números (import 'package:flutter/services.dart')
obscureText: true  +  suffixIcon con un bool _amagar     // contraseña con "ojo"
```

### 9.4 `onSaved` vs `TextEditingController` `[bloc1 vs pt4]`
| | `onSaved` | `TextEditingController` |
|---|---|---|
| Lees el valor | Solo al hacer `form.save()` | **Cuando quieras** (`_ctrl.text`) |
| Puedes escribir en el campo | No (solo `initialValue`) | **Sí** (`_ctrl.text = '...'`, p. ej. con datos cargados) |
| Mantenimiento | Ninguno | Crear uno por campo + `dispose()` |
| Elígelo si… | Solo necesitas los datos al enviar | Rellenas/lees el campo en otros momentos (p. ej. SharedPreferences) |

`autovalidateMode: AutovalidateMode.onUserInteraction` valida mientras se escribe (sin esperar al botón). `[pt4]`

### 9.5 Desplegable
```dart
// A) Manual (apuntes/bloc1): FormField + InputDecorator + DropdownButton
FormField<String>(
  initialValue: null,
  validator: (v) => v == null ? 'Tria una regió.' : null,
  onSaved: (v) => _savedRegio = v ?? '',
  builder: (state) => InputDecorator(
    decoration: InputDecoration(labelText: 'Regió', border: const OutlineInputBorder(), errorText: state.errorText),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        isExpanded: true, hint: const Text('Selecciona'), value: state.value,
        items: [for (final r in _regions) DropdownMenuItem(value: r, child: Text(r))],
        onChanged: state.didChange,
      ),
    ),
  ),
)

// B) Corto (pt4): ya es un campo de Form
DropdownButtonFormField<String>(
  initialValue: _idioma,
  decoration: const InputDecoration(labelText: 'Idioma', border: OutlineInputBorder()),
  items: const [DropdownMenuItem(value: 'ES', child: Text('Espanyol'))],
  onChanged: (v) => setState(() => _idioma = v),
)
```
| | A) `FormField` manual | B) `DropdownButtonFormField` |
|---|---|---|
| Código | Mucho | **Poco** |
| Para qué | Entender cómo funcionan por dentro los campos de formulario | Usarlo en la práctica |

Piezas de A: `InputDecorator` da borde/etiqueta como un `TextFormField` · `DropdownButtonHideUnderline` quita la línea gris · `isExpanded` ocupa todo el ancho · `hint` se ve mientras `value == null` · `state.didChange` actualiza el valor, redibuja y limpia el error.

### 9.6 Checkbox
```dart
// Con validación (obligatorio marcarlo): se envuelve en FormField<bool>
FormField<bool>(
  initialValue: false,
  validator: (v) => v == true ? null : 'Cal confirmar les condicions.',
  builder: (state) => CheckboxListTile(
    title: const Text('Accepto'),
    value: state.value ?? false,                         // no admite null
    onChanged: (b) => state.didChange(b ?? false),       // b es bool? -> convertir
    controlAffinity: ListTileControlAffinity.leading,    // casilla a la izquierda
  ),
)
// Sin validación (pt4): basta una variable bool + setState
CheckboxListTile(value: _info, onChanged: (v) => setState(() => _info = v ?? false), title: const Text('Vull rebre informació'))
```
`leading` = casilla a la izquierda (lo habitual en formularios) · `trailing` = derecha (por defecto).
⚠️ Si usas `FormField<bool>` el error no se pinta solo: hay que mostrarlo con `if (state.hasError) Text(state.errorText!)` (como en bloc1).

---

## 10. SharedPreferences `[Apuntes: Flutter i Dart + bloc1 + pt4 + Imagen 9]`

**Qué es:** almacenamiento clave→valor (String, int, bool…) en disco; sobrevive al cerrar la app. **Para:** ajustes y datos pequeños.

```yaml
# pubspec.yaml
dependencies:
  shared_preferences: ^2.5.5
```
```dart
@override
void initState() {
  super.initState();
  _carregarDades();                 // initState NO puede ser async -> llama a una función async
}

Future<void> _carregarDades() async {
  final nom   = await _prefs.getString('nom');          // await ANTES del setState
  final avis  = await _prefs.getBool('avis') ?? false;  // ?? valor por defecto si no hay nada
  if (!mounted) return;                                 // ¿sigue viva la pantalla?
  setState(() { _nom = nom; _avis = avis; _carregant = false; });
}
```

| Concepto | Explicación |
|---|---|
| `Future<void> ... async` | Función que trabaja "en segundo plano" y no bloquea la UI. `Future<void>` = acabará en el futuro y no devuelve dato. |
| `await` | Pausa esa función hasta tener el dato real (si no, obtienes un `Future`, no el valor). |
| `mounted` | `true` mientras el widget sigue en el árbol. |
| `if (!mounted) return;` | Va **tras cualquier `await`** y antes de `setState` (o de usar `context`). Evita el error `setState() called after dispose()` si el usuario salió mientras se leía. |

### Dos APIs en tus repos
| | `SharedPreferencesAsync` `[Apuntes, bloc1]` | `SharedPreferences.getInstance()` `[pt4]` |
|---|---|---|
| Uso | `final _prefs = SharedPreferencesAsync();` y `await _prefs.getString(k)` | `final prefs = await SharedPreferences.getInstance();` y luego `prefs.getString(k)` sin await |
| Lectura | Siempre `await` | Tras obtener la instancia, `get` es inmediato |
| Escritura | `await _prefs.setX(k, v)` | `await prefs.setX(k, v)` devuelve `bool` (¿se guardó?) → pt4 lo comprueba con `Future.wait` |
| Borrar | `clear(allowList: {...})` solo esas claves | `prefs.remove(k)` por clave |

⚠️ La API `Async` es la más reciente (lee siempre del disco); `getInstance()` es la clásica (guarda caché). Para estudiar, quédate con la de los apuntes (`Async`) y entiende que la otra también existe.

⚠️ **No guardes contraseñas aquí**: SharedPreferences no está cifrado (pt4 guarda `perfil_contrasenya`; vale para practicar, no para una app real).

---

## 11. Capas + Riverpod `[Imagen de carpetas + Apuntes]`

```
presentation (pantalla)  --usa-->  application (caso de uso)  --usa-->  domain (contrato)  <--implementa--  data (real)
```

| Capa | Qué contiene | Ejemplo |
|---|---|---|
| `domain` | Entidades y contratos puros (solo Dart) | `User`, `abstract class AuthRepository` |
| `data` | Implementación real: internet, BBDD… | `AuthRepositoryImpl implements AuthRepository` |
| `application` | Casos de uso: orquestan el flujo | `LoginUseCase` (valida y llama al repositorio) |
| `presentation` | Pantallas y controladores | `LoginScreen`, `AuthController` |

**Por qué separar:** puedes cambiar la fuente de datos (API, BBDD, falsa para tests) sin tocar la pantalla; cada archivo hace una sola cosa; la lógica se prueba sin Flutter.
**Clase abstracta vs implementación:** la abstracta dice *qué* se puede hacer; la `Impl` dice *cómo*.

### Riverpod ⚠️ (los apuntes solo dicen "utilitzarem Riverpod"; el código es mío y básico)
```dart
final authControllerProvider = NotifierProvider<AuthController, AuthState>(AuthController.new);

class AuthController extends Notifier<AuthState> {
  @override AuthState build() => const AuthState();       // estado inicial
  Future<void> login(...) async { state = const AuthState(carregant: true); /* ... */ }
}

// En la pantalla (ConsumerStatefulWidget):
final estat = ref.watch(authControllerProvider);                 // leer y ESCUCHAR (en build)
ref.read(authControllerProvider.notifier).login(email: e, password: p); // ejecutar acción (en botones)
```
| | `setState` | Riverpod |
|---|---|---|
| Estado | Local de UN widget | Compartido entre pantallas, fuera del widget |
| Redibujo | Tú llamas a `setState` | Automático al asignar `state` |
| Úsalo | Contador, switch, formulario simple | Login, datos globales, apps grandes |

`ref.watch` en `build` (redibuja al cambiar) · `ref.read` en acciones (sin escuchar) · `ProviderScope` envuelve la app en `main()`.

---

## 12. Errores y avisos que he detectado

**En los apuntes**
- **Tips:** el ejemplo de widget usa `objecte.atribut` pero el atributo se llama **`objecte1`**; y falta el `;` tras `return ListTile(...)`.
- **"Flutter i Dart"** trata de SharedPreferences (el título no lo dice). El ejemplo `_reloadStateFromPrefs2` (imagen 9) no está en ningún repo.
- **Formularios:** los apuntes usan `_idiomes / _savedIdioma`; el repo usa `_regions / _savedRegio`. Mismo concepto.
- Faltan los "(ADJUNTAR IMAGEN)" de la estructura de carpetas (la tienes en la imagen del árbol) y teoría de Riverpod, Drawer y NavigationBar.

**En `[pt4]` (tu práctica)**
- 🚨 **`pubspec.yaml` NO tiene `shared_preferences`**, pero `menu_lateral_screen.dart` la importa → no compila. Añade `flutter pub add shared_preferences`.
- `usuaris.dart` define la clase `Usuaris` (plural); por convención se nombra en singular (`Usuari`) y el archivo `usuari.dart`.
- Hay mensajes mezclados en español y catalán ("Formato de correo incorrecto").
- `navigatorpop_screen.dart` está en `navigation/` y no en `navigation/presentation/` como el resto.

**En `[bloc1]`**
- Rama `bloc2`: `'NomZZZZ'` (etiqueta de prueba) y `setState` comentado en `_bumpVisits` → el contador no se actualiza. En `main` está correcto.
- `_bumpVisits` y `_setShowTips` hacen `setState` tras un `await` **sin** `if (!mounted) return;` (justo lo que los apuntes dicen que hay que evitar).
- `continguts3.dart` tiene el título "Widgets de llistes" copiado de otra pantalla; `menu_lateral_screen.dart` dice que solo se vuelve con un gesto, pero tiene un botón de atrás.
- `main.dart` usa sintaxis nueva `.fromSeed(...)` y `.center` (abreviatura *dot shorthand*, Dart 3.10+); equivale a `ColorScheme.fromSeed(...)` y `MainAxisAlignment.center`.
