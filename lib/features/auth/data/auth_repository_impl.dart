// ============================================================================
// data/auth_repository_impl.dart  ->  REPOSITORIO REAL (capa DATA)
// ============================================================================
// [Imagen de carpetas: "data/ --> Peticions externes i repositori real"]
// Aquí va lo "sucio": llamadas a internet, bases de datos, SharedPreferences...
// "implements" = me comprometo a cumplir TODO el contrato AuthRepository.
import '../domain/auth_repository.dart';
import '../domain/user.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<User> login({required String email, required String password}) async {
    // Simulamos la espera de una petición a un servidor.
    await Future.delayed(const Duration(seconds: 1));

    // "Servidor" de mentira: solo acepta la contraseña 123456.
    if (password != '123456') {
      throw Exception('Credencials incorrectes');
    }
    return User(nom: 'Joan Pera', email: email);
  }
}
