import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/widgets/cubesafe_app_bar.dart';
import 'package:cubesafe/widgets/risk_status_chip.dart';
import 'package:flutter/material.dart';

class ManeuverPlannerScreen extends StatefulWidget {
  final VoidCallback onBackClick;
  const ManeuverPlannerScreen({super.key, required this.onBackClick});

  @override
  State<ManeuverPlannerScreen> createState() =>
      _ManeuverPlannerScreenState();
}

class _ManeuverPlannerScreenState extends State<ManeuverPlannerScreen> {
  bool _maneuverCalculated = false;

  void _calculateManeuver() {
    setState(() => _maneuverCalculated = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CubeSafeAppBar(
        showBackButton: true,
        onBackClick: widget.onBackClick,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Situação atual',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Satélite: AgroCube'),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Text('Status: '),
                        RiskStatusChip(status: RiskStatus.critical),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text('Objeto: DEBRIS-2026-041A'),
                    const Text('Distância mínima prevista: 1.8 km'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _maneuverCalculated ? null : _calculateManeuver,
                child: const Text('Calcular manobra de evasão'),
              ),
            ),
            if (_maneuverCalculated) ...[
              const SizedBox(height: 24),
              const Divider(),
              Text('Resultado da manobra',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Alteração sugerida: 0.12 m/s'),
                      const Text('Consumo estimado: 2.4% do combustível'),
                      const Text('Nova distância estimada: 12.6 km'),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Text('Novo risco: '),
                          RiskStatusChip(status: RiskStatus.safe),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Recomendação: Aplicar pequeno ajuste de velocidade na próxima janela orbital.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}