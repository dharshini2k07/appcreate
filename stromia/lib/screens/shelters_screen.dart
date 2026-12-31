import 'package:flutter/material.dart';
import '../data/sample_data.dart';

class SheltersScreen extends StatefulWidget {
  const SheltersScreen({super.key});

  @override
  State<SheltersScreen> createState() => _SheltersScreenState();
}

class _SheltersScreenState extends State<SheltersScreen> {
  bool _onlyOpen = false;

  @override
  Widget build(BuildContext context) {
    final shelters = SampleCycloneData.shelters
        .where((s) => !_onlyOpen || s.isOpen)
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Nearby Cyclone Shelters',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              FilterChip(
                label: const Text('Open Only'),
                selected: _onlyOpen,
                onSelected: (val) => setState(() => _onlyOpen = val),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: shelters.length,
            itemBuilder: (context, index) {
              final shelter = shelters[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              shelter.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Chip(
                            label: Text(
                              shelter.isOpen ? 'OPEN' : 'FULL',
                              style: TextStyle(
                                color: shelter.isOpen
                                    ? Colors.white
                                    : const Color(0xFF1565C0),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            backgroundColor: shelter.isOpen
                                ? const Color(0xFF1565C0)
                                : const Color(0xFFE3F2FD),
                            side: BorderSide.none,
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${shelter.address} • ${shelter.distanceKm} km away',
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Available Spots: ${shelter.availableSpots} / ${shelter.capacity}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: shelter.facilities
                            .map((f) => Chip(
                                  label: Text(f,
                                      style: const TextStyle(fontSize: 11)),
                                  visualDensity: VisualDensity.compact,
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
