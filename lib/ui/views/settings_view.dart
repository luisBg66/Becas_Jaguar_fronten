import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_provider.dart';

const Color jaguarColor = Color(0xFFCE870E);

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Configuración')),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Primera fila: Tipo de letra y Modo oscuro
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Tipo de letra
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tipo de letra', style: TextStyle(fontSize: 18)),
                    DropdownButton<String>(
                      value: settings.fontFamily,
                      items: ['Roboto', 'Arial', 'Montserrat'].map((f) {
                        return DropdownMenuItem(value: f, child: Text(f));
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) settings.setFontFamily(value);
                      },
                    ),
                  ],
                ),
                // Modo oscuro
                Row(
                  children: [
                    Text('Modo oscuro:', style: TextStyle(fontSize: 16)),
                    Switch(
                      value: settings.darkMode,
                      onChanged: (value) => settings.toggleDarkMode(),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 40),
            // Tamaño de letra y slider
            Text('Tamaño: ${settings.fontSize.toStringAsFixed(0)}', style: TextStyle(fontSize: 16)),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: jaguarColor,
                thumbColor: jaguarColor,
                overlayColor: jaguarColor.withOpacity(0.2),
                inactiveTrackColor: Colors.grey[300],
              ),
              child: Slider(
                min: 12,
                max: 32,
                value: settings.fontSize,
                onChanged: (value) => settings.setFontSize(value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}