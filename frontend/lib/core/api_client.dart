// lib/core/api_client.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'config.dart'; // debe exponer: const String baseUrl;

class ApiClient {
  final http.Client _http = http.Client();
  String? _token;

  // Persistencia simple del token
  static const _kTokenKey = 'auth_token';

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_kTokenKey);
  }

  Future<void> _saveToken(String? token) async {
    final prefs = await SharedPreferences.getInstance();
    if (token == null) {
      await prefs.remove(_kTokenKey);
    } else {
      await prefs.setString(_kTokenKey, token);
    }
  }

  // === Token Management ===
  void setToken(String? token) {
    _token = token;
    _saveToken(token);
  }

  void clearToken() {
    _token = null;
    _saveToken(null);
  }

  bool get hasToken => _token != null;

  // === Headers ===
  Map<String, String> _headersJson() => {
    'Content-Type': 'application/json',
    if (_token != null) 'Authorization': 'Bearer $_token',
  };

  Map<String, String> _headersAuthOnly() =>
      {if (_token != null) 'Authorization': 'Bearer $_token'};

  // === POST JSON ===
  Future<Map<String, dynamic>> postJson(
      String path, Map<String, dynamic> body) async {
    final uri = Uri.parse('$baseUrl$path');
    final res =
    await _http.post(uri, headers: _headersJson(), body: jsonEncode(body));

    if (res.statusCode == 401) throw Exception('Token requerido o inválido');
    if (res.statusCode >= 400) {
      throw Exception('HTTP ${res.statusCode}: ${res.body}');
    }
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  // === GET JSON (con query params opcionales) ===
  Future<dynamic> getJson(String path, {Map<String, String>? query}) async {
    Uri uri = Uri.parse('$baseUrl$path');
    if (query != null && query.isNotEmpty) {
      uri = uri.replace(queryParameters: {...uri.queryParameters, ...query});
    }
    final res = await _http.get(uri, headers: _headersJson());

    if (res.statusCode == 401) throw Exception('Token requerido o inválido');
    if (res.statusCode >= 400) {
      throw Exception('HTTP ${res.statusCode}: ${res.body}');
    }
    return jsonDecode(res.body);
  }

  // === PUT JSON ===
  Future<void> putJson(String path, Map<String, dynamic> body) async {
    final uri = Uri.parse('$baseUrl$path');
    final res =
    await _http.put(uri, headers: _headersJson(), body: jsonEncode(body));

    if (res.statusCode == 401) throw Exception('Token requerido o inválido');
    if (res.statusCode >= 400) {
      throw Exception('HTTP ${res.statusCode}: ${res.body}');
    }
  }

  // === POST MULTIPART (para subir archivos) ===
  Future<Map<String, dynamic>> postMultipart(
      String path, {
        Map<String, String>? fields,
        String? fileField,
        String? filePath,
      }) async {
    final uri = Uri.parse('$baseUrl$path');
    final req = http.MultipartRequest('POST', uri);

    // NUNCA pongas Content-Type aquí: MultipartRequest lo gestiona solo
    final authHeaders = _headersAuthOnly();
    if (authHeaders.isNotEmpty) req.headers.addAll(authHeaders);

    if (fields != null) req.fields.addAll(fields);
    if (fileField != null && filePath != null) {
      req.files.add(await http.MultipartFile.fromPath(fileField, filePath));
    }

    final streamed = await req.send();
    final res = await http.Response.fromStream(streamed);

    if (res.statusCode == 401) throw Exception('Token requerido o inválido');
    if (res.statusCode >= 400) {
      throw Exception('HTTP ${res.statusCode}: ${res.body}');
    }
    return jsonDecode(res.body) as Map<String, dynamic>;
  }
}

// === Instancia global ÚNICA ===
final api = ApiClient();
