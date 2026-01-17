import 'package:flutter/material.dart';
import 'package:hungery/core/root/root.dart';
import 'package:hungery/core/routes/app_routes.dart';
import 'package:hungery/features/auth/ui/login_screen.dart';
import 'package:hungery/features/auth/ui/sign_up_screen.dart';
import 'package:hungery/features/home/ui/home_screen.dart';
import 'package:hungery/features/splash.dart';


class Routes {
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoute.splashscreen:
        return MaterialPageRoute(builder: (_) => Splash());
      case AppRoute.homescreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      case AppRoute.loginscreen:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case AppRoute.signupscreen:
        return MaterialPageRoute(builder: (_) => SignUpScreen());

      case AppRoute.root:
        return MaterialPageRoute(builder: (_) => Root());
     
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
