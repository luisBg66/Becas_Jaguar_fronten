import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ButtonsJaguar extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const ButtonsJaguar({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFFCE870E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w400,
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }
}

class buttons_JaguarSecundario extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const buttons_JaguarSecundario({
    super.key,
    required this.text,
    required this.onPressed, 
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(255, 47, 47, 47),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w400,
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }
}

class ButtonsJaguarTercero extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const ButtonsJaguarTercero({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFFCE870E), // Jaguar
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        elevation: 0,
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w400,
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }
}