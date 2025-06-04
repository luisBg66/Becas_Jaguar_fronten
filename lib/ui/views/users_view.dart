import 'package:e301_web/ui/buttons/buttons_Jaguar.dart';
import 'package:e301_web/ui/dialogs/user_dialogs.dart';
import 'package:e301_web/ui/labels/custom_labels.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class UsersView extends StatefulWidget {
  @override
  State<UsersView> createState() => _UsersViewState();
}

class _UsersViewState extends State<UsersView> {
  List<Map<String, String>> usuarios = [
    {"nombre": "Milly", "cargo": "Presidente"},
    {"nombre": "Brau", "cargo": "Oficial Mayor"},
  ];

  Future<void> agregarUsuario() async {
    final nuevo = await showCrearUsuarioDialog(context);
    if (nuevo != null) {
      setState(() {
        usuarios.add(nuevo);
      });
    }
  }

  Future<void> editarUsuario(int index) async {
    final actualizado = await showEditarUsuarioDialog(context, usuarios[index]);
    if (actualizado != null) {
      setState(() {
        usuarios[index] = actualizado;
      });
    }
  }

  Future<void> cambiarContrasena() async {
    await showCambiarContrasenaDialog(context);
  }

  Future<void> eliminarUsuario(int index) async {
    final confirmar = await showEliminarUsuarioDialog(context);
    if (confirmar == true) {
      setState(() {
        usuarios.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Usuarios')),
      floatingActionButton: FloatingActionButton(
        onPressed: agregarUsuario,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: usuarios.length,
        itemBuilder: (context, index) {
          final usuario = usuarios[index];
          return ListTile(
            title: Text(usuario['nombre'] ?? ''),
            subtitle: Text(usuario['cargo'] ?? ''),
            trailing: PopupMenuButton<String>(
              onSelected: (value) {
                switch (value) {
                  case 'editar':
                    editarUsuario(index);
                    break;
                  case 'contrasena':
                    cambiarContrasena();
                    break;
                  case 'eliminar':
                    eliminarUsuario(index);
                    break;
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'editar', child: Text('Editar')),
                PopupMenuItem(value: 'contrasena', child: Text('Cambiar contraseña')),
                PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
              ],
            ),
          );
        },
      ),
    );
  }
}
