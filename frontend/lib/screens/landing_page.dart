// lib/screens/landing_page.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 380;

    // Paleta
    const rojo = Color(0xFFEF4444);
    const rojoClaro = Color(0xFFFF6B6B);
    const azul = Color(0xFF3B82F6);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Fondo principal (tu imagen)
          Image.asset(
            'assets/img/img_1.png',
            fit: BoxFit.cover,
          ),

          // Degradé oscuro para contraste
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.30),
                  Colors.black.withOpacity(0.55),
                  Colors.black.withOpacity(0.80),
                ],
              ),
            ),
          ),

          // Bokeh / blur sutil en todo
          Positioned.fill(
            child: IgnorePointer(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1.2, sigmaY: 1.2),
                child: const SizedBox.expand(),
              ),
            ),
          ),

          // Contenido
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),

                  // Tarjeta de acciones (glassmorphism)
                  _FrostedPanel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _BigCTAButton(
                          label: 'SOY CIUDADANO',
                          color: rojo,
                          icon: Icons.sos_rounded,
                          onTap: () => Navigator.pushNamed(context, '/ciudadano'),
                        ),
                        const SizedBox(height: 14),
                        _BigCTAButton(
                          label: 'SOY BOMBERO',
                          color: azul,
                          icon: Icons.fire_extinguisher,
                          onTap: () => Navigator.pushNamed(context, '/bombero-login'),
                        ),
                        const SizedBox(height: 10),
                        // Botón Admin discreto alineado al centro
                        Align(
                          alignment: Alignment.center,
                          child: TextButton.icon(
                            icon: const Icon(
                              Icons.admin_panel_settings_outlined,
                              color: Colors.white70,
                              size: 18,
                            ),
                            label: const Text(
                              'Soy Administrador',
                              style: TextStyle(color: Colors.white70),
                            ),
                            onPressed: () => Navigator.pushNamed(context, '/admin-login'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Panel con efecto vidrio (solo UI)
class _FrostedPanel extends StatelessWidget {
  final Widget child;
  const _FrostedPanel({required this.child});

  @override
  Widget build(BuildContext context) {
    final maxW = MediaQuery.of(context).size.width > 500 ? 500.0 : double.infinity;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxW),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white.withOpacity(0.10)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.35),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Botón grande CTA (solo UI; no cambia lógica de navegación)
class _BigCTAButton extends StatefulWidget {
  final String label;
  final Color color;
  final IconData? icon;
  final VoidCallback onTap;

  const _BigCTAButton({
    required this.label,
    required this.color,
    required this.onTap,
    this.icon,
  });

  @override
  State<_BigCTAButton> createState() => _BigCTAButtonState();
}

class _BigCTAButtonState extends State<_BigCTAButton> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 140),
      lowerBound: 0.0,
      upperBound: 0.06,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.94).animate(_c);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final btnWidth = width > 420 ? 420.0 : width * 0.92;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints.tightFor(width: btnWidth),
        child: GestureDetector(
          onTapDown: (_) => _c.forward(),
          onTapCancel: () => _c.reverse(),
          onTapUp: (_) => _c.reverse(),
          onTap: widget.onTap,
          child: AnimatedBuilder(
            animation: _scale,
            builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withOpacity(0.55),
                    blurRadius: 24,
                    spreadRadius: 1,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Icon(widget.icon, color: Colors.white),
                    const SizedBox(width: 10),
                  ],
                  Text(
                    widget.label,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
