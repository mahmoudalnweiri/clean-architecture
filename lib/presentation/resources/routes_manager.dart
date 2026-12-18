import 'package:clean_archiricture_app/app/dependency_injection.dart';
import 'package:clean_archiricture_app/presentation/features/forget_password/forget_password_screen.dart';
import 'package:clean_archiricture_app/presentation/features/login/view/login_screen.dart';
import 'package:clean_archiricture_app/presentation/features/main/main_screen.dart';
import 'package:clean_archiricture_app/presentation/features/onboarding/view/onboarding_screen.dart';
import 'package:clean_archiricture_app/presentation/features/register/register_screen.dart';
import 'package:clean_archiricture_app/presentation/features/sotre_details/store_details_screen.dart';
import 'package:clean_archiricture_app/presentation/features/splash/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

class Routes {
  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String forgetPasswordRoute = '/forgetPassword';
  static const String mainRoute = '/main';
  static const String storeDetailsRoute = '/storeDetails';
}

class RouteGenerator {
  static Route<dynamic>? getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case Routes.onboardingRoute:
        return MaterialPageRoute(builder: (_) => OnboardingScreen());

      case Routes.loginRoute:
        configureLoginModule();
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case Routes.registerRoute:
        return MaterialPageRoute(builder: (_) => RegisterScreen());

      case Routes.forgetPasswordRoute:
        return MaterialPageRoute(builder: (_) => ForgetPasswordScreen());

      case Routes.mainRoute:
        return MaterialPageRoute(builder: (_) => MainScreen());

      case Routes.storeDetailsRoute:
        return MaterialPageRoute(builder: (_) => StoreDetailsScreen());

      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(body: Center(child: Text('No Route Founded'))),
    );
  }
}
