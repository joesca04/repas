// ============================================================================
// application/login_use_case.dart  ->  CASO DE USO (capa APPLICATION)
// ============================================================================
// [Imagen de carpetas: "application/ --> Orquestració del flux (Cas d'ús)"]
// Un caso de uso = UNA acción que el usuario quiere hacer ("iniciar sesión").
// Orquesta el flujo: 1) validar datos  2) pedir al repositorio  3) devolver.
// Depende del CONTRATO (AuthRepository), no de la implementación real.
import '../domain/auth_repository.dart';
import '../domain/user.dart';

class LoginUseCase {
  // El repositorio llega por constructor ("inyección de dependencias").
  LoginUseCase(this._repository);
  final AuthRepository _repository;

  // Método especial 'call': permite usar el objeto como una función:
  //   loginUseCase(email: ..., password: ...)
  Future<User> call({required String email, required String password}) {
    if (!email.contains('@')) {
      throw Exception('Email no vàlid');
    }
    if (password.length < 6) {
      throw Exception('La contrasenya ha de tenir 6 caràcters o més');
    }
    return _repository.login(email: email, password: password);
  }
}
