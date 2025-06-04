import 'package:e301_web/config/handlers/admin_handlers.dart';
import 'package:e301_web/providers/auth_provider.dart';
import 'package:e301_web/ui/views/admin_preguntas_view.dart';
import 'package:e301_web/ui/views/analisis_solicitudes_view.dart';
import 'package:e301_web/ui/views/dashboard_view.dart';
import 'package:e301_web/ui/views/icons_view.dart';
import 'package:e301_web/ui/views/login_view.dart';
import 'package:e301_web/ui/views/registros_alumnos_view.dart';
import 'package:e301_web/ui/views/settings_view.dart';
import 'package:e301_web/ui/views/users_view.dart';
import 'package:fluro/fluro.dart';
import 'package:provider/provider.dart';

class DashboardHandlers {
  static Handler dashboard = Handler(
    handlerFunc: (context, params) {
      final authProvider = Provider.of<AuthProvider>(context!);
      
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return DashboardView();
      } else {
        return LoginView();
      }
    },
  );

  static Handler icons = Handler(
    handlerFunc: (context, params) {
      final authProvider = Provider.of<AuthProvider>(context!);

      if (authProvider.authStatus == AuthStatus.authenticated) {
        return IconsView();
      } else {
        return LoginView();
      }
    },
  );
  static Handler registrosAlumnos = Handler(
    handlerFunc: (context, params) {
      final authProvider = Provider.of<AuthProvider>(context!);

      if (authProvider.authStatus == AuthStatus.authenticated) {
        return RegistrosAlumnosView(); // Replace with actual view for registros alumnos
      } else {
        return LoginView();
      }
    },
  );
  static Handler users = Handler(
    handlerFunc: (context, params) {
      final authProvider = Provider.of<AuthProvider>(context!);

      if (authProvider.authStatus == AuthStatus.authenticated) {
        return UsersView(); // Replace with actual view for users
      } else {
        return LoginView();
      }
    },
  );
  static Handler analisisSolicitudes = Handler(
    handlerFunc: (context, params) {
      final authProvider = Provider.of<AuthProvider>(context!);

      if (authProvider.authStatus == AuthStatus.authenticated) {
        return AnalisisSolicitudesView(); // Replace with actual view for analisis solicitudes
      } else {
        return LoginView();
      }
    },
  );
  static Handler configuracion = Handler(
    handlerFunc: (context, params) {
      final authProvider = Provider.of<AuthProvider>(context!);

      if (authProvider.authStatus == AuthStatus.authenticated) {
        return SettingsView(); // Replace with actual view for configuracion
      } else {
        return LoginView();
      }
    },
  );
  static Handler formularioEdit = Handler(
    handlerFunc: (context, params) {
      final authProvider = Provider.of<AuthProvider>(context!);

      if (authProvider.authStatus == AuthStatus.authenticated) {
        // Replace with actual view for formulario edit
        return FormularioEstudianteBasico(); 
      } else {
        return LoginView();
      }
    },
  );
}
