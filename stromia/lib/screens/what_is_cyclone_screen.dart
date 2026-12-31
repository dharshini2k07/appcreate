import 'package:flutter/material.dart';

class WhatIsCycloneScreen extends StatelessWidget {
  const WhatIsCycloneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _InfoCard(
          icon: Icons.cyclone_rounded,
          title: 'What is a Cyclone?',
          body:
              'A cyclone is a huge, spinning storm with very strong winds and heavy rain. It forms over warm ocean water and can move toward land.',
        ),
        SizedBox(height: 12),
        _InfoCard(
          icon: Icons.water_rounded,
          title: 'How Does It Form?',
          body:
              'When ocean water is warm, the air above it heats up and rises. Cool air rushes in to take its place, and the wind starts spinning around a calm center called the "eye".',
        ),
        SizedBox(height: 12),
        _InfoCard(
          icon: Icons.air_rounded,
          title: 'What Happens During a Cyclone?',
          body:
              'Cyclones bring very fast winds, heavy rainfall, flooding, and big ocean waves called storm surges. Trees, power lines, and weak roofs can be damaged.',
        ),
        SizedBox(height: 12),
        _InfoCard(
          icon: Icons.health_and_safety_rounded,
          title: 'Why Should We Prepare?',
          body:
              'Knowing what a cyclone is helps us stay calm, pack emergency supplies early, and move to a safe shelter before the storm arrives.',
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFE3F2FD),
              child: Icon(icon, color: const Color(0xFF1565C0), size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D2B52),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    body,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF5C7699),
                      height: 1.45,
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
