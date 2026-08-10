// lib/core/models.dart

class Bombero {
  final int idBombero;
  final String nombre;
  final String usuarioLogin;
  final String? estacion;
  final String? telefono;

  Bombero({
    required this.idBombero,
    required this.nombre,
    required this.usuarioLogin,
    this.estacion,
    this.telefono,
  });

  factory Bombero.fromJson(Map<String, dynamic> j) => Bombero(
    idBombero: j['id_bombero'] as int,
    nombre: j['nombre'] as String,
    usuarioLogin: j['usuario_login'] as String,
    estacion: j['estacion'] as String?,
    telefono: j['telefono'] as String?,
  );
}

class TipoEmergencia {
  final int idTipo;
  final String nombreTipo;
  final String? descripcion; // usado en admin_tipos.dart

  TipoEmergencia({
    required this.idTipo,
    required this.nombreTipo,
    this.descripcion,
  });

  factory TipoEmergencia.fromJson(Map<String, dynamic> j) => TipoEmergencia(
    idTipo: j['id_tipo'] as int,
    nombreTipo: j['nombre_tipo'] as String,
    descripcion: j['descripcion'] as String?,
  );
}

class Emergencia {
  final int idEmergencia;
  final String nombreTipo;
  final String direccion;
  final String estado;
  final String fechaHora;

  /// 🔹 NUEVO: coordenadas para el mapa (opcionales)
  final double? latitud;
  final double? longitud;

  Emergencia({
    required this.idEmergencia,
    required this.nombreTipo,
    required this.direccion,
    required this.estado,
    required this.fechaHora,
    this.latitud,
    this.longitud,
  });

  factory Emergencia.fromJson(Map<String, dynamic> j) => Emergencia(
    idEmergencia: j['id_emergencia'] as int,
    nombreTipo: j['nombre_tipo'] as String,
    direccion: j['direccion'] as String,
    estado: j['estado'] as String,
    fechaHora: j['fecha_hora'] as String,
    // lee lat/lon si vienen; si no, quedan en null
    latitud: _toDoubleOrNull(j['latitud']),
    longitud: _toDoubleOrNull(j['longitud']),
  );

  /// Para actualizar parcialmente sin romper inmutabilidad.
  Emergencia copyWith({
    int? idEmergencia,
    String? nombreTipo,
    String? direccion,
    String? estado,
    String? fechaHora,
    double? latitud,
    double? longitud,
  }) {
    return Emergencia(
      idEmergencia: idEmergencia ?? this.idEmergencia,
      nombreTipo: nombreTipo ?? this.nombreTipo,
      direccion: direccion ?? this.direccion,
      estado: estado ?? this.estado,
      fechaHora: fechaHora ?? this.fechaHora,
      latitud: latitud ?? this.latitud,
      longitud: longitud ?? this.longitud,
    );
  }

  static double? _toDoubleOrNull(dynamic v) {
    if (v == null) return null;
    if (v is num) return v.toDouble();
    if (v is String) return double.tryParse(v);
    return null;
  }
}

class Evidencia {
  final int idEvidencia;
  final int idEmergencia;
  final String? archivo;
  final String? observaciones;

  /// Algunas APIs devuelven `fecha` y otras `fecha_subida`.
  final String fecha;

  /// Si el backend ya arma una URL accesible.
  final String? url;

  Evidencia({
    required this.idEvidencia,
    required this.idEmergencia,
    this.archivo,
    this.observaciones,
    required this.fecha,
    this.url,
  });

  factory Evidencia.fromJson(Map<String, dynamic> j) => Evidencia(
    idEvidencia: j['id_evidencia'] as int,
    idEmergencia: j['id_emergencia'] as int,
    archivo: j['archivo'] as String?,
    observaciones: j['observaciones'] as String?,
    // soporta 'fecha' o 'fecha_subida'
    fecha: (j['fecha'] ?? j['fecha_subida'] ?? '') as String,
    url: j['url'] as String?,
  );

  /// Compatibilidad con código que usa `ev.fechaSubida`
  String get fechaSubida => fecha;
}


