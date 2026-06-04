import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/widgets/cubesafe_app_bar.dart';
import 'package:cubesafe/widgets/info_card.dart';
import 'package:cubesafe/widgets/risk_status_chip.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onSatellitesClick;
  final VoidCallback onRiskSimulatorClick;
  final VoidCallback onAlertsClick;

  const DashboardScreen({
    super.key,
    required this.onSatellitesClick,
    required this.onRiskSimulatorClick,
    required this.onAlertsClick,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CubeSafeAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Missão ativa',
                        style: Theme.of(context).textTheme.labelSmall),
                    Text('Monitoramento ambiental',
                        style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text('CubeSafe-01  ',
                    style: Theme.of(context).textTheme.titleMedium),
                RiskStatusChip(status: RiskStatus.attention),
              ],
            ),
            const SizedBox(height: 16),
            InfoCard(
                label: 'Altitude',
                value: '520 km',
                icon: Icons.height),
            InfoCard(
                label: 'Velocidade',
                value: '7.6 km/s',
                icon: Icons.speed),
            InfoCard(
                label: 'Objetos próximos',
                value: '4',
                icon: Icons.radar),
            InfoCard(
                label: 'Próximo risco',
                value: 'Aproximação em 36h',
                icon: Icons.schedule),
            InfoCard(
                label: 'Última atualização',
                value: '28/05/2026 20:15',
                icon: Icons.update),
            const SizedBox(height: 24),
            Text('Ações rápidas',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onSatellitesClick,
                icon: const Icon(Icons.satellite_alt),
                label: const Text('Ver satélites'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onRiskSimulatorClick,
                icon: const Icon(Icons.science),
                label: const Text('Simular risco'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onAlertsClick,
                icon: const Icon(Icons.notifications),
                label: const Text('Ver alertas'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}