// ============================================================================
// domain/user.dart  ->  ENTIDAD (capa DOMAIN)
// ============================================================================
// [Imagen de carpetas: "domain/ --> Entitats i contractes purs"]
// "Pura" = NO importa Flutter, ni internet, ni Riverpod. Solo Dart.
// Así la lógica de negocio se entiende y se prueba sin depender de nada.
class User {
  final String nom;
  final String email;

  const User({required this.nom, required this.email});
}
