// lib/screens/admin/admin_bomberos.dart
import 'package:flutter/material.dart';
import '../../services/admin_service.dart';
import '../../core/models.dart';

// Helpers de UI (no cambian la lógica)
import '../../widgets//ui.dart'; // AppCard, Gaps, appInputDecoration, BusyIndicator, EmptyState, PrimaryButton, SecondaryButton, showSnackOk

class AdminBomberosScreen extends StatefulWidget {
  const AdminBomberosScreen({super.key});

  @override
  State<AdminBomberosScreen> createState() => _AdminBomberosScreenState();
}

class _AdminBomberosScreenState extends State<AdminBomberosScreen> {
  final _svc = adminService;
  late Future<List<Bombero>> _future;

  @override
  void initState() {
    super.initState();
    _future = _svc.listarBomberos();
  }

  Future<void> _refrescar() async {
    setState(() => _future = _svc.listarBomberos());
  }

  Future<void> _crear() async {
    final nombre = TextEditingController();
    final usuario = TextEditingController();
    final pass = TextEditingController();
    final estacion = TextEditingController();
    final tel = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16), // margen seguro
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: [
            const Icon(Icons.fire_extinguisher),
            const SizedBox(width: 8),
            Expanded( // <- evita overflow
              child: Text(
                'Nuevo bombero',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nombre,
                decoration: appInputDecoration('Nombre completo', hint: 'Juan Pérez'),
              ),
              Gaps.md,
              TextField(
                controller: usuario,
                decoration: appInputDecoration('Usuario', hint: 'jperez'),
              ),
              Gaps.md,
              TextField(
                controller: pass,
                decoration: appInputDecoration('Contraseña'),
                obscureText: true,
              ),
              Gaps.md,
              TextField(
                controller: estacion,
                decoration: appInputDecoration('Estación (opcional)'),
              ),
              Gaps.md,
              TextField(
                controller: tel,
                decoration: appInputDecoration('Teléfono (opcional)'),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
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

    await _svc.crearBombero(
      nombre: nombre.text.trim(),
      usuario: usuario.text.trim(),
      contrasena: pass.text.trim(),
      estacion: estacion.text.trim().isEmpty ? null : estacion.text.trim(),
      telefono: tel.text.trim().isEmpty ? null : tel.text.trim(),
    );
    if (!mounted) return;
    showSnackOk(context, 'Bombero creado');
    _refrescar();
  }

  Future<void> _reset(Bombero b) async {
    final pass = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16), // margen seguro
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: [
            const Icon(Icons.key),
            const SizedBox(width: 8),
            Expanded( // <- evita overflow del nombre largo
              child: Text(
                'Reset password – ${b.nombre}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
              ),
            ),
          ],
        ),
        content: TextField(
          controller: pass,
          decoration: appInputDecoration('Nueva contraseña'),
          obscureText: true,
        ),
        actions: [
          SecondaryButton(
            text: 'Cancelar',
            onPressed: () => Navigator.pop(context, false),
            icon: Icons.close,
          ),
          PrimaryButton(
            text: 'Guardar',
            onPressed: () => Navigator.pop(context, true),
            icon: Icons.check,
          ),
        ],
      ),
    );

    if (ok != true) return;

    await _svc.resetPasswordBombero(b.idBombero, pass.text.trim());
    if (!mounted) return;
    showSnackOk(context, 'Contraseña actualizada');
  }

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Bomberos')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _crear,
        icon: const Icon(Icons.add),
        label: const Text('Crear'),
      ),
      body: FutureBuilder<List<Bombero>>(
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
              title: 'Sin bomberos',
              subtitle: 'Crea el primero con el botón “Crear”.',
              icon: Icons.group_outlined,
            );
          }

          return RefreshIndicator(
            onRefresh: _refrescar,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
              itemCount: data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final b = data[i];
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
                              .primary
                              .withOpacity(.18),
                        ),
                        child: const Icon(Icons.person),
                      ),
                      Gaps.md,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(b.nombre,
                                style: th.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700)),
                            Gaps.xs,
                            Opacity(
                              opacity: .9,
                              child: Text(
                                '${b.usuarioLogin} · ${b.estacion ?? '-'} · ${b.telefono ?? ''}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gaps.md,
                      IconButton(
                        icon: const Icon(Icons.key),
                        tooltip: 'Reset contraseña',
                        onPressed: () => _reset(b),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
