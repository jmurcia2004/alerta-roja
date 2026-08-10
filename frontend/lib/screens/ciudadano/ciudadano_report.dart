// lib/screens/ciudadano/ciudadano_report.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart'; // para abrir Google Maps

import '../../core/models.dart';
import '../../services/ciudadano_service.dart'; // trae ciudadanoService

class CiudadanoReportScreen extends StatefulWidget {
  const CiudadanoReportScreen({super.key});

  @override
  State<CiudadanoReportScreen> createState() => _CiudadanoReportScreenState();
}

class _CiudadanoReportScreenState extends State<CiudadanoReportScreen> {
  final _form = GlobalKey<FormState>();

  bool _loadingTipos = true;
  bool _enviando = false;

  List<TipoEmergencia> _tipos = [];
  TipoEmergencia? _selTipo;

  final _direccion = TextEditingController();
  final _lat = TextEditingController();
  final _lon = TextEditingController();

  File? _foto;

  @override
  void initState() {
    super.initState();
    _cargarTipos();
  }

  Future<void> _cargarTipos() async {
    try {
      final lista = await ciudadanoService.listarTipos();
      if (!mounted) return;
      setState(() {
        _tipos = lista;
        if (_tipos.isNotEmpty) _selTipo = _tipos.first;
        _loadingTipos = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loadingTipos = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error cargando tipos: $e')));
    }
  }

  Future<void> _usarUbicacion() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Activa el GPS para obtener ubicación')),
        );
        return;
      }

      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.deniedForever ||
          perm == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Permiso de ubicación denegado')),
        );
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      _lat.text = pos.latitude.toStringAsFixed(6);
      _lon.text = pos.longitude.toStringAsFixed(6);
      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Ubicación: $e')));
    }
  }

  Future<void> _adjuntarFoto() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.camera);
      if (picked == null) return;
      setState(() => _foto = File(picked.path));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Foto: $e')));
    }
  }

  // abrir Google Maps con las coordenadas
  Future<void> _abrirMapa() async {
    final lat = _lat.text.trim();
    final lon = _lon.text.trim();

    if (lat.isEmpty || lon.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa o captura latitud y longitud')),
      );
      return;
    }

    final geoUri = Uri.parse(
      'geo:$lat,$lon?q=$lat,$lon(${Uri.encodeComponent(_direccion.text.trim())})',
    );
    final webUri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lon',
    );

    if (await canLaunchUrl(geoUri)) {
      await launchUrl(geoUri);
      return;
    }
    if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se pudo abrir Google Maps')),
    );
  }

  Future<void> _enviar() async {
    if (_selTipo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona el tipo de emergencia')),
      );
      return;
    }
    if (!_form.currentState!.validate()) return;

    final lat = double.tryParse(_lat.text.trim());
    final lon = double.tryParse(_lon.text.trim());

    if (lat == null || lon == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Latitud/Longitud inválidas')),
      );
      return;
    }

    setState(() => _enviando = true);
    try {
      final id = await ciudadanoService.crearEmergencia(
        idTipo: _selTipo!.idTipo,
        direccion: _direccion.text.trim(),
        lat: lat,
        lon: lon,
        foto: _foto,
      );
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Emergencia creada (ID $id)')),
      );
      _limpiar();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  void _limpiar() {
    _direccion.clear();
    _lat.clear();
    _lon.clear();
    _foto = null;
    if (_tipos.isNotEmpty) _selTipo = _tipos.first;
    setState(() {});
  }

  @override
  void dispose() {
    _direccion.dispose();
    _lat.dispose();
    _lon.dispose();
    super.dispose();
  }

  // ---------- UI (solo visual, sin tocar lógica) ----------
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final th = theme.textTheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF151515), Color(0xFF0E0E0E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: _loadingTipos
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
            child: Card(
              elevation: 10,
              color: theme.colorScheme.surface.withOpacity(0.95),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
                child: Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withOpacity(.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: Icon(Icons.report, color: theme.colorScheme.primary),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Reportar emergencia',
                            style: th.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Diligencia la información y si puedes añade una foto.',
                        style: th.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(.7),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Tipo de emergencia
                      Text('Tipo de emergencia', style: th.titleMedium),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<TipoEmergencia>(
                        value: _selTipo,
                        items: _tipos
                            .map((t) => DropdownMenuItem(
                          value: t,
                          child: Text(t.nombreTipo),
                        ))
                            .toList(),
                        onChanged: (v) => setState(() => _selTipo = v),
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Descripción (usa _direccion para no cambiar lógica)
                      Text('Descripcion (opcional)', style: th.titleMedium),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _direccion,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          hintText: 'Coloca una descripcion',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                      ),
                      const SizedBox(height: 18),

                      // Ubicación
                      Text('Ubicación', style: th.titleMedium),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _lat,
                              keyboardType: const TextInputType.numberWithOptions(
                                  decimal: true, signed: true),
                              decoration: const InputDecoration(
                                labelText: 'Latitud',
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) =>
                              (v == null || v.trim().isEmpty)
                                  ? 'Requerida'
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _lon,
                              keyboardType: const TextInputType.numberWithOptions(
                                  decimal: true, signed: true),
                              decoration: const InputDecoration(
                                labelText: 'Longitud',
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) =>
                              (v == null || v.trim().isEmpty)
                                  ? 'Requerida'
                                  : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          OutlinedButton.icon(
                            onPressed: _usarUbicacion,
                            icon: const Icon(Icons.my_location),
                            label: const Text('Usar ubicación actual'),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: _abrirMapa,
                            icon: const Icon(Icons.map),
                            label: const Text('Ver en mapa'),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Foto
                      Text('Foto', style: th.titleMedium),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: _adjuntarFoto,
                            icon: const Icon(Icons.photo_camera),
                            label: const Text('Adjuntar'),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (_foto != null)
                            Expanded(
                              child: Text(
                                _foto!.path.split(Platform.pathSeparator).last,
                                overflow: TextOverflow.ellipsis,
                                style: th.bodyMedium,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // Enviar
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _enviando ? null : _enviar,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: _enviando
                              ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 3),
                          )
                              : const Text('ENVIAR'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
