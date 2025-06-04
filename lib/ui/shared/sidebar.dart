import 'package:e301_web/config/router/router.dart';
import 'package:e301_web/providers/sidemenu_provider.dart';
import 'package:e301_web/services/navigation_service.dart';
import 'package:e301_web/ui/shared/widgets/logo.dart';
import 'package:e301_web/ui/shared/widgets/menu_item.dart';
import 'package:e301_web/ui/shared/widgets/text_separator.dart';
import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  void navigateTo(String routeName) {
    NavigationService.navigateTo(routeName);
    SidemenuProvider.closeMenu();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: double.infinity,
      decoration: buildBoxDecoration(),
      child: ListView(
        physics: ClampingScrollPhysics(),
        children: [
          // Logo
          Logo(),
          SizedBox(height: 50),

          // Opciones principales
          TextSeparator(text: 'Menú principal'),
          MenuItem(
            text: 'Dashboard',
            icon: Icons.dashboard_outlined,
            onPressed: () => navigateTo(Flurorouter.dashboardRoute),
            isActive: false,
          ),
          MenuItem(
            text: 'Registros',
            icon: Icons.assignment_outlined, // Cambiado a un icono más representativo
            onPressed: () => navigateTo(Flurorouter.registrosAlumnosRoute),
          ),
          MenuItem(
            text: 'Análisis',
            icon: Icons.analytics_outlined, // Cambiado a un icono más representativo
            onPressed: () => navigateTo(Flurorouter.AnalisisSolicitudes),
          ),
          MenuItem(
            text: 'Usuarios',
            icon: Icons.people_alt_outlined,
            onPressed: () => navigateTo(Flurorouter.usersRoute),
          ),
          MenuItem(
            text: 'Formularios',
            icon: Icons.description_outlined, // Cambiado a un icono más representativo
            onPressed: () => navigateTo(Flurorouter.Formularioedit),
          ),
          MenuItem(
            text: 'Configuración',
            icon: Icons.settings_outlined,
            onPressed: () => navigateTo(Flurorouter.Configuracion),
          ),
          SizedBox(height: 30),

          // Salida
          TextSeparator(text: 'Salir'),
          MenuItem(
            text: 'Cerrar sesión',
            icon: Icons.exit_to_app_outlined,
            onPressed: () {
              // Aquí puedes agregar la lógica de logout
            },
          ),
        ],
      ),
    );
  }

  BoxDecoration buildBoxDecoration() => BoxDecoration(
    gradient: LinearGradient(colors: [Color.fromARGB(255, 206, 135, 14), Color.fromARGB(255, 206, 135, 14)]),
    boxShadow: [BoxShadow(color: const Color.fromARGB(255, 158, 105, 14), blurRadius: 10)],
  );
}
