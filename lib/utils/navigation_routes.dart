import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:post_app/features/auth/presentation/view/log_in_view.dart';
import 'package:post_app/features/auth/presentation/view/splash_view.dart';
import 'package:post_app/features/dashboard/presentation/view/dashboard/bottom_bar_view.dart';

class Routes {
  static const String kSplashView = "kSplashView";
  static const String kLogInView = "kLogInView";
  static const String kDashboardView = "kDashboardView";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.kSplashView:
        return PageTransition(
          child: SplashView(),
          type: PageTransitionType.fade,
        );
      case Routes.kLogInView:
        return PageTransition(
          child: LogInView(),
          type: PageTransitionType.fade,
        );
      case Routes.kDashboardView:
        return PageTransition(
          child: DashboardView(),
          type: PageTransitionType.fade,
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Invalid Route"))),
        );
    }
  }
}
