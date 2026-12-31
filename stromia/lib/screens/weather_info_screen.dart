import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/sample_data.dart';

class WeatherInfoScreen extends StatelessWidget {
  const WeatherInfoScreen({super.key});

  static const String _officialUrl = 'https://mausam.imd.gov.in';

  void _openOfficialLink(BuildContext context) {
    Clipboard.setData(const ClipboardData(text: _officialUrl));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Color(0xFF0D47A1),
        content: Text(
          'Official weather link copied: $_officialUrl',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const alert = SampleCycloneData.activeAlert;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0D47A1), Color(0xFF1E88E5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.thunderstorm_rounded,
                      color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          alert.stormName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          alert.category,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                alert.advisory,
                style: const TextStyle(
                    color: Colors.white, fontSize: 14, height: 1.4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _WeatherMetricCard(
                icon: Icons.air_rounded,
                label: 'Wind Speed',
                value: '${alert.windSpeedKmh} km/h',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _WeatherMetricCard(
                icon: Icons.speed_rounded,
                label: 'Pressure',
                value: '${alert.pressureHpa} hPa',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _WeatherMetricCard(
          icon: Icons.schedule_rounded,
          label: 'Estimated Landfall',
          value: alert.etaLandfall,
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.public_rounded, color: Color(0xFF1565C0)),
                    SizedBox(width: 10),
                    Text(
                      'Official Weather Updates',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D2B52),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Always verify cyclone tracks and warnings from the official Meteorological Department:',
                  style: TextStyle(color: Color(0xFF5C7699), fontSize: 13),
                ),
                const SizedBox(height: 8),
                const Text(
                  _officialUrl,
                  style: TextStyle(
                    color: Color(0xFF1565C0),
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _openOfficialLink(context),
                    icon: const Icon(Icons.open_in_new_rounded),
                    label: const Text('Copy Official Weather Link'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _WeatherMetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _WeatherMetricCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFFE3F2FD),
              child: Icon(icon, color: const Color(0xFF1565C0)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF5C7699)),
                  ),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D2B52),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
