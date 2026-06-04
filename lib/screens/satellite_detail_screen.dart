import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/widgets/cubesafe_app_bar.dart';
import 'package:cubesafe/widgets/risk_status_chip.dart';
import 'package:flutter/material.dart';


class SatelliteDetailScreen extends StatelessWidget {
  final Satellite satellite;
  final VoidCallback onSimulateRiskClick;
  final VoidCallback onPlanManeuverClick;
  final VoidCallback onBackClick;

  const SatelliteDetailScreen({
    super.key,
    required this.satellite,
    required this.onSimulateRiskClick,
    required this.onPlanManeuverClick,
    required this.onBackClick,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CubeSafeAppBar(
        showBackButton: true,
        onBackClick: onBackClick,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(satellite.name,
                    style: Theme.of(context).textTheme.headlineSmall),
                RiskStatusChip(status: satellite.riskStatus),
              ],
            ),
            const SizedBox(height: 16),
            _DetailItem(label: 'Missão', value: satellite.missionType),
            _DetailItem(label: 'Operador', value: satellite.operator),
            _DetailItem(
                label: 'Altitude', value: '${satellite.altitudeKm} km'),
            _DetailItem(
                label: 'Velocidade', value: '${satellite.velocityKms} km/s'),
            _DetailItem(
                label: 'Objetos próximos',
                value: '${satellite.nearbyObjects}'),
            _DetailItem(
                label: 'Próxima janela de risco',
                value: satellite.nextRiskWindow),
            const Divider(height: 32),
            Text('TLE',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(satellite.tleLine1,
                      style: const TextStyle(
                          fontFamily: 'monospace', fontSize: 12)),
                  Text(satellite.tleLine2,
                      style: const TextStyle(
                          fontFamily: 'monospace', fontSize: 12)),
                ],
              ),
            ),
            const Divider(height: 32),
            Text('Recomendação',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(satellite.recommendation,
                style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onSimulateRiskClick,
                child: const Text('Simular risco'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: onPlanManeuverClick,
                child: const Text('Planejar manobra'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final String label;
  final String value;
  const _DetailItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey)),
          Text(value, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}