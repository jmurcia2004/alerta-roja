// lib/services/ciudadano_service.dart
import 'dart:io';

import '../core/api_client.dart';   // desde /services a /core
import '../core/models.dart';

class CiudadanoService {
  /// GET /api/tipos
  Future<List<TipoEmergencia>> listarTipos() async {
    final data = await api.getJson('/api/tipos');
    return (data as List).map((e) => TipoEmergencia.fromJson(e)).toList();
  }

  Future<int> crearEmergencia({
    required int idTipo,
    required String direccion,
    required double lat,
    required double lon,
    File? foto,
  }) async {
    if (foto != null) {
      // multipart/form-data con archivo
      final resp = await api.postMultipart(
        '/api/emergencias',
        fields: {
          'id_tipo': '$idTipo',
          'direccion': direccion,
          'latitud': '$lat',      // <-- IMPORTANTE
          'longitud': '$lon',     // <-- IMPORTANTE
        },
        fileField: 'archivo',     // el backend lo recoge con multer.any()
        filePath: foto.path,
      );
      return resp['id_emergencia'] as int;
    } else {
      // JSON puro sin archivo
      final resp = await api.postJson('/api/emergencias', {
        'id_tipo': idTipo,
        'direccion': direccion,
        'latitud': lat,           // <-- IMPORTANTE
        'longitud': lon,          // <-- IMPORTANTE
      });
      return resp['id_emergencia'] as int;
    }
  }
}

// === Instancia ÚNICA para usar en las pantallas ===
final ciudadanoService = CiudadanoService();
