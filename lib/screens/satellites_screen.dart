import 'package:cubesafe/models/satellite.dart';
import 'package:cubesafe/repository/satellite_repository.dart';
import 'package:cubesafe/widgets/cubesafe_app_bar.dart';
import 'package:cubesafe/widgets/satellite_card.dart';
import 'package:flutter/material.dart';

class SatellitesScreen extends StatefulWidget {
  final Function(Satellite) onSatelliteClick;
  final VoidCallback onBackClick;

  const SatellitesScreen({
    super.key,
    required this.onSatelliteClick,
    required this.onBackClick,
  });

  @override
  State<SatellitesScreen> createState() => _SatellitesScreenState();
}

class _SatellitesScreenState extends State<SatellitesScreen> {
  late List<Satellite> _satellitesList;
  RiskStatus? _selectedFilter;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _satellitesList = getAllSatellites();
  }

  void _applyFilter(RiskStatus? status) {
    setState(() {
      _selectedFilter = status;
      _searchController.clear();
      _satellitesList = status == null
          ? getAllSatellites()
          : getSatellitesByRisk(status);
    });
  }

  void _search(String query) {
    setState(() {
      _selectedFilter = null;
      _satellitesList = getAllSatellites()
          .where((s) =>
              s.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
            TextField(
              controller: _searchController,
              onChanged: _search,
              decoration: const InputDecoration(
                hintText: 'Buscar satélite...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'Todos',
                    selected: _selectedFilter == null,
                    onTap: () => _applyFilter(null),
                  ),
                  _FilterChip(
                    label: 'Seguro',
                    selected: _selectedFilter == RiskStatus.safe,
                    onTap: () => _applyFilter(RiskStatus.safe),
                  ),
                  _FilterChip(
                    label: 'Atenção',
                    selected: _selectedFilter == RiskStatus.attention,
                    onTap: () => _applyFilter(RiskStatus.attention),
                  ),
                  _FilterChip(
                    label: 'Crítico',
                    selected: _selectedFilter == RiskStatus.critical,
                    onTap: () => _applyFilter(RiskStatus.critical),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _satellitesList.isEmpty
                  ? const Center(child: Text('Nenhum satélite encontrado'))
                  : ListView.builder(
                      itemCount: _satellitesList.length,
                      itemBuilder: (context, index) {
                        return SatelliteCard(
                          satellite: _satellitesList[index],
                          onClick: widget.onSatelliteClick,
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

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}