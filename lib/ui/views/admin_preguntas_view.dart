import 'package:e301_web/ui/views/agradecimiento_view.dart';
import 'package:flutter/material.dart';
import 'package:e301_web/ui/labels/custom_labels.dart';
import 'package:e301_web/ui/inputs/custom_inputs.dart';
import 'package:e301_web/ui/buttons/buttons_Jaguar.dart';
import 'package:e301_web/models/estudiante_form_model.dart';

class FormularioEstudianteBasico extends StatefulWidget {
  const FormularioEstudianteBasico({super.key});

  @override
  _FormularioEstudianteBasicoState createState() => _FormularioEstudianteBasicoState();
}

class _FormularioEstudianteBasicoState extends State<FormularioEstudianteBasico> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;
  late EstudianteFormModel formModel;
  int? idCarrera;

  final List<Map<String, dynamic>> carreras = [
    {'id': 1, 'nombre': 'Ingeniería en Sistemas'},
    {'id': 2, 'nombre': 'Ingeniería Industrial'},
    {'id': 3, 'nombre': 'Ingeniería Mecatrónica'},
    {'id': 4, 'nombre': 'Ingeniería Bioquímica'},
    {'id': 5, 'nombre': 'TICS'},
     {'id': 5, 'nombre': 'Ingeria Nanotecnologia'},
  
  ];

  @override
  void initState() {
    super.initState();
    formModel = EstudianteFormModel();

    // Información personal
    formModel.numeroControlController.text = 'S21041181';
    formModel.nombreController.text = 'Juan';
    formModel.apellidoPaternoController.text = 'Pérez';
    formModel.apellidoMaternoController.text = 'López';
    formModel.telefonoController.text = '9611234567';
    formModel.correoController.text = 'juan.perez@ejemplo.com';
    formModel.idCarrera = 1;

    // Dirección
    formModel.municipioController.text = 'Tuxtla Gutiérrez';
    formModel.coloniaController.text = 'Centro';
    formModel.calleController.text = 'Primera Norte';
    formModel.numeroController.text = '123';

    // Escolar
    formModel.promedioController.text = '92.5';
    formModel.materiaEnRepeticion = false;

    // Económica
    formModel.ingresosFamiliaresController.text = '8000';
    formModel.personasDependientesController.text = '4';
    formModel.ocupacionPadreController.text = 'Obrero';
    formModel.ocupacionMadreController.text = 'Ama de casa';
    formModel.recibeBeca = true;

    // Social
    formModel.integrantesFamiliaController.text = '5';
  }

  @override
  void dispose() {
    formModel.dispose();
    super.dispose();
  }

  void _guardarDatosPersonales() {
    formModel.idCarrera = idCarrera;
  }

  void _guardarDireccion() {
    // Ya está en los controladores, no necesitas extraerlos aquí
  }

  void _guardarDatosEscolares() {
    formModel.materiaEnRepeticion = formModel.materiaEnRepeticion;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Estudiante')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              if (_currentStep == 0) ...[
                Text('Información personal', style: CustomLabels.sectionTitle),
                const SizedBox(height: 20),
                Text('Número de Control', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.numeroControlController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: S21041181',
                    label: 'Número de Control',
                    icon: Icons.numbers,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese el número de control';
                    }
                    final regex = RegExp(r'^S\d{8}$');
                    if (!regex.hasMatch(value)) {
                      return 'El número de control debe iniciar con "S" seguido de 8 dígitos';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text('Nombre', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.nombreController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: Juan',
                    label: 'Nombre',
                    icon: Icons.person,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese el nombre';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text('Apellido Paterno', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.apellidoPaternoController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: Pérez',
                    label: 'Apellido Paterno',
                    icon: Icons.person_outline,
                  ),
                ),
                const SizedBox(height: 16),
                Text('Apellido Materno', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.apellidoMaternoController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: López',
                    label: 'Apellido Materno',
                    icon: Icons.person_outline,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese el apellido materno';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text('Teléfono', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.telefonoController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: 9611234567',
                    label: 'Teléfono',
                    icon: Icons.phone,
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese el número de teléfono';
                    }
                    final regex = RegExp(r'^\d{10}$');
                    if (!regex.hasMatch(value)) {
                      return 'El teléfono debe tener 10 dígitos';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text('Correo electrónico', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.correoController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: correo@ejemplo.com',
                    label: 'Correo electrónico',
                    icon: Icons.email,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese el correo electrónico';
                    }
                    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
                    if (!regex.hasMatch(value)) {
                      return 'Ingrese un correo electrónico válido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text('Carrera', style: CustomLabels.formLabel),
                DropdownButtonFormField<int>(
                  value: formModel.idCarrera,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Seleccione una carrera',
                    label: 'Carrera',
                    icon: Icons.school,
                  ),
                  items: carreras.map((carrera) {
                    return DropdownMenuItem<int>(
                      value: carrera['id'] as int,
                      child: Text(carrera['nombre'] as String),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      formModel.idCarrera = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Por favor seleccione una carrera';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Guardar',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _guardarDatosPersonales();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Datos guardados')),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Siguiente',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _guardarDatosPersonales();
                            setState(() {
                              _currentStep = 1;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ] else if (_currentStep == 1) ...[
                Text('Dirección', style: CustomLabels.sectionTitle),
                const SizedBox(height: 20),
                Text('Municipio', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.municipioController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ingrese el nombre del municipio',
                    label: 'Municipio',
                    icon: Icons.location_city,
                  ),
                  validator: (value) {
                    if (value != null && value.length > 255) {
                      return 'El municipio no puede exceder los 255 caracteres';
                    }
                    return null;
                  },
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),
                Text('Colonia', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.coloniaController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ingrese el nombre de la colonia',
                    label: 'Colonia',
                    icon: Icons.home_work,
                  ),
                  validator: (value) {
                    if (value != null && value.length > 255) {
                      return 'La colonia no puede exceder los 255 caracteres';
                    }
                    return null;
                  },
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),
                Text('Calle', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.calleController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ingrese el nombre de la calle',
                    label: 'Calle',
                    icon: Icons.streetview,
                  ),
                  validator: (value) {
                    if (value != null && value.length > 255) {
                      return 'La calle no puede exceder los 255 caracteres';
                    }
                    return null;
                  },
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),
                Text('Número', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.numeroController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ingrese el número exterior',
                    label: 'Número',
                    icon: Icons.confirmation_number,
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final numero = int.tryParse(value);
                      if (numero == null) {
                        return 'Por favor ingrese un número válido';
                      }
                      if (numero < 0) {
                        return 'El número no puede ser negativo';
                      }
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Volver',
                        onPressed: () {
                          setState(() {
                            _currentStep = 0;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Guardar',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _guardarDireccion();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Dirección guardada')),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Siguiente',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _guardarDireccion();
                            setState(() {
                              _currentStep = 2;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ] else if (_currentStep == 2) ...[
                Text('Información escolar', style: CustomLabels.sectionTitle),
                const SizedBox(height: 20),
                Text('Promedio', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.promedioController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ingrese un valor entre 0 y 100 con hasta 2 decimales',
                    label: 'Promedio',
                    icon: Icons.grade,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese el promedio';
                    }
                    final promedio = double.tryParse(value);
                    if (promedio == null) {
                      return 'Ingrese un número válido';
                    }
                    if (promedio < 0 || promedio > 100) {
                      return 'El promedio debe estar entre 0 y 100';
                    }
                    if (value.contains('.') && value.split('.')[1].length > 2) {
                      return 'Máximo 2 decimales permitidos';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SwitchListTile(
                  title: Text('¿Tiene materias en repetición?', style: CustomLabels.formLabel),
                  value: formModel.materiaEnRepeticion,
                  onChanged: (bool value) {
                    setState(() {
                      formModel.materiaEnRepeticion = value;
                    });
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Volver',
                        onPressed: () {
                          setState(() {
                            _currentStep = 1;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Siguiente',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _guardarDatosEscolares();
                            setState(() {
                              _currentStep = 3;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ] else if (_currentStep == 3) ...[
                Text('Información económica', style: CustomLabels.sectionTitle),
                const SizedBox(height: 20),

                Text('Ingresos familiares mensuales (MXN)', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.ingresosFamiliaresController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: 8000',
                    label: 'Ingresos familiares',
                    icon: Icons.attach_money,
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese los ingresos familiares';
                    }
                    final ingresos = double.tryParse(value);
                    if (ingresos == null || ingresos < 0) {
                      return 'Ingrese una cantidad válida';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                Text('Personas dependientes del ingreso', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.personasDependientesController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: 4',
                    label: 'Personas dependientes',
                    icon: Icons.group,
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese el número de personas dependientes';
                    }
                    final personas = int.tryParse(value);
                    if (personas == null || personas < 1) {
                      return 'Ingrese un número válido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                Text('Ocupación del padre', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.ocupacionPadreController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: Obrero',
                    label: 'Ocupación del padre',
                    icon: Icons.work,
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),

                Text('Ocupación de la madre', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.ocupacionMadreController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ejemplo: Ama de casa',
                    label: 'Ocupación de la madre',
                    icon: Icons.work_outline,
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),

                SwitchListTile(
                  title: Text('¿Recibe alguna beca?', style: CustomLabels.formLabel),
                  value: formModel.recibeBeca,
                  onChanged: (value) {
                    setState(() {
                      formModel.recibeBeca = value;
                    });
                  },
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Ariiba',
                        onPressed: () {
                          setState(() {
                            _currentStep = 2;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Siguiente',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // Aquí puedes procesar formModel
                            setState(() {
                              _currentStep = 4;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ] else if (_currentStep == 4) ...[
                Text('Aspecto social', style: CustomLabels.sectionTitle),
                const SizedBox(height: 20),
                Text('Número de Integrantes de la Familia', style: CustomLabels.formLabel),
                TextFormField(
                  controller: formModel.integrantesFamiliaController,
                  decoration: CustomInputs.jaguarInputDecoration(
                    hint: 'Ingrese el número total de integrantes',
                    label: 'Integrantes de la familia',
                    icon: Icons.people,
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final integrantes = int.tryParse(value);
                      if (integrantes == null) {
                        return 'Ingrese un número válido';
                      }
                      if (integrantes <= 0) {
                        return 'El número debe ser mayor a 0';
                      }
                      if (integrantes > 50) {
                        return 'El número parece ser muy alto';
                      }
                    }
                    return null; // Campo opcional
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Volver',
                        onPressed: () {
                          setState(() {
                            _currentStep = 3;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ButtonsJaguar(
                        text: 'Finalizar',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AgradecimientoView()),
    );
  }
                        },
                      ),
                    ),
                  ],
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
