import 'package:e301_web/ui/buttons/buttons_Jaguar.dart';
import 'package:e301_web/ui/cards/white_card.dart';
import 'package:e301_web/ui/labels/custom_labels.dart';
import 'package:flutter/material.dart';
import 'package:e301_web/ui/buttons/buttons_Jaguar.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulación de datos
    final totalUsuarios = 25;
    final totalAlumnos = 120;
    final solicitudesMes = 30;
    final ultimosRegistros = [
      {'nombre': 'Juan Pérez', 'carrera': 'Sistemas'},
      {'nombre': 'Ana Miranda', 'carrera': 'Mecatrónica'},
      {'nombre': 'Carlos Ramírez', 'carrera': 'Bioquímica'},
    ];
    final solicitudesPorCarrera = {
      'Sistemas': 12,
      'Mecatrónica': 8,
      'Bioquímica': 10,
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Panel de Control', style: CustomLabels.h1),
        SizedBox(height: 20),
        // Indicadores rápidos
        Row(
          children: [
            Expanded(
              child: WhiteCard(
                title: 'Usuarios',
                child: Text('$totalUsuarios', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: WhiteCard(
                title: 'Alumnos',
                child: Text('$totalAlumnos', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: WhiteCard(
                title: 'Solicitudes este mes',
                child: Text('$solicitudesMes', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        // Gráfica simple (texto, puedes cambiar por una gráfica real)
        WhiteCard(
          title: 'Solicitudes por carrera',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: solicitudesPorCarrera.entries
                .map((e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text('${e.key}: ${e.value}'),
                    ))
                .toList(),
          ),
        ),
        SizedBox(height: 24),
        // Últimos registros
        WhiteCard(
          title: 'Últimos registros de alumnos',
          child: Column(
            children: ultimosRegistros
                .map((reg) => ListTile(
                      leading: Icon(Icons.person_outline),
                      title: Text(reg['nombre']!),
                      subtitle: Text(reg['carrera']!),
                    ))
                .toList(),
          ),
        ),
        SizedBox(height: 24),
        // Acciones rápidas
        WhiteCard(
          title: 'Acciones rápidas',
          child: Row(
            children: [
              buttons_JaguarSecundario(
                text: 'Registrar alumno',
                onPressed: () {},
              ),
              SizedBox(width: 16),
              buttons_JaguarSecundario(
                text: 'Exportar datos',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

