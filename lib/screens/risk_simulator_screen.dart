import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/widgets/cubesafe_app_bar.dart';
import 'package:cubesafe/widgets/risk_status_chip.dart';
import 'package:flutter/material.dart';

class RiskSimulatorScreen extends StatefulWidget {
  final VoidCallback onBackClick;
  const RiskSimulatorScreen({super.key, required this.onBackClick});

  @override
  State<RiskSimulatorScreen> createState() => _RiskSimulatorScreenState();
}

class _RiskSimulatorScreenState extends State<RiskSimulatorScreen> {
  double _altitudeKm = 520;
  double _velocityKms = 7.6;
  double _debrisDistanceKm = 8.0;
  double _timeToApproachHours = 36;
  double _debrisSizeCm = 25;

  RiskStatus? _riskResult;
  String _recommendation = '';

  RiskStatus _calculateRisk() {
    if (_debrisDistanceKm <= 2) return RiskStatus.critical;
    if (_debrisDistanceKm <= 5 && _debrisSizeCm >= 20) {
      return RiskStatus.critical;
    }
    if (_debrisDistanceKm <= 10) return RiskStatus.attention;
    return RiskStatus.safe;
  }

  String _recommendationFor(RiskStatus status) {
    switch (status) {
      case RiskStatus.critical:
        return 'Executar manobra de evasão imediatamente.';
      case RiskStatus.attention:
        return 'Acompanhar evolução da trajetória.';
      case RiskStatus.safe:
        return 'Nenhuma ação necessária.';
    }
  }

  void _simulate() {
    setState(() {
      _riskResult = _calculateRisk();
      _recommendation = _recommendationFor(_riskResult!);
    });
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
            _SliderField(
              label: 'Altitude: ${_altitudeKm.toStringAsFixed(0)} km',
              value: _altitudeKm,
              min: 200,
              max: 2000,
              onChanged: (v) => setState(() => _altitudeKm = v),
            ),
            _SliderField(
              label: 'Velocidade: ${_velocityKms.toStringAsFixed(1)} km/s',
              value: _velocityKms,
              min: 5,
              max: 12,
              onChanged: (v) => setState(() => _velocityKms = v),
            ),
            _SliderField(
              label:
                  'Distância do detrito: ${_debrisDistanceKm.toStringAsFixed(1)} km',
              value: _debrisDistanceKm,
              min: 0.5,
              max: 50,
              onChanged: (v) => setState(() => _debrisDistanceKm = v),
            ),
            _SliderField(
              label:
                  'Tempo até aproximação: ${_timeToApproachHours.toStringAsFixed(0)}h',
              value: _timeToApproachHours,
              min: 1,
              max: 72,
              onChanged: (v) =>
                  setState(() => _timeToApproachHours = v),
            ),
            _SliderField(
              label:
                  'Tamanho do objeto: ${_debrisSizeCm.toStringAsFixed(0)} cm',
              value: _debrisSizeCm,
              min: 1,
              max: 100,
              onChanged: (v) => setState(() => _debrisSizeCm = v),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _simulate,
                child: const Text('Simular risco'),
              ),
            ),
            if (_riskResult != null) ...[
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 8),
              Text('Resultado',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              RiskStatusChip(status: _riskResult!),
              const SizedBox(height: 8),
              Text(_recommendation,
                  style: Theme.of(context).textTheme.bodyLarge),
            ],
          ],
        ),
      ),
    );
  }
}

class _SliderField extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  const _SliderField({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Slider(value: value, min: min, max: max, onChanged: onChanged),
        const SizedBox(height: 8),
      ],
    );
  }
}