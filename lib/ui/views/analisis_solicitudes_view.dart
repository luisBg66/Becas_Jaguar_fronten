import 'package:flutter/material.dart';
import 'package:e301_web/ui/buttons/buttons_Jaguar.dart'; 


class AnalisisSolicitudesView extends StatelessWidget {
  const AnalisisSolicitudesView({super.key});

  @override
  Widget build(BuildContext context) {
    final solicitudes = [
      {
        'noControl': 'S21041181',
        'nombre': 'Juan Pérez',
        'correo': 'S21041181@cdhidalgo.tecnm.mx',
        'carrera': 'Ingeniería en Sistemas',
        'semestre': '8'
      },
      {
        'noControl': 'S21030161',
        'nombre': 'Ana Miranda',
        'correo': 'S21030161@cdhidalgo.tecnm.mx',
        'carrera': 'Mecatrónica',
        'semestre': '6'
      },
      {
        'noControl': 'S21031234',
        'nombre': 'Carlos Ramírez',
        'correo': 'S21031234@cdhidalgo.tecnm.mx',
        'carrera': 'Bioquímica',
        'semestre': '7'
      },
      {
        'noControl': 'S21032222',
        'nombre': 'María Torres',
        'correo': 'S21032222@cdhidalgo.tecnm.mx',
        'carrera': 'TICS',
        'semestre': '8'
      },
      {
        'noControl': 'S21033333',
        'nombre': 'Luis Hernández',
        'correo': 'S21033333@cdhidalgo.tecnm.mx',
        'carrera': 'Industrial',
        'semestre': '6'
      },
      {
        'noControl': 'S21034444',
        'nombre': 'Laura Gómez',
        'correo': 'S21034444@cdhidalgo.tecnm.mx',
        'carrera': 'Ingeniería en Sistemas',
        'semestre': '7'
      },
    ];

    // Calcular beneficiarios por carrera
    Map<String, int> beneficiariosPorCarrera = {};
    for (var s in solicitudes) {
      beneficiariosPorCarrera[s['carrera']!] = (beneficiariosPorCarrera[s['carrera']!] ?? 0) + 1;
    }

    // Calcular beneficiarios por semestre
    Map<String, int> beneficiariosPorSemestre = {};
    for (var s in solicitudes) {
      beneficiariosPorSemestre[s['semestre']!] = (beneficiariosPorSemestre[s['semestre']!] ?? 0) + 1;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Análisis de Solicitudes'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              'Resumen General',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Total de solicitudes recibidas: ${solicitudes.length}'),
            SizedBox(height: 20),
            Text(
              'Beneficiarios por carrera:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...beneficiariosPorCarrera.entries.map((e) => Text('${e.key}: ${e.value}')),
            SizedBox(height: 20),
            Text(
              'Beneficiarios por semestre:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...beneficiariosPorSemestre.entries.map((e) => Text('Semestre ${e.key}: ${e.value}')),
            SizedBox(height: 30),
            Text(
              'Solicitudes Aprobadas',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            // ---- Botón Jaguar aquí ----
            Align(
              alignment: Alignment.centerLeft,
              child: ButtonsJaguar(
                text: 'Exportar resultados',
                onPressed: () {
                  //Funcion de exportar los datos Agrgarar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Datos Exportados')),
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('No.')),
                  DataColumn(label: Text('Número de control')),
                  DataColumn(label: Text('Nombre')),
                  DataColumn(label: Text('Correo')),
                  DataColumn(label: Text('Carrera')),
                  DataColumn(label: Text('Semestre')),
                ],
                rows: List<DataRow>.generate(
                  solicitudes.length,
                  (index) => DataRow(
                    cells: [
                      DataCell(Text('${index + 1}')),
                      DataCell(Text(solicitudes[index]['noControl']!)),
                      DataCell(Text(solicitudes[index]['nombre']!)),
                      DataCell(Text(solicitudes[index]['correo']!)),
                      DataCell(Text(solicitudes[index]['carrera']!)),
                      DataCell(Text(solicitudes[index]['semestre']!)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}