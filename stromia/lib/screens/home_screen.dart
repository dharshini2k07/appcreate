import 'package:flutter/material.dart';
import 'checklist_screen.dart';
import 'safety_tips_screen.dart';
import 'sos_screen.dart';
import 'quiz_screen.dart';
import 'progress_screen.dart';
import 'what_is_cyclone_screen.dart';
import 'family_contacts_screen.dart';
import 'saved_shelters_screen.dart';
import 'weather_info_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, String title, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: const Color(0xFF1565C0),
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          body: screen,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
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
          child: const Row(
            children: [
              Icon(Icons.cyclone_rounded, color: Colors.white, size: 36),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stormia Hub',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Stay Safe, Stay Prepared',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        _HomeActionButton(
          icon: Icons.cyclone_rounded,
          label: 'What is a Cyclone?',
          subtitle: 'Learn how cyclones form in simple words',
          onTap: () => _open(
            context,
            'What is a Cyclone?',
            const WhatIsCycloneScreen(),
          ),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.checklist_rounded,
          label: 'Prepare',
          subtitle: 'Emergency kit & readiness checklist',
          onTap: () => _open(context, 'Prepare', const ChecklistScreen()),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.lightbulb_rounded,
          label: 'Safety Tips',
          subtitle: 'Before, during & after cyclone',
          onTap: () =>
              _open(context, 'Safety Tips', const SafetyTipsScreen()),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.health_and_safety_rounded,
          label: 'Emergency',
          subtitle: 'SOS alert & rescue helplines',
          onTap: () => _open(context, 'Emergency', const SosScreen()),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.family_restroom_rounded,
          label: 'Family Contacts',
          subtitle: 'Save family names & emergency numbers',
          onTap: () => _open(
            context,
            'Family Contacts',
            const FamilyContactsScreen(),
          ),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.night_shelter_rounded,
          label: 'Saved Shelters',
          subtitle: 'Manually save verified nearby shelters',
          onTap: () => _open(
            context,
            'Saved Shelters',
            const SavedSheltersScreen(),
          ),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.thunderstorm_rounded,
          label: 'Weather Info',
          subtitle: 'Cyclone metrics & official weather link',
          onTap: () => _open(
            context,
            'Weather Info',
            const WeatherInfoScreen(),
          ),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.quiz_rounded,
          label: 'Quiz',
          subtitle: 'Test your cyclone safety knowledge',
          onTap: () => _open(context, 'Quiz', const QuizScreen()),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.bar_chart_rounded,
          label: 'Progress',
          subtitle: 'View your readiness & quiz score',
          onTap: () => _open(context, 'Progress', const ProgressScreen()),
        ),
        const SizedBox(height: 12),
        _HomeActionButton(
          icon: Icons.settings_rounded,
          label: 'Settings',
          subtitle: 'Dark mode, language & reset progress',
          onTap: () => _open(context, 'Settings', const SettingsScreen()),
        ),
      ],
    );
  }
}

class _HomeActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _HomeActionButton({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFE3F2FD),
                child: Icon(icon, color: const Color(0xFF1565C0), size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D2B52),
                      ),
                    ),
                    const SizedBox(height: 2),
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
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Color(0xFF1565C0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
