// lib/widgets/ui.dart
import 'package:flutter/material.dart';

/// === Espaciados consistentes ===
class Gaps {
  static const xs = SizedBox(height: 6, width: 6);
  static const sm = SizedBox(height: 10, width: 10);
  static const md = SizedBox(height: 16, width: 16);
  static const lg = SizedBox(height: 24, width: 24);
  static const xl = SizedBox(height: 32, width: 32);
}

/// === Helper para InputDecoration consistente ===
InputDecoration appInputDecoration(
    String label, {
      String? hint,
      Widget? prefixIcon,
      Widget? suffixIcon,
    }) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(width: 1.2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
  );
}

/// === Botón primario redondeado ===
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expanded;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.expanded = false,
  });

  @override
  Widget build(BuildContext context) {
    final btn = ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon ?? Icons.check),
      label: Text(text),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 2,
      ),
    );
    if (expanded) {
      return SizedBox(width: double.infinity, child: btn);
    }
    return btn;
  }
}

/// === Botón secundario “ghost” ===
class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expanded;

  const SecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.expanded = false,
  });

  @override
  Widget build(BuildContext context) {
    final btn = OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon ?? Icons.chevron_right),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
    if (expanded) {
      return SizedBox(width: double.infinity, child: btn);
    }
    return btn;
  }
}

/// === Botón de peligro ===
class DangerButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;

  const DangerButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon = Icons.warning_amber_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: Icon(icon, color: Theme.of(context).colorScheme.error),
      label: Text(
        text,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
      style: FilledButton.styleFrom(
        backgroundColor:
        Theme.of(context).colorScheme.errorContainer.withOpacity(.15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

/// === Tarjeta moderna (tap opcional) ===
class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(.12),
        ),
      ),
      padding: padding,
      child: child,
    );

    if (onTap == null) return card;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: card,
    );
  }
}

/// === Sección con título y acciones (chips/botones) ===
class Section extends StatelessWidget {
  final String title;
  final List<Widget>? actions;
  final Widget child;
  final EdgeInsets padding;

  const Section({
    super.key,
    required this.title,
    required this.child,
    this.actions,
    this.padding = const EdgeInsets.symmetric(vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: th.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              if (actions != null) ...actions!,
            ],
          ),
          Gaps.sm,
          child,
        ],
      ),
    );
  }
}

/// === Estado vacío bonito ===
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  const EmptyState({
    super.key,
    this.icon = Icons.inbox_rounded,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: th.bodySmall?.color?.withOpacity(.6)),
            Gaps.md,
            Text(
              title,
              textAlign: TextAlign.center,
              style: th.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            if (subtitle != null) ...[
              Gaps.sm,
              Opacity(
                opacity: .8,
                child: Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            if (action != null) ...[Gaps.md, action!],
          ],
        ),
      ),
    );
  }
}

/// === Fila de etiqueta-valor para detalles ===
class LabeledValueRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;

  const LabeledValueRow({
    super.key,
    required this.label,
    required this.value,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: Text(
            label,
            style: th.bodySmall?.copyWith(
              color: th.bodySmall?.color?.withOpacity(.7),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: th.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

/// === Badge sutil (por ejemplo, estados) ===
class SoftBadge extends StatelessWidget {
  final String text;
  final Color? color;
  final IconData? icon;

  const SoftBadge({
    super.key,
    required this.text,
    this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: c.withOpacity(.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: c.withOpacity(.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: c),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: TextStyle(
              color: c,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// === Separador sutil ===
class AppDivider extends StatelessWidget {
  const AppDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 24,
      thickness: .8,
      color: Theme.of(context).colorScheme.outline.withOpacity(.2),
    );
  }
}

/// === Indicador de carga de página ===
class BusyIndicator extends StatelessWidget {
  const BusyIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: CircularProgressIndicator(),
      ),
    );
  }
}

/// === Snackbars rápidos ===
void showSnackOk(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

void showSnackErr(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Theme.of(context).colorScheme.error,
    ),
  );
}

/// === Diálogo de confirmación simple ===
Future<bool> confirmDialog(
    BuildContext context, {
      required String title,
      String? message,
      String confirmText = 'Confirmar',
      String cancelText = 'Cancelar',
      IconData icon = Icons.help_outline_rounded,
    }) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final th = Theme.of(ctx).textTheme;
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: [
            Icon(icon),
            const SizedBox(width: 8),
            Expanded(child: Text(title)),
          ],
        ),
        content: message == null
            ? null
            : Text(
          message,
          style: th.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
  return result ?? false;
}
