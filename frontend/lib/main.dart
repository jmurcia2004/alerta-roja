// lib/main.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// 👉 importa el ApiClient para usar `api.init()`
import 'core/api_client.dart';

// Ajusta las rutas si tu estructura difiere
import 'screens/landing_page.dart';
import 'screens/ciudadano/ciudadano_report.dart';

// NUEVO: pantallas de admin y bombero
import 'screens/admin/admin_login.dart';
import 'screens/admin/admin_home.dart';
import 'screens/bombero/bombero_login.dart';
import 'screens/bombero/bombero_home.dart';

// NUEVO: pantallas de admin (detalle, bomberos, tipos)
import 'screens/admin/admin_emergencia_detalle.dart';
import 'screens/admin/admin_bomberos.dart';
import 'screens/admin/admin_tipos.dart';
import 'core/models.dart'; // para el tipo Emergencia en la ruta con argumentos

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await api.init(); // <- carga token guardado si existe
  runApp(const AlertaRojaApp());
}

class AlertaRojaApp extends StatelessWidget {
  const AlertaRojaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFFEF4444); // rojo principal

    // Tipografía base
    final baseText = GoogleFonts.poppinsTextTheme();

    // -------- Tema oscuro (principal) --------
    final darkSchemeBase = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    );

// Fuerza colores de texto a blanco en los componentes Material
    final darkScheme = darkSchemeBase.copyWith(
      onSurface: Colors.white,
      onSurfaceVariant: Colors.white70,
      onBackground: Colors.white,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
    );

    final darkTheme = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: darkScheme,
      scaffoldBackgroundColor: const Color(0xFF121212),
      splashFactory: InkSparkle.splashFactory,

      // Todo el sistema tipográfico en blanco
      textTheme: GoogleFonts.poppinsTextTheme().apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),

      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white,
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white, // ← íconos y textos del AppBar en blanco
        surfaceTintColor: Colors.transparent,
      ),

      cardTheme: CardTheme(
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        color: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.white.withOpacity(.06)),
        ),
      ),

      // Asegura títulos/subtítulos de ListTile en blanco
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        iconColor: Colors.white,
        textColor: Colors.white,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white,
        ),
        subtitleTextStyle: GoogleFonts.poppins(
          fontSize: 14, color: Colors.white, // ← antes solía ser gris
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      dividerTheme: DividerThemeData(
        space: 24,
        thickness: 1,
        color: Colors.white.withOpacity(.06),
      ),

      // Labels y placeholder de los TextField en BLANCO
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF0C0909),
        hintStyle: GoogleFonts.poppins(color: Colors.white),   // ← blanco
        labelStyle: GoogleFonts.poppins(color: Colors.white),  // ← blanco
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: darkScheme.primary, width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: darkScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: darkScheme.error),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 1,
          backgroundColor: darkScheme.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 22),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: darkScheme.primary,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: darkScheme.primary,
          side: BorderSide(color: darkScheme.primary.withOpacity(.5)),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
      ),

      // Chips con texto en blanco
      chipTheme: ChipThemeData(
        labelStyle: GoogleFonts.poppins(color: Colors.white),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        side: BorderSide(color: Colors.white.withOpacity(.08)),
        backgroundColor: const Color(0xFF1E1E1E),
        selectedColor: darkScheme.primary.withOpacity(.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),

      // Popup menus (tres puntos) con texto blanco
      popupMenuTheme: PopupMenuThemeData(
        color: const Color(0xFF1A1A1A),
        surfaceTintColor: Colors.transparent,
        textStyle: GoogleFonts.poppins(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1E1E1E),
        contentTextStyle: GoogleFonts.poppins(color: Colors.white),
        actionTextColor: darkScheme.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      iconTheme: const IconThemeData(color: Colors.white),
    );


    // -------- Tema claro opcional (no cambia lógica) --------
    final lightScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );

    final lightTheme = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: lightScheme,
      textTheme: GoogleFonts.poppinsTextTheme(),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20, fontWeight: FontWeight.w600, color: lightScheme.onSurface,
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: lightScheme.onSurface,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardTheme(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.black.withOpacity(.06)),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Color(0xFFF6F6F6),
        border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          borderSide: BorderSide(color: Color(0xFFE6E6E6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          borderSide: BorderSide(color: seed, width: 1.2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightScheme.primary,
          foregroundColor: lightScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 22),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alerta Roja',

      theme: darkTheme,          // tema por defecto (oscuro)
      darkTheme: darkTheme,      // por si el sistema pide oscuro
      themeMode: ThemeMode.system, // respeta modo del sistema

      // Pantalla inicial
      home: const LandingPage(),

      // Rutas (sin cambios de lógica)
      routes: {
        '/ciudadano'       : (_) => const CiudadanoReportScreen(),

        // flujo ADMIN
        '/admin-login'     : (_) => const AdminLoginScreen(),
        '/admin-home'      : (_) => const AdminHome(),
        '/admin-emergencia': (ctx) {
          final args = ModalRoute.of(ctx)!.settings.arguments as Emergencia;
          return AdminEmergenciaDetalle(emergencia: args);
        },
        '/admin-bomberos'  : (_) => const AdminBomberosScreen(),
        '/admin-tipos'     : (_) => const AdminTiposScreen(),

        // flujo BOMBERO
        '/bombero-login'   : (_) => const BomberoLoginScreen(),
        '/bombero-home'    : (_) => const BomberoHome(),
      },
    );
  }
}

