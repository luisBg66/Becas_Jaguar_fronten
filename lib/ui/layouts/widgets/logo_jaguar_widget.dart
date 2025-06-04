import 'package:flutter/material.dart';

class LogoJaguarWidget extends StatelessWidget {
  final double width;
  final double? height;

  const LogoJaguarWidget({super.key, this.width = 120, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/logo_gracias.png', // Cambia la ruta si tu logo está en otra carpeta
      width: width,
      height: height,
      fit: BoxFit.contain,
    );
  }
}