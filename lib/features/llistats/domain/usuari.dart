// ============================================================================
// usuari.dart  ->  CLASE MODELO (la "entidad" de la capa domain)
// ============================================================================
// [Apuntes: "Tips" -> "Declaració classe"] + [Tu práctica pt4: usuaris.dart]
// Una clase modelo agrupa los datos de "una cosa" (aquí, un usuario).
class Usuari {
  // Atributos. Los hago 'final' porque no se modifican después de crearlos.
  final String nom;
  final String email;

  // Constructor con parámetros NOMBRADOS y OBLIGATORIOS:
  //   Usuari(nom: 'Joan', email: 'joan@gmail.com')
  const Usuari({required this.nom, required this.email});
}
