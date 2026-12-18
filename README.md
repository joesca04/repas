# chuleta_flutter

Proyecto-chuleta: **un ejemplo por cada concepto** del tema, con comentarios en cada archivo.
No es una app con sentido, es para consultar. Cada archivo empieza con una cabecera que dice
de dónde sale (apuntes / repo bloc1 / tu práctica pt4 / imagen de carpetas).

## Cómo ejecutarlo
```bash
cd chuleta_flutter
flutter create .      # genera android/ ios/ web/... (no pisa lib/ ni pubspec.yaml)
flutter pub get
flutter run
```

## Mapa (home -> archivo)
| Entrada del menú | Archivo |
|---|---|
| 1. Variables y null safety | `features/conceptes/presentation/variables_screen.dart` |
| 2. Stateless vs Stateful | `features/conceptes/presentation/stateful_stateless_screen.dart` |
| 3. Layouts | `features/layouts/presentation/layouts_screen.dart` |
| 4a/4b. Listas | `features/llistats/presentation/` (+ `domain/usuari.dart`) |
| 5. Navigator | `features/navegacio/presentation/navigator_screen.dart` |
| 6. Drawer | `features/navegacio/presentation/menu_lateral_screen.dart` |
| 7. Barra inferior | `features/navegacio/presentation/barra_inferior_screen.dart` |
| 8. Form con onSaved | `features/formularis/presentation/formulari_onsaved_screen.dart` |
| 9. Form con controllers | `features/formularis/presentation/formulari_controllers_screen.dart` |
| 10. SharedPreferences | `features/formularis/presentation/shared_preferences_screen.dart` |
| 11. Capas + Riverpod | `features/auth/` (domain / data / application / presentation) |

Mira también `GUIA_CHULETA.md`: explica cada concepto y cuándo usar uno u otro.

> ⚠️ No he podido compilarlo (no hay Flutter en mi entorno). Si `flutter analyze` da algún aviso, es probable que sea de versiones.
# repas
