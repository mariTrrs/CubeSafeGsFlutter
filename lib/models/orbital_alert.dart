  import 'package:cubesafe/models/satellite.dart';

class OrbitalAlert {
  final int id;
  final String satelliteName;
  final String objectName;
  final String estimatedTime;
  final double missDistanceKm;
  final double relativeVelocityKms;
  final RiskStatus riskLevel;
  final String recommendation;

  const OrbitalAlert({
    required this.id,
    required this.satelliteName,
    required this.objectName,
    required this.estimatedTime,
    required this.missDistanceKm,
    required this.relativeVelocityKms,
    required this.riskLevel,
    required this.recommendation,
  });
}