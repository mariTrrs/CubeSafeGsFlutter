import 'package:cubesafe/models/satellite.dart';
import 'package:flutter/material.dart';

class RiskStatusChip extends StatelessWidget {
  final RiskStatus status;

  const RiskStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        _label(),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      backgroundColor: _color(),
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  String _label() {
    switch (status) {
      case RiskStatus.safe: return 'Seguro';
      case RiskStatus.attention: return 'Atenção';
      case RiskStatus.critical: return 'Crítico';
    }
  }

  Color _color() {
    switch (status) {
      case RiskStatus.safe: return Colors.green;
      case RiskStatus.attention: return Colors.orange;
      case RiskStatus.critical: return Colors.red;
    }
  }
}