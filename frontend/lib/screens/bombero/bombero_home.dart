// lib/screens/bombero/bombero_home.dart
import 'package:flutter/material.dart';

// Modelos
import '../../core/models.dart';

// Servicio de bombero (usa la instancia global definida en lib/services/bombero_service.dart)
import '../../services/bombero_service.dart';

// Pantalla de detalle
import 'bombero_emergencia_detalle.dart';

class BomberoHome extends StatefulWidget {
  const BomberoHome({super.key});

  @override
  State<BomberoHome> createState() => _BomberoHomeState();
}

class _BomberoHomeState extends State<BomberoHome> {
  // Usa la instancia global del servicio
  final _svc = bomberoService;

  late Future<List<Emergencia>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.misEmergencias();
  }

  Future<void> _refrescar() async {
    setState(() => _future = _svc.misEmergencias());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis emergencias')),
      body: FutureBuilder<List<Emergencia>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }

          final data = snap.data ?? [];
          if (data.isEmpty) {
            return const Center(child: Text('Sin asignaciones'));
          }

          return RefreshIndicator(
            onRefresh: _refrescar,
            child: ListView.separated(
              itemCount: data.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final e = data[i];
                return ListTile(
                  title: Text('${e.nombreTipo} — ${e.direccion}'),
                  subtitle: Text('Estado: ${e.estado} · ${e.fechaHora}'),
                  onTap: () async {
                    // Ir al detalle; al volver refrescamos por si cambió algo
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BomberoEmergenciaDetalle(e: e),
                      ),
                    );
                    if (!mounted) return;
                    _refrescar();
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

