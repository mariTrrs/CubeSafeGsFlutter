
import 'package:cubesafe/models/orbital_alert.dart';
import 'package:cubesafe/models/satellite.dart';

List<OrbitalAlert> getAllAlerts() {
  return const [
    OrbitalAlert(
      id: 1,
      satelliteName: 'AgroCube',
      objectName: 'DEBRIS-2026-041A',
      estimatedTime: '29/05/2026 08:40',
      missDistanceKm: 1.8,
      relativeVelocityKms: 12.4,
      riskLevel: RiskStatus.critical,
      recommendation: 'Calcular manobra de evasão.',
    ),
    OrbitalAlert(
      id: 2,
      satelliteName: 'CubeSafe-01',
      objectName: 'ROCKET-BODY-1182',
      estimatedTime: '30/05/2026 14:10',
      missDistanceKm: 4.8,
      relativeVelocityKms: 9.1,
      riskLevel: RiskStatus.attention,
      recommendation: 'Monitorar nova atualização orbital.',
    ),
    OrbitalAlert(
      id: 3,
      satelliteName: 'EduSat-BR',
      objectName: 'DEBRIS-LEO-3301',
      estimatedTime: '31/05/2026 02:30',
      missDistanceKm: 18.5,
      relativeVelocityKms: 6.8,
      riskLevel: RiskStatus.safe,
      recommendation: 'Nenhuma ação necessária.',
    ),
  ];
}

List<OrbitalAlert> getAlertsByRisk(RiskStatus status) {
  return getAllAlerts()
      .where((a) => a.riskLevel == status)
      .toList();
}