// lib/screens/bombero/bombero_emergencia_detalle.dart
import 'package:flutter/material.dart';

import '../../core/models.dart';
import '../../services/bombero_service.dart';
import '../../widgets//map_preview.dart'; // ✅ import correcto

class BomberoEmergenciaDetalle extends StatefulWidget {
  final Emergencia e;
  const BomberoEmergenciaDetalle({super.key, required this.e});

  @override
  State<BomberoEmergenciaDetalle> createState() => _BomberoEmergenciaDetalleState();
}

class _BomberoEmergenciaDetalleState extends State<BomberoEmergenciaDetalle> {
  final _svc = bomberoService;

  late Emergencia e;
  late String _estado;
  late Future<List<Evidencia>> _futEvid;

  @override
  void initState() {
    super.initState();
    e = widget.e;
    _estado = e.estado;
    _futEvid = _svc.misEvidencias(idEmergencia: e.idEmergencia);
  }

  Future<void> _refrescarEvid() async {
    setState(() => _futEvid = _svc.misEvidencias(idEmergencia: e.idEmergencia));
  }

  Future<void> _cambiarEstado(String estado) async {
    try {
      await _svc.cambiarEstado(e.idEmergencia, estado);
      if (!mounted) return;
      setState(() => _estado = estado);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Estado → $estado')),
      );
    } catch (err) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $err')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final estados = <String>['Pendiente', 'En curso', 'Atendida', 'Cerrada'];

    return Scaffold(
      appBar: AppBar(
        title: Text('Emergencia #${e.idEmergencia}'),
        actions: [
          PopupMenuButton<String>(
            onSelected: _cambiarEstado,
            itemBuilder: (_) =>
                estados.map((s) => PopupMenuItem(value: s, child: Text(s))).toList(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(e.nombreTipo, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(e.direccion),
          const SizedBox(height: 12),

          // 🔎 Mapa (solo si hay coordenadas)
          if (e.latitud != null && e.longitud != null) ...[
            Text('Lat: ${e.latitud!.toStringAsFixed(6)}, Lon: ${e.longitud!.toStringAsFixed(6)}'),
            const SizedBox(height: 8),
            MapPreview(lat: e.latitud, lon: e.longitud, direccion: e.direccion),
            const SizedBox(height: 12),
          ],

          Text('Estado: $_estado'),
          const SizedBox(height: 8),
          Text(e.fechaHora),
          const Divider(height: 32),

          Text('Evidencias', style: Theme.of(context).textTheme.titleMedium),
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

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: evid.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final ev = evid[i];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (ev.url != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(ev.url!, fit: BoxFit.cover),
                        )
                      else
                        ListTile(
                          leading: const Icon(Icons.image_not_supported),
                          title: Text('Evidencia #${ev.idEvidencia}'),
                          subtitle: Text(ev.fecha),
                        ),
                      const SizedBox(height: 8),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
