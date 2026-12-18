# Chuleta Flutter: qué herramienta uso y dónde

Solo herramientas de la teoría. Cada una: **para qué** y **dónde va**.
Entre paréntesis, el archivo del proyecto donde está el ejemplo.
`⚠️` = no está en tus apuntes (sale de los repos o es mío).

---

## 1. Esqueleto de la app (dónde va cada widget)

```
MaterialApp                  ← 1 sola vez, en main.dart
└── Scaffold                 ← 1 por pantalla
    ├── appBar:  AppBar
    ├── body:    SafeArea → (contenido)
    ├── drawer:  Drawer                       ⚠️
    ├── bottomNavigationBar: NavigationBar    ⚠️
    └── floatingActionButton
```

| Herramienta | Para qué | Dónde |
|---|---|---|
| `MaterialApp` | Tema, colores y navegación de toda la app | `runApp(...)` en `main.dart` (`main.dart`) |
| `Scaffold` | Estructura de una pantalla | Raíz del `build` de cada pantalla |
| `AppBar` | Barra superior con título y flecha atrás automática | `Scaffold(appBar: ...)` |
| `SafeArea` | Que el notch/cámara no tape el contenido | Envolviendo el `body` (`layouts_screen.dart`) |

---

## 2. ¿Stateless o Stateful? (`stateful_stateless_screen.dart`)

| Uso | Si la pantalla... |
|---|---|
| `StatelessWidget` | No cambia (textos, iconos, tarjetas, botones que solo llaman a `onPressed`) |
| `StatefulWidget` | Cambia por el usuario o el tiempo (formularios, switch, checkbox, spinner de carga) |

| Herramienta | Para qué | Dónde |
|---|---|---|
| `setState(() {...})` | Avisar "he cambiado algo, redibuja" | Dentro de `onPressed/onChanged` y tras un `await` |
| `initState()` | Código que se ejecuta **1 vez al abrir** la pantalla (p. ej. cargar datos) | Clase `State`, con `super.initState()` primero |
| `dispose()` | Liberar `TextEditingController` al cerrar | Clase `State`, con `super.dispose()` último |

---

## 3. Layouts (`layouts_screen.dart`)

| Herramienta | Para qué | Dónde |
|---|---|---|
| `Column` / `Row` | Hijos en vertical / horizontal | Dentro de `body`, `Card`, `Padding`... |
| `Padding` | Margen interior | Envolviendo un widget |
| `Card` | Tarjeta con fondo, esquinas y sombra | Cada elemento de una lista |
| `Text` | Texto con estilo | Donde haga falta |
| `InkWell` | Hacer **clicable** una `Card` con varios widgets dentro (`onTap`) | `Card(child: InkWell(...))` |
| `ListTile` | Fila lista para usar (título, subtítulo, icono) y ya trae `onTap` | `Card(child: ListTile(...))`, o dentro de `ListView` |

**`InkWell` o `ListTile`:** si la tarjeta es un solo texto → `ListTile`. Si tiene varias cosas → `InkWell`.
Añade `clipBehavior: Clip.antiAlias` a la `Card` para que el efecto al tocar respete las esquinas.

---

## 4. Listas (`llistats/`)

| Herramienta | Para qué | Cuándo |
|---|---|---|
| `ListView(children: [...])` | Lista escrita a mano | **Pocos** elementos (crea todos de golpe) |
| `ListView.builder(itemCount, itemBuilder)` | Lista generada | **Muchos** elementos (crea solo los visibles, ahorra memoria) |
| `Divider()` | Línea separadora | Entre elementos de un `ListView` |

```dart
ListView.builder(
  itemCount: usuaris.length,
  itemBuilder: (context, index) => UsuariCard(usuari: usuaris[index]),
)
```

**Widget propio** (`usuari_card.dart`): un `StatelessWidget` que recibe un objeto por constructor y lo pinta. Úsalo para no repetir el diseño de cada elemento de la lista. Dentro, usa la instancia recibida (`usuari.nom`).

---

## 5. Navegación

### Navigator (`navigator_screen.dart`)
Pila de pantallas: la de arriba es la que ves.

| Función | Para qué | Cuándo |
|---|---|---|
| `Navigator.push` | Ir a otra pantalla (se puede volver) | Lo normal: tocar un elemento, abrir detalle |
| `Navigator.pop` | Volver (igual que la flecha del `AppBar`) | Botón "Tornar" |
| `Navigator.pushReplacement` | Ir y **sacar** la actual de la pila | Loading/login → pantalla principal (no se vuelve) |

```dart
Navigator.push(context, MaterialPageRoute(builder: (context) => const MiPantalla()));
Navigator.push(context, MaterialPageRoute(builder: (context) => PantallaParametres(nom: 'Joan'))); // con dato
```
El dato se recibe en el **constructor** de la pantalla destino: `const PantallaParametres({super.key, required this.nom});` (`pantalla_parametres.dart`)

### Menús ⚠️ (no están en los apuntes, salen de los repos)
| Herramienta | Para qué | Dónde |
|---|---|---|
| `Drawer` | Menú lateral | `Scaffold(drawer: ...)` (`menu_lateral_screen.dart`) |
| `NavigationBar` + `IndexedStack` | Pestañas inferiores; `IndexedStack` mantiene el estado de cada pestaña | `bottomNavigationBar` + `body` (`barra_inferior_screen.dart`) |

**Drawer o barra inferior:** pocas secciones siempre visibles → barra inferior. Muchas o secundarias → Drawer.
Truco: para mostrar una lista dentro de otro `Scaffold` usa `LlistatLlargScreen(mostrarAppBar: false)`.

---

## 6. Formularios (`formulari_onsaved_screen.dart`)

| Herramienta | Para qué | Dónde |
|---|---|---|
| `Form` + `GlobalKey<FormState>` | Agrupar campos y validarlos/guardarlos a la vez (la key es el "mando a distancia") | `Form(key: _formKey, child: ...)` |
| `TextFormField` | Campo de texto | Dentro del `Form` |
| `decoration: InputDecoration(...)` | Etiqueta, icono, borde (`labelText`, `prefixIcon`, `border`) | En el campo |
| `textInputAction` | Botón del teclado: `next` (siguiente) / `done` (cerrar) | En el campo |
| `initialValue` | Valor inicial (solo se lee al crear) | En el campo |
| `validator` | Devuelve el **error** como `String`, o `null` si es válido | En el campo |
| `onSaved` | Guarda el valor en una variable al hacer `save()` | En el campo |

**Al pulsar "Enviar":**
```dart
if (!_formKey.currentState!.validate()) return;  // 1. ¿hay errores? -> parar
_formKey.currentState!.save();                   // 2. ejecuta los onSaved
setState(() { /* 3. usar los datos y redibujar */ });
```

### Campos que NO son de texto
| Herramienta | Para qué | Dónde |
|---|---|---|
| `FormField<String>` + `InputDecorator` + `DropdownButton` | Desplegable dentro de un `Form` | Dentro del `Form` |
| `FormField<bool>` + `CheckboxListTile` | Checkbox validable | Dentro del `Form` |

El `FormField` conecta el widget con `validate()`/`save()`. Dentro del `builder` usas `state.value`, `state.errorText` y `state.didChange(nuevoValor)` (es lo que actualiza el valor y limpia el error).
Piezas del desplegable: `InputDecorator` (borde y etiqueta como un campo de texto), `DropdownButtonHideUnderline` (quita la línea gris), `isExpanded: true` (ancho completo), `hint` (texto mientras no hay valor).
Checkbox: `value: state.value ?? false`, `onChanged: (b) => state.didChange(b ?? false)`, `controlAffinity: leading` (casilla a la izquierda).

### `onSaved` o `TextEditingController` ⚠️ (`formulari_controllers_screen.dart`)
| | Cuándo |
|---|---|
| `onSaved` | Solo necesitas los datos **al enviar** |
| `TextEditingController` | Necesitas leer o **escribir** el campo en cualquier momento (p. ej. rellenarlo con datos guardados). Hay que hacer `dispose()` |

Con controllers, `DropdownButtonFormField` es el desplegable ya listo (mucho menos código que el `FormField` manual).

---

## 7. SharedPreferences (`shared_preferences_screen.dart`)

**Para qué:** guardar datos pequeños en el dispositivo (sobreviven al cerrar la app).
**Primero:** `shared_preferences` en `pubspec.yaml`.

| Herramienta | Para qué | Dónde |
|---|---|---|
| `initState()` → `_cargarDatos()` | Leer lo guardado al abrir la pantalla. `initState` no puede ser `async`, por eso se llama a una función aparte | `State` |
| `Future<void> ... async` | Función que no bloquea la pantalla | La función de leer/guardar |
| `await` | Esperar al dato real | Delante de cada `get`/`set` |
| `if (!mounted) return;` | Si el usuario ya salió de la pantalla, parar | **Después de un `await` y antes de `setState`** (o de usar `context`) |

```dart
Future<void> _carregarDades() async {
  final nom = await _prefs.getString('prefs_nom');
  if (!mounted) return;
  setState(() { _nom = nom; });
}
```

---

## 8. Capas y Riverpod (`features/auth/`)

| Capa | Qué contiene | Ejemplo |
|---|---|---|
| `domain` | Entidades y contratos (clase abstracta) | `User`, `AuthRepository` |
| `data` | Implementación real (internet, BBDD) | `AuthRepositoryImpl` |
| `application` | Casos de uso: el flujo de una acción | `LoginUseCase` |
| `presentation` | Pantallas y controlador | `LoginScreen`, `AuthController` |

Flujo: `presentation → application → domain ← data`.
**Para qué separar:** cambiar de dónde vienen los datos sin tocar la pantalla.

**Riverpod ⚠️** (tus apuntes solo dicen que lo usaréis; este código es mío, contrástalo con el profesor): gestor de estado para datos **compartidos** o apps grandes. Con `setState` el estado es de una sola pantalla.
- `ref.watch(provider)` → leer y redibujar al cambiar (en `build`)
- `ref.read(provider.notifier).accion()` → ejecutar algo (en botones)
- `ProviderScope` envuelve la app en `main()`

---

## Fallos a vigilar
- **Tu práctica pt4:** el `pubspec.yaml` no tiene `shared_preferences` y el código la importa → no compila. Añade `flutter pub add shared_preferences`.
- **Apuntes, Tips:** el ejemplo usa `objecte.atribut`, debe ser `objecte1.atribut`.