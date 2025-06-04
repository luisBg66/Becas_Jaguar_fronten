import 'package:e301_web/ui/layouts/widgets/logo_jaguar_widget.dart';
import 'package:flutter/material.dart';
import 'package:e301_web/ui/layouts/widgets/logo_jaguar_widget.dart';

class AgradecimientoView extends StatelessWidget {
  const AgradecimientoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const LogoJaguarWidget(width: 180), // Llama aquí tu widget de logo
            const SizedBox(height: 20),
            const Text(
              'BECAS JAGUAR',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            const Text(
              'Graciaos por su Respuestabn vnv',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFFCE870E),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFCE870E),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Enviar otra respuesta',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}