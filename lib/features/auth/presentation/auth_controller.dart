// ============================================================================
// presentation/auth_controller.dart  ->  CONTROLADOR RIVERPOD (PRESENTATION)
// ============================================================================
// [Imagen de carpetas: "presentation/ --> Pantalla i controlador Riverpod"]
//
// ⚠️ IMPORTANTE: tus apuntes SOLO dicen "utilitzarem Riverpod" y tu repo no lo
// usa. El CÓDIGO de Riverpod de este archivo NO sale de tus fuentes (no tengo
// ejemplos tuyos): es una versión básica y estándar. Contrástala con lo que
// os haya explicado el profesor.
//
// IDEA DE RIVERPOD:
//   Provider  -> "estante" global donde vive un objeto o un estado.
//   Notifier  -> clase que GUARDA un estado (state) y tiene métodos para
//                cambiarlo. Cuando 'state' cambia, la pantalla se redibuja SOLA
//                (sin setState).
//   ref.watch -> leer y ESCUCHAR (redibuja al cambiar).  Se usa en build().
//   ref.read  -> leer UNA vez, sin escuchar.             Se usa en botones.
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/login_use_case.dart';
import '../data/auth_repository_impl.dart';
import '../domain/auth_repository.dart';
import '../domain/user.dart';

// 1) ESTADO: foto inmutable de "cómo está el login ahora mismo".
class AuthState {
  const AuthState({this.carregant = false, this.usuari, this.error});

  final bool carregant; // ¿esperando respuesta?
  final User? usuari; // null = nadie ha iniciado sesión
  final String? error; // null = sin error
}

// 2) PROVIDERS de dependencias: aquí se "enchufan" las capas entre sí.
//    Para cambiar a otra implementación solo tocas ESTA línea.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(),
);

final loginUseCaseProvider = Provider<LoginUseCase>(
  (ref) => LoginUseCase(ref.watch(authRepositoryProvider)),
);

// 3) CONTROLADOR: guarda el AuthState y expone las acciones.
class AuthController extends Notifier<AuthState> {
  // build() devuelve el estado INICIAL.
  @override
  AuthState build() => const AuthState();

  Future<void> login({required String email, required String password}) async {
    state = const AuthState(carregant: true); // asignar state = redibujar
    try {
      final usuari = await ref.read(loginUseCaseProvider)(
        email: email,
        password: password,
      );
      state = AuthState(usuari: usuari);
    } catch (e) {
      state = AuthState(error: e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void logout() => state = const AuthState();
}

// 4) PROVIDER del controlador: lo que usará la pantalla.
final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
