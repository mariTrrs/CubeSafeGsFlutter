enum RiskStatus { safe, attention, critical }

class Satellite {
  final int id;
  final String name;
  final String missionType;
  final String operator;
  final double altitudeKm;
  final double velocityKms;
  final RiskStatus riskStatus;
  final String tleLine1;
  final String tleLine2;
  final String nextRiskWindow;
  final int nearbyObjects;
  final String recommendation;

  const Satellite({
    required this.id,
    required this.name,
    required this.missionType,
    required this.operator,
    required this.altitudeKm,
    required this.velocityKms,
    required this.riskStatus,
    required this.tleLine1,
    required this.tleLine2,
    required this.nextRiskWindow,
    required this.nearbyObjects,
    required this.recommendation,
  });
}