// lib/services/auth_service.dart
import '../core/api_client.dart'; // aquí vive `final api = ApiClient();` (global)

class AuthService {
  Future<bool> adminLogin({
    required String username,
    required String password,
  }) async {
    final data = await api.postJson('/auth/admin-login', {
      'username': username,
      'password': password,
    });
    final token = data['token'] as String?;
    if (token == null) return false;
    api.setToken(token); // guarda token en la instancia global
    return true;
  }

  Future<bool> bomberoLogin({
    required String usuarioLogin,
    required String contrasena,
  }) async {
    final data = await api.postJson('/auth/bombero-login', {
      'usuario_login': usuarioLogin,
      'contrasena': contrasena,
    });
    final token = data['token'] as String?;
    if (token == null) return false;
    api.setToken(token); // idem
    return true;
  }

  void logout() {
    api.clearToken();
  }
}
