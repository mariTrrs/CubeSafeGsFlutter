import 'package:cubesafe/models/satellite.dart';

class ManeuverPlan {
  final String satelliteName;
  final RiskStatus currentRisk;
  final String objectName;
  final double currentMissDistanceKm;
  final double suggestedDeltaV;
  final double fuelConsumptionPercent;
  final double newMissDistanceKm;
  final RiskStatus newRisk;
  final String recommendation;

  const ManeuverPlan({
    required this.satelliteName,
    required this.currentRisk,
    required this.objectName,
    required this.currentMissDistanceKm,
    required this.suggestedDeltaV,
    required this.fuelConsumptionPercent,
    required this.newMissDistanceKm,
    required this.newRisk,
    required this.recommendation,
  });
}