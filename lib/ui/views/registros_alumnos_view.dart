import 'package:e301_web/ui/dialogs/registros_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:e301_web/ui/buttons/buttons_Jaguar.dart';

class RegistrosAlumnosView extends StatelessWidget {
  const RegistrosAlumnosView({super.key});

  @override
  Widget build(BuildContext context) {
    final alumnos = [
      {
        'noControl': 'S21041181',
        'nombre': 'Juan Martinez',
        'correo': 'S21041181@cdhidalgo.tecnm.mx',
        'carrera': 'Ingeniería en Sistemas'
      },
      {
        'noControl': 'S21030161',
        'nombre': 'Ana López',
        'correo': 'S21030161@cdhidalgo.tecnm.mx',
        'carrera': 'Mecatrónica'
      },
      {
        'noControl': 'S21031234',
        'nombre': 'Carlos Ramírez',
        'correo': 'S21031234@cdhidalgo.tecnm.mx',
        'carrera': 'Bioquímica'
      },
      {
        'noControl': 'S21032222',
        'nombre': 'María Torres',
        'correo': 'S21032222@cdhidalgo.tecnm.mx',
        'carrera': 'TICS'
      },
      {
        'noControl': 'S21033333',
        'nombre': 'Luis Hernández',
        'correo': 'S21033333@cdhidalgo.tecnm.mx',
        'carrera': 'Industrial'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Registros'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Resultados',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: constraints.maxWidth,
                      ),
                      child: DataTable(
                        columnSpacing: 16,
                        columns: const [
                          DataColumn(label: Text('No.')),
                          DataColumn(label: Text('Número de control')),
                          DataColumn(label: Text('Nombre')),
                          DataColumn(label: Text('Correo')),
                          DataColumn(label: Text('Carrera')),
                          DataColumn(label: Text('Acciones')),
                        ],
                        rows: List<DataRow>.generate(
                          alumnos.length,
                          (index) => DataRow(
                            cells: [
                              DataCell(Text('${index + 1}')),
                              DataCell(Text(alumnos[index]['noControl']!)),
                              DataCell(Text(alumnos[index]['nombre']!)),
                              DataCell(Text(alumnos[index]['correo']!)),
                              DataCell(Text(alumnos[index]['carrera']!)),
                              DataCell(
                                ButtonsJaguar(
                                  text: 'Ver registro',
                                  onPressed: () {
                                    final registro = {
                                      ...alumnos[index], // toma los datos básicos del alumno
                                      'telefono': '9611234567',
                                      'municipio': 'Tuxtla Gutiérrez',
                                      'colonia': 'Centro',
                                      'calle': 'Primera Norte',
                                      'numero': '123',
                                      'promedio': '92.5',
                                      'materiaRepeticion': 'No',
                                      'ingresosFamiliares': '8000',
                                      'personasDependientes': '4',
                                      'ocupacionPadre': 'Obrero',
                                      'ocupacionMadre': 'Ama de casa',
                                      'recibeBeca': 'Sí',
                                      'integrantesFamilia': '5',
                                    };
                                    showRegistroAlumnoDialog(context, registro);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),


              ],
            ),
          );
        },
      ),
    );
  }
}
