import 'package:cubesafe/models/orbital_alert.dart';
import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/repository/alert_repository.dart';
import 'package:cubesafe/widgets/alert_card.dart';
import 'package:cubesafe/widgets/cubesafe_app_bar.dart';
import 'package:flutter/material.dart';

class AlertsScreen extends StatefulWidget {
  final Function(OrbitalAlert) onManeuverClick;
  final VoidCallback onBackClick;

  const AlertsScreen({
    super.key,
    required this.onManeuverClick,
    required this.onBackClick,
  });

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  late List<OrbitalAlert> _alertsList;
  RiskStatus? _selectedFilter;

  @override
  void initState() {
    super.initState();
    _alertsList = getAllAlerts();
  }

  void _applyFilter(RiskStatus? status) {
    setState(() {
      _selectedFilter = status;
      _alertsList =
          status == null ? getAllAlerts() : getAlertsByRisk(status);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CubeSafeAppBar(
      showBackButton: true,
      onBackClick: widget.onBackClick,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Column(
          children: [
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                      label: 'Todos',
                      selected: _selectedFilter == null,
                      onTap: () => _applyFilter(null)),
                  _FilterChip(
                      label: 'Seguro',
                      selected: _selectedFilter == RiskStatus.safe,
                      onTap: () => _applyFilter(RiskStatus.safe)),
                  _FilterChip(
                      label: 'Atenção',
                      selected: _selectedFilter == RiskStatus.attention,
                      onTap: () => _applyFilter(RiskStatus.attention)),
                  _FilterChip(
                      label: 'Crítico',
                      selected: _selectedFilter == RiskStatus.critical,
                      onTap: () => _applyFilter(RiskStatus.critical)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _alertsList.isEmpty
                  ? const Center(child: Text('Nenhum alerta encontrado'))
                  : ListView.builder(
                      itemCount: _alertsList.length,
                      itemBuilder: (context, index) {
                        return AlertCard(
                          alert: _alertsList[index],
                          onManeuverClick: widget.onManeuverClick,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip(
      {required this.label,
      required this.selected,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
          label: Text(label),
          selected: selected,
          onSelected: (_) => onTap()),
    );
  }
}