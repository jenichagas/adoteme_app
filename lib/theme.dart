import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Cores do protótipo (mesma paleta do Figma e do site Adoteme).
class Cores {
  static const primaria = Color(0xFF7C6BAA);
  static const primariaEscura = Color(0xFF5F4F8A);
  static const primariaClara = Color(0xFFEDE9F7);
  static const superficie = Color(0xFFFFFFFF);
  static const superficieSuave = Color(0xFFF7F5FC);
  static const texto = Color(0xFF2E2A3D);
  static const textoSecundario = Color(0xFF726D85);
  static const borda = Color(0xFFE6E2F0);
  static const coracao = Color(0xFFE8544E);
  static const laranja = Color(0xFFF2994A);
  static const verde = Color(0xFF3CB371);
}

/// Poppins nos títulos e Nunito Sans no corpo, como no protótipo.
ThemeData criarTema() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Cores.primaria,
      primary: Cores.primaria,
      surface: Cores.superficie,
    ),
    scaffoldBackgroundColor: Cores.superficie,
  );

  final corpo = GoogleFonts.nunitoSansTextTheme(base.textTheme)
      .apply(bodyColor: Cores.texto, displayColor: Cores.texto);

  return base.copyWith(
    textTheme: corpo.copyWith(
      headlineSmall: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: Cores.texto,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Cores.texto,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Cores.texto,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Cores.primaria,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Cores.superficieSuave,
      hintStyle: const TextStyle(color: Cores.textoSecundario, fontSize: 13),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Cores.borda),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Cores.borda),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Cores.primaria, width: 1.5),
      ),
    ),
  );
}
