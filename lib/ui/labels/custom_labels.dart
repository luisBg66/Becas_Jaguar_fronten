import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomLabels {
  static TextStyle h1 = GoogleFonts.roboto(
    fontSize: 30,
    fontWeight: FontWeight.w400
  );

  // Label regular para formularios
  static TextStyle formLabel = GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Color(0xFF222222),
  );

  // Título de sección (color Jaguar)
  static TextStyle sectionTitle = GoogleFonts.montserrat(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Color(0xFFCE870E),
  );
}
