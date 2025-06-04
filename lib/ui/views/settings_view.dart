import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_provider.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Configuración')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tamaño de letra: ${settings.fontSize.toStringAsFixed(0)}'),
            Slider(
              min: 12,
              max: 32,
              value: settings.fontSize,
              onChanged: (value) => settings.setFontSize(value),
            ),
            SizedBox(height: 20),
            Text('Tipo de letra:'),
            DropdownButton<String>(
              value: settings.fontFamily,
              items: ['Roboto', 'Arial', 'Montserrat'].map((f) {
                return DropdownMenuItem(value: f, child: Text(f));
              }).toList(),
              onChanged: (value) {
                if (value != null) settings.setFontFamily(value);
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text('Modo oscuro:'),
                Switch(
                  value: settings.darkMode,
                  onChanged: (value) => settings.toggleDarkMode(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}