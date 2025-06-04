import 'package:flutter/material.dart';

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
        backgroundColor: Color(0xFFCE870E), // Color de fondo (naranja)
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Bordes redondeados
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10), // Espaciado interno
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white, // Color del texto
          fontSize: 16, // Tamaño de la fuente
          fontWeight: FontWeight.bold, // Peso de la fuente
        ),
      ),
    );
  }
}