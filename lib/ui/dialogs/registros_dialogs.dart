// Puedes poner esto en user_dialogs.dart o en la misma vista
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../buttons/buttons_Jaguar.dart';

Future<void> showRegistroAlumnoDialog(BuildContext context, Map<String, String> registro) async {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: const Color(0xFFF7F7F7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Registro del Alumno',
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFCE870E),
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 24),
              Table(
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(3),
                },
                border: TableBorder(
                  horizontalInside: BorderSide(color: Colors.black, width: 1),
                ),
                children: [
                  _rowTabla('Número de control', registro['noControl'] ?? ''),
                  _rowTabla('Nombre', registro['nombre'] ?? ''),
                  _rowTabla('Correo', registro['correo'] ?? ''),
                  _rowTabla('Carrera', registro['carrera'] ?? ''),
                  _rowTabla('Teléfono', registro['telefono'] ?? ''),
                  _rowTabla('Municipio', registro['municipio'] ?? ''),
                  _rowTabla('Colonia', registro['colonia'] ?? ''),
                  _rowTabla('Calle', registro['calle'] ?? ''),
                  _rowTabla('Número', registro['numero'] ?? ''),
                  _rowTabla('Promedio', registro['promedio'] ?? ''),
                  _rowTabla('Materia en repetición', registro['materiaRepeticion'] ?? ''),
                  _rowTabla('Ingresos familiares', registro['ingresosFamiliares'] ?? ''),
                  _rowTabla('Personas dependientes', registro['personasDependientes'] ?? ''),
                  _rowTabla('Ocupación del padre', registro['ocupacionPadre'] ?? ''),
                  _rowTabla('Ocupación de la madre', registro['ocupacionMadre'] ?? ''),
                  _rowTabla('¿Recibe beca?', registro['recibeBeca'] ?? ''),
                  _rowTabla('Integrantes de la familia', registro['integrantesFamilia'] ?? ''),
                ],
              ),
              const SizedBox(height: 32),
              ButtonsJaguarTercero(
                text: 'Salir',
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

TableRow _rowTabla(String pregunta, String respuesta) {
  return TableRow(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
        child: Text(
          pregunta,
          style: GoogleFonts.montserrat(fontSize: 16),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
        child: Text(
          respuesta,
          style: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    ],
  );
}