// lib/screens/admin/admin_home.dart
import 'package:flutter/material.dart';

import 'package:alerta_bomberos/services/admin_service.dart';
import 'package:alerta_bomberos/core/models.dart';

// UI helpers (en lib/widgets)
import 'package:alerta_bomberos/widgets/ui.dart'; // Gaps, AppCard, BusyIndicator, EmptyState, SoftBadge

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});
  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  final _svc = adminService;
  String? _filtro = 'Pendiente';
  late Future<List<Emergencia>> _future;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  void _cargar() {
    _future = _svc.listarEmergencias(estado: _filtro);
  }

  Future<void> _refrescar() async {
    setState(_cargar);
  }

  Widget _chip(String? v, String label, {IconData? icon}) {
    final sel = _filtro == v;
    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16),
            const SizedBox(width: 6),
          ],
          Text(label),
        ],
      ),
      selected: sel,
      onSelected: (_) => setState(() {
        _filtro = v;
        _cargar();
      }),
      shape: StadiumBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.outline.withOpacity(.25),
        ),
      ),
      selectedColor: Theme.of(context).colorScheme.primary.withOpacity(.18),
    );
  }

  Color _estadoColor(String estado) {
    switch (estado.toLowerCase()) {
      case 'pendiente':
        return Colors.amber;
      case 'en curso':
        return Colors.blueAccent;
      case 'atendida':
        return Colors.teal;
      case 'cerrada':
        return Colors.grey;
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Administración · Emergencias'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/admin-bomberos'),
            icon: const Icon(Icons.fire_extinguisher),
            tooltip: 'Bomberos',
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/admin-tipos'),
            icon: const Icon(Icons.category),
            tooltip: 'Tipos',
          ),
        ],
      ),
      body: Column(
        children: [
          Gaps.sm,
          // Filtros
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: AppCard(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Filtrar por estado',
                    style: th.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      // 👇 Fuerza blanco (evita gris muy tenue)
                      color: Colors.white,
                    ),
                  ),
                  Gaps.sm,
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _chip('Pendiente', 'Pendiente', icon: Icons.schedule),
                      _chip('En curso', 'En curso', icon: Icons.play_circle),
                      _chip('Atendida', 'Atendida', icon: Icons.task_alt),
                      _chip('Cerrada', 'Cerrada', icon: Icons.lock),
                      _chip(null, 'Todas', icon: Icons.all_inclusive),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const AppDivider(),
          // Lista
          Expanded(
            child: FutureBuilder<List<Emergencia>>(
              future: _future,
              builder: (_, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return const BusyIndicator();
                }
                if (snap.hasError) {
                  return EmptyState(
                    icon: Icons.error_outline,
                    title: 'No se pudo cargar',
                    subtitle: '${snap.error}',
                    action: SecondaryButton(
                      text: 'Reintentar',
                      onPressed: _refrescar,
                      icon: Icons.refresh,
                    ),
                  );
                }
                final data = snap.data ?? [];
                if (data.isEmpty) {
                  return const EmptyState(
                    icon: Icons.inbox_rounded,
                    title: 'Sin resultados',
                    subtitle: 'No hay emergencias con este filtro.',
                  );
                }

                return RefreshIndicator(
                  onRefresh: _refrescar,
                  child: ListView.separated(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    itemCount: data.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final e = data[i];

                      return AppCard(
                        onTap: () => Navigator
                            .pushNamed(context, '/admin-emergencia',
                            arguments: e)
                            .then((_) => _refrescar()),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Icono tipo
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(.18),
                              ),
                              child: const Icon(
                                Icons.local_fire_department_rounded,
                                color: Colors.white, // 👈 blanco
                              ),
                            ),
                            Gaps.md,
                            // Texto principal
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Título
                                  Text(
                                    e.nombreTipo,
                                    style: th.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white, // 👈 blanco
                                    ),
                                  ),
                                  Gaps.xs,
                                  // Dirección
                                  Text(
                                    e.direccion,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: th.bodyMedium?.copyWith(
                                      color: Colors.white.withOpacity(.9),
                                    ),
                                  ),
                                  Gaps.xs,
                                  // Fecha
                                  Text(
                                    e.fechaHora,
                                    style: th.bodySmall?.copyWith(
                                      color: Colors.white.withOpacity(.8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Gaps.md,
                            // Estado como badge
                            SoftBadge(
                              text: e.estado,
                              color: _estadoColor(e.estado),
                              icon: Icons.circle,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
