import 'package:e301_web/ui/labels/custom_labels.dart';
import 'package:flutter/material.dart';

class UsersView extends StatefulWidget {
  const UsersView({super.key});

  @override
  State<UsersView> createState() => _UsersViewState();
}

class _UsersViewState extends State<UsersView> {
  List<Map<String, String>> users = [
    {
      'nombre': 'Juan Pérez',
      'rango': 'Administrador',
      'correo': 'juan@example.com',
      'contraseña': '********'
    },
    {
      'nombre': 'Ana López',
      'rango': 'Usuario',
      'correo': 'ana@example.com',
      'contraseña': '********'
    },
  ];

  void _cambiarContrasena(int index) async {
    String? nuevaContrasena = await showDialog<String>(
      context: context,
      builder: (context) {
        String temp = '';
        return AlertDialog(
          title: Text('Cambiar contraseña'),
          content: TextField(
            obscureText: true,
            decoration: InputDecoration(labelText: 'Nueva contraseña'),
            onChanged: (value) => temp = value,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, null),
              child: Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, temp),
              child: Text('Guardar'),
            ),
          ],
        );
      },
    );
    if (nuevaContrasena != null && nuevaContrasena.isNotEmpty) {
      setState(() {
        users[index]['contraseña'] = '*' * nuevaContrasena.length;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Contraseña cambiada')),
      );
    }
  }

  void _eliminarUsuario(int index) async {
    bool? confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Eliminar usuario'),
        content: Text('¿Estás seguro de eliminar este usuario?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Eliminar'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          ),
        ],
      ),
    );
    if (confirmar == true) {
      setState(() {
        users.removeAt(index);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Usuario eliminado')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Administrar Usuarios', style: CustomLabels.h1),
          SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Nombre')),
                DataColumn(label: Text('Rango')),
                DataColumn(label: Text('Correo')),
                DataColumn(label: Text('Contraseña')),
                DataColumn(label: Text('Acciones')),
              ],
              rows: List.generate(users.length, (index) {
                final user = users[index];
                return DataRow(
                  cells: [
                    DataCell(Text(user['nombre']!)),
                    DataCell(Text(user['rango']!)),
                    DataCell(Text(user['correo']!)),
                    DataCell(Text(user['contraseña']!)),
                    DataCell(Row(
                      children: [
                        ElevatedButton(
                          onPressed: () => _cambiarContrasena(index),
                          child: Text('Cambiar contraseña'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            textStyle: TextStyle(fontSize: 12),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => _eliminarUsuario(index),
                          child: Text('Eliminar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            textStyle: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    )),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}