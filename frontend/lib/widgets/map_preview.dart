// lib/widgets/map_preview.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MapPreview extends StatelessWidget {
  final double? lat;
  final double? lon;
  final String? direccion;
  final String label;

  const MapPreview({
    super.key,
    required this.lat,
    required this.lon,
    this.direccion,
    this.label = 'Ver en mapa',
  });

  Future<void> _openMap(BuildContext context) async {
    if (lat == null || lon == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sin coordenadas')),
      );
      return;
    }

    // Intento 1: app (geo:)
    final geoUri = Uri.parse(
      'geo:$lat,$lon?q=$lat,$lon(${Uri.encodeComponent(direccion ?? '')})',
    );
    if (await canLaunchUrl(geoUri)) {
      await launchUrl(geoUri);
      return;
    }

    // Intento 2: navegador
    final webUri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lon',
    );
    if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se pudo abrir Google Maps')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canOpen = lat != null && lon != null;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(.12),
        ),
      ),
      child: Row(
        children: [
          // Ícono dentro de un círculo suave
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.map_rounded, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 14),

          // Texto: dirección (si hay) y coordenadas
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  direccion?.trim().isNotEmpty == true
                      ? direccion!.trim()
                      : 'Ubicación',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  canOpen
                      ? 'Lat: ${lat!.toStringAsFixed(6)}, Lon: ${lon!.toStringAsFixed(6)}'
                      : 'Coordenadas no disponibles',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(.7),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Botón de acción
          ElevatedButton.icon(
            onPressed: canOpen ? () => _openMap(context) : null,
            icon: const Icon(Icons.open_in_new_rounded, size: 18),
            label: Text(label),
            style: ElevatedButton.styleFrom(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 1,
            ),
          ),
        ],
      ),
    );
  }
}
