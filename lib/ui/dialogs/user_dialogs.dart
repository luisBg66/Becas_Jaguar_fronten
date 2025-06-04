import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../buttons/buttons_Jaguar.dart';

const Color jaguarColor = Color(0xFFCE870E);

/// Diálogo para crear usuario
Future<Map<String, String>?> showCrearUsuarioDialog(BuildContext context) async {
  String nombre = '';
  String correo = '';
  String cargo = '';
  String contrasena = '';
  return showDialog<Map<String, String>>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Color(0xFFF7F7F7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(
        'Nuevo usuario',
        style: GoogleFonts.montserrat(
          color: jaguarColor,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
      content: SizedBox(
        width: 350,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _JaguarInput(
              label: 'Nombre',
              onChanged: (v) => nombre = v,
            ),
            SizedBox(height: 20),
            _JaguarInput(
              label: 'Correo',
              onChanged: (v) => correo = v,
            ),
            SizedBox(height: 20),
            _JaguarInput(
              label: 'Cargo',
              onChanged: (v) => cargo = v,
            ),
            SizedBox(height: 20),
            _JaguarInput(
              label: 'Contraseña',
              obscureText: true,
              onChanged: (v) => contrasena = v,
            ),
          ],
        ),
      ),
      actionsPadding: EdgeInsets.only(bottom: 24, left: 24, right: 24),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        buttons_JaguarSecundario(
          text: 'cancelar',
          onPressed: () => Navigator.pop(context),
        ),
        SizedBox(width: 16),
        ButtonsJaguarTercero(
          text: 'Guardar',
          onPressed: () {
            if (nombre.isNotEmpty && correo.isNotEmpty && cargo.isNotEmpty && contrasena.isNotEmpty) {
              Navigator.pop(context, {
                'nombre': nombre,
                'correo': correo,
                'cargo': cargo,
                'contrasena': contrasena,
              });
            }
          },
        ),
      ],
    ),
  );
}

/// Diálogo para editar usuario
Future<Map<String, String>?> showEditarUsuarioDialog(
    BuildContext context, Map<String, String> usuario) async {
  TextEditingController nombreCtrl = TextEditingController(text: usuario['nombre'] ?? '');
  TextEditingController correoCtrl = TextEditingController(text: usuario['correo'] ?? '');
  TextEditingController cargoCtrl = TextEditingController(text: usuario['cargo'] ?? '');

  return showDialog<Map<String, String>>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Color(0xFFF7F7F7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(
        'Editar usuario',
        style: GoogleFonts.montserrat(
          color: jaguarColor,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
      content: SizedBox(
        width: 350,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _JaguarInput(
              label: 'Nombre',
              controller: nombreCtrl,
              onChanged: (v) {},
            ),
            SizedBox(height: 20),
            _JaguarInput(
              label: 'Correo',
              controller: correoCtrl,
              onChanged: (v) {},
            ),
            SizedBox(height: 20),
            _JaguarInput(
              label: 'Cargo',
              controller: cargoCtrl,
              onChanged: (v) {},
            ),
          ],
        ),
      ),
      actionsPadding: EdgeInsets.only(bottom: 24, left: 24, right: 24),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        buttons_JaguarSecundario(
          text: 'cancelar',
          onPressed: () => Navigator.pop(context),
        ),
        SizedBox(width: 16),
        ButtonsJaguarTercero(
          text: 'Guardar',
          onPressed: () {
            Navigator.pop(context, {
              'nombre': nombreCtrl.text,
              'correo': correoCtrl.text,
              'cargo': cargoCtrl.text,
            });
          },
        ),
      ],
    ),
  );
}

/// Diálogo para cambiar contraseña
Future<String?> showCambiarContrasenaDialog(BuildContext context) async {
  String temp = '';
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Color(0xFFF7F7F7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(
        'Cambiar contraseña',
        style: GoogleFonts.montserrat(
          color: jaguarColor,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
      content: _JaguarInput(
        label: 'Nueva contraseña',
        obscureText: true,
        onChanged: (value) => temp = value,
      ),
      actionsPadding: EdgeInsets.only(bottom: 24, left: 24, right: 24),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        buttons_JaguarSecundario(
          text: 'cancelar',
          onPressed: () => Navigator.pop(context, null),
        ),
        SizedBox(width: 16),
        ButtonsJaguarTercero(
          text: 'Guardar',
          onPressed: () => Navigator.pop(context, temp),
        ),
      ],
    ),
  );
}

/// Diálogo para eliminar usuario (confirmación)
Future<bool?> showEliminarUsuarioDialog(BuildContext context) async {
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Color(0xFFF7F7F7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(
        'Eliminar usuario',
        style: GoogleFonts.montserrat(
          color: jaguarColor,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
      content: Text(
        '¿Estás seguro de eliminar este usuario?',
        style: GoogleFonts.montserrat(fontSize: 16, color: Color(0xFF222222)),
      ),
      actionsPadding: EdgeInsets.only(bottom: 24, left: 24, right: 24),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        buttons_JaguarSecundario(
          text: 'cancelar',
          onPressed: () => Navigator.pop(context, false),
        ),
        SizedBox(width: 16),
        ButtonsJaguarTercero(
          text: 'Eliminar',
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    ),
  );
}

/// Widget para los inputs estilo Jaguar
class _JaguarInput extends StatelessWidget {
  final String label;
  final bool obscureText;
  final TextEditingController? controller;
  final ValueChanged<String> onChanged;

  const _JaguarInput({
    required this.label,
    required this.onChanged,
    this.obscureText = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: GoogleFonts.montserrat(fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.montserrat(
          fontSize: 16,
          color: Color(0xFF222222),
        ),
        border: InputBorder.none,
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF222222), width: 1),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: jaguarColor, width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 2),
      ),
      onChanged: onChanged,
    );
  }
}