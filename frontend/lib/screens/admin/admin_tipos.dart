// lib/screens/admin/admin_tipos.dart
import 'package:flutter/material.dart';
import '../../services/admin_service.dart';
import '../../core/models.dart';

// UI helpers
import '../../widgets//ui.dart'; // appInputDecoration, AppCard, Gaps, BusyIndicator, EmptyState, PrimaryButton, SecondaryButton, showSnackOk

class AdminTiposScreen extends StatefulWidget {
  const AdminTiposScreen({super.key});

  @override
  State<AdminTiposScreen> createState() => _AdminTiposScreenState();
}

class _AdminTiposScreenState extends State<AdminTiposScreen> {
  final _svc = adminService;
  late Future<List<TipoEmergencia>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.listarTipos();
  }

  Future<void> _refrescar() async {
    setState(() => _future = _svc.listarTipos());
  }

  Future<void> _crear() async {
    final nombre = TextEditingController();
    final desc = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16), // margen seguro
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: const [
            Icon(Icons.category),
            SizedBox(width: 8),
            Expanded( // <- evita overflow
              child: Text(
                'Nuevo tipo de emergencia',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nombre,
              decoration: appInputDecoration('Nombre del tipo', hint: 'Incendio'),
            ),
            Gaps.md,
            TextField(
              controller: desc,
              minLines: 1,
              maxLines: 3,
              decoration: appInputDecoration('Descripción (opcional)'),
            ),
          ],
        ),
        actions: [
          SecondaryButton(
            text: 'Cancelar',
            onPressed: () => Navigator.pop(context, false),
            icon: Icons.close,
          ),
          PrimaryButton(
            text: 'Crear',
            onPressed: () => Navigator.pop(context, true),
            icon: Icons.add,
          ),
        ],
      ),
    );

    if (ok != true) return;

    await _svc.crearTipo(
      nombre.text.trim(),
      descripcion: desc.text.trim().isEmpty ? null : desc.text.trim(),
    );
    if (!mounted) return;
    showSnackOk(context, 'Tipo creado');
    _refrescar();
  }

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tipos de emergencia')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _crear,
        icon: const Icon(Icons.add),
        label: const Text('Crear'),
      ),
      body: FutureBuilder<List<TipoEmergencia>>(
        future: _future,
        builder: (_, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const BusyIndicator();
          }
          if (snap.hasError) {
            return EmptyState(
              icon: Icons.error_outline,
              title: 'No se pudieron cargar los tipos',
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
              title: 'Aún no hay tipos',
              subtitle: 'Crea el primero con el botón “Crear”.',
              icon: Icons.category_outlined,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
            itemCount: data.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final t = data[i];
              return AppCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context)
                            .colorScheme
                            .secondary
                            .withOpacity(.18),
                      ),
                      child: const Icon(Icons.category),
                    ),
                    Gaps.md,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.nombreTipo,
                              style: th.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700)),
                          Gaps.xs,
                          Opacity(
                            opacity: .85,
                            child: Text(
                              t.descripcion?.isNotEmpty == true
                                  ? t.descripcion!
                                  : '— Sin descripción —',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
