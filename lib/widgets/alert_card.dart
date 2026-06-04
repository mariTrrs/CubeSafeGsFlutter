import 'package:cubesafe/models/orbital_alert.dart';
import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/widgets/risk_status_chip.dart';
import 'package:flutter/material.dart';


class AlertCard extends StatelessWidget {
  final OrbitalAlert alert;
  final Function(OrbitalAlert)? onManeuverClick;

  const AlertCard({
    super.key,
    required this.alert,
    this.onManeuverClick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(alert.satelliteName,
                      style: Theme.of(context).textTheme.titleMedium),
                  RiskStatusChip(status: alert.riskLevel),
                ],
              ),
              const SizedBox(height: 8),
              Text('Objeto: ${alert.objectName}'),
              Text('Distância: ${alert.missDistanceKm} km'),
              Text('Horário: ${alert.estimatedTime}'),
              Text('Recomendação: ${alert.recommendation}'),
              if (alert.riskLevel == RiskStatus.critical &&
                  onManeuverClick != null) ...[
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => onManeuverClick!(alert),
                    child: const Text('Planejar manobra'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}