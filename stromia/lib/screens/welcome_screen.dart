import 'package:flutter/material.dart';
import '../main.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(22),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE3F2FD),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.cyclone_rounded,
                    size: 64,
                    color: Color(0xFF1565C0),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Welcome to Stormia',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D2B52),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Cyclone disaster management helps communities prepare early, respond safely during severe storms, and recover faster.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF5C7699),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              const _FeatureRow(
                icon: Icons.radar_rounded,
                title: 'Early Warnings',
                subtitle: 'Track cyclone alerts, wind speeds, and landfall ETA.',
              ),
              const SizedBox(height: 14),
              const _FeatureRow(
                icon: Icons.night_shelter_rounded,
                title: 'Safe Shelters',
                subtitle: 'Locate nearby open cyclone shelters and capacity.',
              ),
              const SizedBox(height: 14),
              const _FeatureRow(
                icon: Icons.checklist_rounded,
                title: 'Preparedness & SOS',
                subtitle: 'Follow safety checklists and reach rescue helplines.',
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const StromiaHomePage()),
                  );
                },
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Get Started'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: const Color(0xFFE3F2FD),
          child: Icon(icon, color: const Color(0xFF1565C0)),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D2B52),
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF5C7699),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
