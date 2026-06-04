import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/widgets/risk_status_chip.dart';
import 'package:flutter/material.dart';

class SatelliteCard extends StatelessWidget {
  final Satellite satellite;
  final Function(Satellite) onClick;

  const SatelliteCard({
    super.key,
    required this.satellite,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: ListTile(
          onTap: () => onClick(satellite),
          title: Text(satellite.name,
              style: Theme.of(context).textTheme.titleMedium),
          subtitle: Text('${satellite.missionType} • ${satellite.altitudeKm} km'),
          trailing: RiskStatusChip(status: satellite.riskStatus),
        ),
      ),
    );
  }
}