// ============================================================================
// domain/auth_repository.dart  ->  CONTRATO (capa DOMAIN)
// ============================================================================
// [Imagen de carpetas: "domain/ --> Entitats i contractes purs"]
// Una clase ABSTRACTA dice QUÉ se puede hacer, sin decir CÓMO.
// ¿Para qué? Las capas de arriba (application) dependen de este contrato, no de
// la implementación real. Mañana puedes cambiar una API por otra, o usar una
// falsa en pruebas, SIN tocar el resto del código.
import 'user.dart';

abstract class AuthRepository {
  // Devuelve el usuario si las credenciales son válidas; si no, lanza error.
  Future<User> login({required String email, required String password});
}
