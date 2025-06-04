import 'package:e301_web/config/handlers/admin_handlers.dart';
import 'package:e301_web/config/handlers/dashboard_handlers.dart';
import 'package:e301_web/config/handlers/no_page_found_handlers.dart';
import 'package:e301_web/ui/views/register_view.dart';
import 'package:fluro/fluro.dart';

class Flurorouter {
  static final FluroRouter router = FluroRouter();

  static String rootRoute = '/';

  //auth router
  static String loginRoute = 'auth/login';
  static String registerRoute = 'auth/register';

  //dashboard router
  static String dashboardRoute = '/dashboard';
  static String iconsRoute = '/dashboard/icons';
  static String registrosAlumnosRoute = '/dashboard/registros-alumnos';
  static String usersRoute = '/dashboard/users'; 
  static String AnalisisSolicitudes='/dashboard/analisis-solicitudes';
  static String Configuracion='/dashboard/configuracion';
  static String Formularioedit='/dashboard/formulario-edit';

  static void configureRouters() {
    router.define(
      rootRoute,
      handler: AdminHandlers.login,
      transitionType: TransitionType.none,
    );
    router.define(
      loginRoute,
      handler: AdminHandlers.login,
      transitionType: TransitionType.none,
    );
    router.define(
      registerRoute,
      handler: AdminHandlers.register,
      transitionType: TransitionType.none,
    );

    //Dashboard
    router.define(
      dashboardRoute,
      handler: DashboardHandlers.dashboard,
      transitionType: TransitionType.none,
    );
    router.define(
      iconsRoute,
      handler: DashboardHandlers.icons,
      transitionType: TransitionType.none,
    );

    //Registros Alumnos
    router.define(
      registrosAlumnosRoute,
      handler: DashboardHandlers.registrosAlumnos,
      transitionType: TransitionType.none,
    );
    //Users
    router.define(
      usersRoute,
      handler: DashboardHandlers.users,
      transitionType: TransitionType.none,
    );
    router.define(
    AnalisisSolicitudes,
      handler: DashboardHandlers.analisisSolicitudes,
      transitionType: TransitionType.none,
    );
    router.define(
      Configuracion,
      handler: DashboardHandlers.configuracion,
      transitionType: TransitionType.none,
    );
    router.define(
      Formularioedit,
      handler: DashboardHandlers.formularioEdit,
      transitionType: TransitionType.none,
    );
    //404
    router.notFoundHandler = NoPageFoundHandlers.noPageFound;
  }
}
