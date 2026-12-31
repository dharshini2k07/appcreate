import 'package:flutter/material.dart';
import '../data/sample_data.dart';

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  Future<void> _confirmAndTriggerSos(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: 8),
            Text('Confirm Emergency SOS'),
          ],
        ),
        content: const Text(
          'Are you sure you want to activate the SOS beacon and place an emergency call to 112?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade700,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            icon: const Icon(Icons.call_rounded),
            label: const Text('Confirm & Call'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'SOS Beacon Activated: Calling 112 & sharing GPS coordinates.',
          ),
          backgroundColor: Colors.red.shade700,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Color(0xFFE3F2FD),
                  child: Icon(
                    Icons.health_and_safety_rounded,
                    size: 36,
                    color: Color(0xFF1565C0),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Need Immediate Rescue?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D2B52),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Tap below to broadcast your emergency alert and location to local rescue teams.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF5C7699)),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () => _confirmAndTriggerSos(context),
                    icon: const Icon(Icons.sos_rounded),
                    label: const Text('SEND SOS ALERT'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Emergency Helplines',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D2B52),
          ),
        ),
        const SizedBox(height: 10),
        ...SampleCycloneData.contacts.map(
          (contact) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE3F2FD),
                child: Icon(
                  Icons.phone_in_talk_rounded,
                  color: Color(0xFF1565C0),
                ),
              ),
              title: Text(
                contact.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0D2B52),
                ),
              ),
              subtitle: Text(
                contact.description,
                style: const TextStyle(color: Color(0xFF5C7699)),
              ),
              trailing: FilledButton.icon(
                style: FilledButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: const Color(0xFF0D47A1),
                      content: Text(
                          'Dialing ${contact.name} (${contact.number})...'),
                    ),
                  );
                },
                icon: const Icon(Icons.call_rounded, size: 18),
                label: Text('Call ${contact.number}'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
