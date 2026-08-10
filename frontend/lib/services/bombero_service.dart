// lib/services/bombero_service.dart
import '../core/api_client.dart';
import '../core/models.dart';

class BomberoService {
  Future<List<Emergencia>> misEmergencias() async {
    final data = await api.getJson('/api/bombero/mis-emergencias');
    return (data as List).map((e) => Emergencia.fromJson(e)).toList();
  }

  Future<void> cambiarEstado(int idEmergencia, String estado) async {
    await api.putJson('/api/bombero/emergencias/$idEmergencia/estado', {
      'estado': estado,
    });
  }

  /// 👇 Unificamos este nombre: usa SIEMPRE `misEvidencias`
  Future<List<Evidencia>> misEvidencias({int? idEmergencia}) async {
    final data = await api.getJson(
      '/api/bombero/evidencias',
      query: idEmergencia != null ? {'id_emergencia': '$idEmergencia'} : null,
    );
    return (data as List).map((e) => Evidencia.fromJson(e)).toList();
  }

  /// (Opcional) subir evidencia
  Future<void> subirEvidencia({
    required int idEmergencia,
    required String filePath,
    String fileField = 'archivo',
  }) async {
    await api.postMultipart(
      '/api/bombero/evidencias',
      fields: {'id_emergencia': '$idEmergencia'},
      fileField: fileField,
      filePath: filePath,
    );
  }
}

/// Instancia única para todo el app
final bomberoService = BomberoService();







