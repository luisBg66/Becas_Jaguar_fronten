import 'package:flutter/material.dart';

class EstudianteFormModel {
  // Sección personal
  late TextEditingController numeroControlController;
  late TextEditingController nombreController;
  late TextEditingController apellidoPaternoController;
  late TextEditingController apellidoMaternoController;
  int? idCarrera;

  // Sección dirección
  late TextEditingController municipioController;
  late TextEditingController coloniaController;
  late TextEditingController calleController;
  late TextEditingController numeroController;

  // Sección escolar
  late TextEditingController correoController;
  late TextEditingController promedioController;
  bool materiaEnRepeticion = false;

  // Sección económica
  late TextEditingController ingresosFamiliaresController;
  late TextEditingController personasDependientesController;
  late TextEditingController ocupacionPadreController;
  late TextEditingController ocupacionMadreController;
  bool recibeBeca = false;

  // Sección adicional
  late TextEditingController integrantesFamiliaController;
  late TextEditingController telefonoController;

  // Constructor
  EstudianteFormModel() {
    numeroControlController = TextEditingController();
    nombreController = TextEditingController();
    apellidoPaternoController = TextEditingController();
    apellidoMaternoController = TextEditingController();
    municipioController = TextEditingController();
    coloniaController = TextEditingController();
    calleController = TextEditingController();
    numeroController = TextEditingController();
    correoController = TextEditingController();
    promedioController = TextEditingController();
    ingresosFamiliaresController = TextEditingController();
    personasDependientesController = TextEditingController();
    ocupacionPadreController = TextEditingController();
    ocupacionMadreController = TextEditingController();
    integrantesFamiliaController = TextEditingController();
    telefonoController = TextEditingController();
  }

  // Limpieza de controladores
  void dispose() {
    numeroControlController.dispose();
    nombreController.dispose();
    apellidoPaternoController.dispose();
    apellidoMaternoController.dispose();
    municipioController.dispose();
    coloniaController.dispose();
    calleController.dispose();
    numeroController.dispose();
    correoController.dispose();
    promedioController.dispose();
    ingresosFamiliaresController.dispose();
    personasDependientesController.dispose();
    ocupacionPadreController.dispose();
    ocupacionMadreController.dispose();
    integrantesFamiliaController.dispose();
    telefonoController.dispose();
  }
}