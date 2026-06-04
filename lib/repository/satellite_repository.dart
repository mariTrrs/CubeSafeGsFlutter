import 'package:cubesafe/models/satellite.dart';

const _cubesafe01 = Satellite(
  id: 1,
  name: 'CubeSafe-01',
  missionType: 'Monitoramento ambiental',
  operator: 'FIAP Space Lab',
  altitudeKm: 520,
  velocityKms: 7.6,
  riskStatus: RiskStatus.attention,
  tleLine1: '1 99999U 26001A   26148.50000000  .00002182  00000-0  10270-3 0  9991',
  tleLine2: '2 99999  97.4100 120.2500 0012300  88.1000 272.3000 15.21000000 12345',
  nextRiskWindow: '30/05/2026 às 14:10',
  nearbyObjects: 4,
  recommendation: 'Monitorar nova atualização orbital.',
);

const _eduSatBR = Satellite(
  id: 2,
  name: 'EduSat-BR',
  missionType: 'Pesquisa acadêmica',
  operator: 'FIAP Space Lab',
  altitudeKm: 410,
  velocityKms: 7.8,
  riskStatus: RiskStatus.safe,
  tleLine1: '1 88888U 26002A   26148.30000000  .00001321  00000-0  81234-4 0  9992',
  tleLine2: '2 88888  97.4100 120.2500 0012300  88.1000 272.3000 15.21000000 12346',
  nextRiskWindow: '31/05/2026 às 02:30',
  nearbyObjects: 1,
  recommendation: 'Nenhuma ação necessária.',
);

const _agroCube = Satellite(
  id: 3,
  name: 'AgroCube',
  missionType: 'Agronegócio',
  operator: 'FIAP Space Lab',
  altitudeKm: 610,
  velocityKms: 7.4,
  riskStatus: RiskStatus.critical,
  tleLine1: '1 77777U 26003A   26148.10000000  .00003112  00000-0  15200-3 0  9993',
  tleLine2: '2 77777  97.4100 120.2500 0012300  88.1000 272.3000 15.21000000 12347',
  nextRiskWindow: '29/05/2026 às 08:40',
  nearbyObjects: 7,
  recommendation: 'Executar análise de manobra de evasão.',
);

List<Satellite> getAllSatellites() {
  return const [_cubesafe01, _eduSatBR, _agroCube];
}

List<Satellite> getSatellitesByRisk(RiskStatus status) {
  return getAllSatellites()
      .where((s) => s.riskStatus == status)
      .toList();
}