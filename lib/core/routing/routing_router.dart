import 'package:flutter/material.dart';
import 'package:linky_app/features/auth/sign_in/ui/sign_in_screen.dart';
import 'package:linky_app/features/auth/sign_up/ui/sign_up_screen.dart';
import 'package:linky_app/features/splash/ui/splash_screen.dart';
import 'routing_names.dart';

class RoutingRouter {
  RoutingRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final RoutingNames? routeName = _getRouteName(settings.name);

    switch (routeName) {
      case RoutingNames.splash:
        return _materialRoute(
          const SplashScreen(),
        ); // تأكد من وجود هذه الـ Widget

      case RoutingNames.onboarding:
      // return _materialRoute(const OnboardingScreen());

      case RoutingNames.signIn:
        return _materialRoute(
          const SignInScreen(),
        ); // الصفحة التي صممناها سوياً

      case RoutingNames.signUp:
        return _materialRoute(SignUpScreen());

      case RoutingNames.home:
      // return _materialRoute(const HomeScreen());

      case RoutingNames.chat:
      // return _materialRoute(const ChatScreen());

      default:
        return _materialRoute(
          Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }

  static RoutingNames? _getRouteName(String? name) {
    try {
      return RoutingNames.values.firstWhere((e) => e.route == name);
    } catch (e) {
      return null;
    }
  }

  static Route<dynamic> _materialRoute(Widget view) {
    return MaterialPageRoute(builder: (_) => view);
  }
}
