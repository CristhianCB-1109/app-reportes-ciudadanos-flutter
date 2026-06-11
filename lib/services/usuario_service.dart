class UsuarioService {

  Future<bool> registrarUsuario({
    required String nombre,
    required String dni,
    required String celular,
  }) async {

    await Future.delayed(
      const Duration(seconds: 1),
    );

    return true;
  }
}