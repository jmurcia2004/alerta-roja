// lib/services/admin_service.dart
import '../core/api_client.dart';
import '../core/models.dart';

final adminService = AdminService();

class AdminService {
  Future<List<Emergencia>> listarEmergencias({String? estado}) async {
    final data = await api.getJson(
      '/api/admin/emergencias',
      query: estado != null ? {'estado': estado} : null,
    );
    return (data as List).map((e) => Emergencia.fromJson(e)).toList();
  }

  Future<List<Bombero>> listarBomberos() async {
    final data = await api.getJson('/api/admin/bomberos');
    return (data as List).map((e) => Bombero.fromJson(e)).toList();
  }

  // ✅ FALTABA: listar tipos
  Future<List<TipoEmergencia>> listarTipos() async {
    final data = await api.getJson('/api/admin/tipos');
    return (data as List).map((e) => TipoEmergencia.fromJson(e)).toList();
  }

  Future<void> crearTipo(String nombre, {String? descripcion}) async {
    await api.postJson('/api/admin/tipos', {
      'nombre_tipo': nombre,
      'descripcion': descripcion,
    });
  }

  Future<void> asignarEmergencia(int idEmergencia, int idBombero) async {
    await api.postJson('/api/admin/emergencias/$idEmergencia/asignar', {
      'id_bombero': idBombero,
    });
  }

  Future<void> actualizarEstado(int idEmergencia, String estado) async {
    await api.putJson('/api/admin/emergencias/$idEmergencia/estado', {
      'estado': estado,
    });
  }

  Future<void> crearBombero({
    required String nombre,
    required String usuario,
    required String contrasena,
    String? estacion,
    String? telefono,
  }) async {
    await api.postJson('/api/admin/bomberos', {
      'nombre': nombre,
      'usuario_login': usuario,
      'contrasena': contrasena,
      'estacion': estacion,
      'telefono': telefono,
    });
  }

  // Opcional, si tu backend lo tiene (de lo contrario, puedes comentar este método)
  Future<void> resetPasswordBombero(int idBombero, String nueva) async {
    await api.putJson('/api/admin/bomberos/$idBombero/password', {
      'password': nueva,
    });
  }

  // ✅ NUEVO: evidencias de una emergencia para Admin (muestra las fotos)
  Future<List<Evidencia>> evidenciasPorEmergencia(int idEmergencia) async {
    final data = await api.getJson('/api/admin/emergencias/$idEmergencia/evidencias');
    return (data as List).map((e) => Evidencia.fromJson(e)).toList();
  }
}
