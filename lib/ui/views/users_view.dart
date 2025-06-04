import 'package:e301_web/ui/buttons/buttons_Jaguar.dart';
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

  Future<Map<String, String>?> showCrearUsuarioDialog(BuildContext context) {
    String nombre = '';
    String rango = '';
    String correo = '';
    String contrasena = '';

    return showDialog<Map<String, String>>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Nuevo usuario'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Nombre'),
              onChanged: (v) => nombre = v,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Rango'),
              onChanged: (v) => rango = v,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Correo'),
              onChanged: (v) => correo = v,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Contraseña'),
              obscureText: true,
              onChanged: (v) => contrasena = v,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nombre.isNotEmpty &&
                  rango.isNotEmpty &&
                  correo.isNotEmpty &&
                  contrasena.isNotEmpty) {
                Navigator.pop(context, {
                  'nombre': nombre,
                  'rango': rango,
                  'correo': correo,
                  'contraseña': '*' * contrasena.length,
                });
              }
            },
            child: Text('Crear'),
          ),
        ],
      ),
    );
  }

  Future<Map<String, String>?> showEditarUsuarioDialog(
      BuildContext context, String nombre, String rango, String correo) {
    String nuevoNombre = nombre;
    String nuevoRango = rango;
    String nuevoCorreo = correo;

    return showDialog<Map<String, String>>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Editar usuario'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Nombre'),
              controller: TextEditingController(text: nombre),
              onChanged: (v) => nuevoNombre = v,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Rango'),
              controller: TextEditingController(text: rango),
              onChanged: (v) => nuevoRango = v,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Correo'),
              controller: TextEditingController(text: correo),
              onChanged: (v) => nuevoCorreo = v,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, {
                'nombre': nuevoNombre,
                'rango': nuevoRango,
                'correo': nuevoCorreo,
              });
            },
            child: Text('Guardar'),
          ),
        ],
      ),
    );
  }

  Future<String?> showCambiarContrasenaDialog(BuildContext context) {
    String nuevaContrasena = '';

    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Cambiar contraseña'),
          content: TextField(
            obscureText: true,
            decoration: InputDecoration(labelText: 'Nueva contraseña'),
            onChanged: (value) => nuevaContrasena = value,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, null),
              child: Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, nuevaContrasena),
              child: Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  Future<bool?> showEliminarUsuarioDialog(BuildContext context) {
    return showDialog<bool>(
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
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Administrar Usuarios', style: CustomLabels.h1),
              Spacer(),
              ButtonsJaguar(
                text: 'Crear nuevo usuario',
                onPressed: () async {
                  // Para crear usuario:
                  final nuevo = await showCrearUsuarioDialog(context);
                  if (nuevo != null) {
                    setState(() {
                      users.add({
                        'nombre': nuevo['nombre']!,
                        'rango': nuevo['rango']!,
                        'correo': nuevo['correo']!,
                        'contraseña': '*' * nuevo['contraseña']!.length,
                      });
                    });
                  }
                },
              ),
            ],
          ),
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
                          onPressed: () async {
                            // Para cambiar contraseña:
                            final nueva = await showCambiarContrasenaDialog(context);
                            if (nueva != null && nueva.isNotEmpty) {
                              setState(() {
                                users[index]['contraseña'] = '*' * nueva.length;
                              });
                            }
                          },
                          child: Text('Cambiar contraseña'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            textStyle: TextStyle(fontSize: 12),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () async {
                            // Para editar usuario:
                            final editado = await showEditarUsuarioDialog(
                                context, user['nombre']!, user['rango']!, user['correo']!);
                            if (editado != null) {
                              setState(() {
                                users[index]['nombre'] = editado['nombre']!;
                                users[index]['rango'] = editado['rango']!;
                                users[index]['correo'] = editado['correo']!;
                              });
                            }
                          },
                          child: Text('Editar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            textStyle: TextStyle(fontSize: 12),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () async {
                            // Para eliminar usuario:
                            final confirmar = await showEliminarUsuarioDialog(context);
                            if (confirmar == true) {
                              setState(() {
                                users.removeAt(index);
                              });
                            }
                          },
                          child: Text('Eliminar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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