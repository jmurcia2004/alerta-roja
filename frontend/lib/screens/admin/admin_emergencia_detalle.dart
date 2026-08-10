// lib/screens/admin/admin_emergencia_detalle.dart
import 'package:flutter/material.dart';

import '../../core/models.dart';
import '../../services/admin_service.dart';
import '../../widgets//map_preview.dart'; // importa tu MapPreview desde widgets/

class AdminEmergenciaDetalle extends StatefulWidget {
  final Emergencia emergencia;
  const AdminEmergenciaDetalle({super.key, required this.emergencia});

  @override
  State<AdminEmergenciaDetalle> createState() => _AdminEmergenciaDetalleState();
}

class _AdminEmergenciaDetalleState extends State<AdminEmergenciaDetalle> {
  final _svc = adminService;

  late Emergencia e;
  late String _estado;
  late Future<List<Evidencia>> _futEvid;

  @override
  void initState() {
    super.initState();
    e = widget.emergencia;
    _estado = e.estado;
    _futEvid = _svc.evidenciasPorEmergencia(e.idEmergencia);
  }

  Future<void> _refrescarEvid() async {
    setState(() => _futEvid = _svc.evidenciasPorEmergencia(e.idEmergencia));
  }

  Future<void> _cambiarEstado(String nuevo) async {
    await _svc.actualizarEstado(e.idEmergencia, nuevo);
    if (!mounted) return;
    setState(() => _estado = nuevo);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Estado → $nuevo')),
    );
  }

  Future<void> _asignar() async {
    final bomberos = await _svc.listarBomberos();
    final elegido = await showDialog<Bombero>(
      context: context,
      builder: (_) => SimpleDialog(
        title: const Text('Asignar bombero'),
        children: bomberos
            .map((b) => SimpleDialogOption(
          onPressed: () => Navigator.pop(context, b),
          child: Text('${b.nombre} (${b.usuarioLogin})'),
        ))
            .toList(),
      ),
    );
    if (elegido == null) return;

    await _svc.asignarEmergencia(e.idEmergencia, elegido.idBombero);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Asignado')));
  }

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Emergencia #${e.idEmergencia}'),
        actions: [
          PopupMenuButton<String>(
            onSelected: _cambiarEstado,
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'Pendiente', child: Text('Pendiente')),
              PopupMenuItem(value: 'En curso', child: Text('En curso')),
              PopupMenuItem(value: 'Atendida', child: Text('Atendida')),
              PopupMenuItem(value: 'Cerrada', child: Text('Cerrada')),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.person_add),
            tooltip: 'Asignar bombero',
            onPressed: _asignar,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(e.nombreTipo, style: th.titleLarge),
          const SizedBox(height: 4),
          Text(e.direccion, style: th.bodyMedium),
          const SizedBox(height: 12),

          // 🔎 Mapa (solo si hay coordenadas)
          if (e.latitud != null && e.longitud != null) ...[
            Text(
              'Lat: ${e.latitud!.toStringAsFixed(6)}, Lon: ${e.longitud!.toStringAsFixed(6)}',
              style: th.bodyMedium,
            ),
            const SizedBox(height: 8),
            MapPreview(lat: e.latitud, lon: e.longitud, direccion: e.direccion),
            const SizedBox(height: 12),
          ],

          Text('Estado: $_estado', style: th.bodyMedium),
          const SizedBox(height: 8),
          Text(e.fechaHora, style: th.bodySmall),
          const Divider(height: 32),

          Text('Evidencias', style: th.titleMedium),
          const SizedBox(height: 8),

          FutureBuilder<List<Evidencia>>(
            future: _futEvid,
            builder: (_, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              if (snap.hasError) return Text('Error: ${snap.error}');
              final evid = snap.data ?? [];
              if (evid.isEmpty) return const Text('Sin evidencias');

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: evid.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final ev = evid[i];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (ev.url != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                ev.url!,
                                fit: BoxFit.cover,
                              ),
                            )
                          else
                            ListTile(
                              leading: const Icon(Icons.image_not_supported),
                              title: Text('Evidencia #${ev.idEvidencia}'),
                              subtitle: Text(ev.fecha),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TextButton.icon(
                    onPressed: _refrescarEvid,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Recargar evidencias'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
