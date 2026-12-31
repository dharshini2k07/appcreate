import 'package:flutter/material.dart';

class SafetyTipsScreen extends StatelessWidget {
  const SafetyTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const tips = [
      (
        phase: 'Before a Cyclone',
        icon: Icons.inventory_2_rounded,
        items: [
          'Keep an emergency kit with 3 days of drinking water, dry food, flashlight, batteries, and first aid.',
          'Charge all mobile phones and power banks in advance.',
          'Secure loose outdoor items, trim weak tree branches, and reinforce windows and doors.',
          'Store important IDs, cash, and medicines in a waterproof bag.',
          'Know the route to your nearest open cyclone shelter.',
          'Listen to official weather alerts and evacuate early if advised.',
        ],
      ),
      (
        phase: 'During a Cyclone',
        icon: Icons.home_rounded,
        items: [
          'Stay indoors in the strongest interior room, away from glass windows and doors.',
          'Switch off main electricity, gas, and water if flooding begins.',
          'Do not go outside even if the wind suddenly stops — it may be the calm "eye" of the storm.',
          'Keep your emergency kit, flashlight, and important documents close by.',
          'Listen to official weather updates on a battery-powered radio or phone.',
        ],
      ),
      (
        phase: 'After a Cyclone',
        icon: Icons.verified_user_rounded,
        items: [
          'Wait for the official all-clear from authorities before leaving your shelter or home.',
          'Stay away from downed power lines, fallen trees, and flooded roads.',
          'Check for gas leaks or structural damage before turning electricity back on.',
          'Drink only boiled or bottled water until local water supply is declared safe.',
          'Check on neighbors, elderly people, and anyone who may need first aid.',
        ],
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tips.length,
      itemBuilder: (context, index) {
        final section = tips[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color(0xFFE3F2FD),
                      child: Icon(section.icon, color: const Color(0xFF1565C0)),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      section.phase,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D2B52),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...section.items.map(
                  (tip) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle_rounded,
                            size: 18, color: Color(0xFF1565C0)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tip,
                            style: const TextStyle(color: Color(0xFF0D2B52)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
