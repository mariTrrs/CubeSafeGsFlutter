import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/screens/alerts_screen.dart';
import 'package:cubesafe/screens/dashboard_screen.dart';
import 'package:cubesafe/screens/maneuver_planner_screen.dart';
import 'package:cubesafe/screens/onboarding_screen.dart';
import 'package:cubesafe/screens/risk_simulator_screen.dart';
import 'package:cubesafe/screens/satellite_detail_screen.dart';
import 'package:cubesafe/screens/satellites_screen.dart';
import 'package:cubesafe/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'app_routes.dart';

class AppNavigation {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (context) => SplashScreen(
            onComplete: () => Navigator.pushReplacementNamed(
              context, AppRoutes.onboarding),
          ),
        );

      case AppRoutes.onboarding:
        return MaterialPageRoute(
          builder: (context) => OnboardingScreen(
            onComplete: () => Navigator.pushReplacementNamed(
              context, AppRoutes.dashboard),
          ),
        );

      case AppRoutes.dashboard:
        return MaterialPageRoute(
          builder: (context) => DashboardScreen(
            onSatellitesClick: () =>
                Navigator.pushNamed(context, AppRoutes.satellites),
            onRiskSimulatorClick: () =>
                Navigator.pushNamed(context, AppRoutes.riskSimulator),
            onAlertsClick: () =>
                Navigator.pushNamed(context, AppRoutes.alerts),
          ),
        );

      case AppRoutes.satellites:
        return MaterialPageRoute(
          builder: (context) => SatellitesScreen(
            onBackClick: () => Navigator.pop(context), // adiciona isso
            onSatelliteClick: (satellite) => Navigator.pushNamed(
              context,
              AppRoutes.satelliteDetail,
              arguments: satellite,
            ),
          ),
        );

      case AppRoutes.satelliteDetail:
        final satellite = settings.arguments as Satellite;
        return MaterialPageRoute(
          builder: (context) => SatelliteDetailScreen(
            satellite: satellite,
            onSimulateRiskClick: () =>
                Navigator.pushNamed(context, AppRoutes.riskSimulator),
            onPlanManeuverClick: () =>
                Navigator.pushNamed(context, AppRoutes.maneuverPlanner,
                    arguments: satellite),
            onBackClick: () => Navigator.pop(context),
          ),
        );

      case AppRoutes.riskSimulator:
        return MaterialPageRoute(
          builder: (context) => RiskSimulatorScreen(
            onBackClick: () => Navigator.pop(context),
          ),
        );

      case AppRoutes.alerts:
        return MaterialPageRoute(
          builder: (context) => AlertsScreen(
            onManeuverClick: (alert) => Navigator.pushNamed(
              context,
              AppRoutes.maneuverPlanner,
              arguments: alert,
            ),
            onBackClick: () => Navigator.pop(context),
          ),
        );

      case AppRoutes.maneuverPlanner:
        return MaterialPageRoute(
          builder: (context) => ManeuverPlannerScreen(
            onBackClick: () => Navigator.pop(context),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Rota não encontrada')),
          ),
        );
    }
  }
}