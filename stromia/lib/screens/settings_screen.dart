import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

final ValueNotifier<ThemeMode> themeModeNotifier =
    ValueNotifier<ThemeMode>(ThemeMode.light);

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedLanguage = 'English';
  static const List<String> _languages = [
    'English',
    'Hindi',
    'Tamil',
    'Spanish',
  ];

  Future<void> _confirmResetProgress() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Progress'),
        content: const Text(
          'Are you sure you want to clear your saved checklist completion and quiz scores?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await LocalStorageService.saveCompletedChecklistIds([]);
      await LocalStorageService.saveQuizScore(0, 10);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF0D47A1),
          content: Text('All progress has been reset.'),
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
          child: ValueListenableBuilder<ThemeMode>(
            valueListenable: themeModeNotifier,
            builder: (context, mode, _) {
              return SwitchListTile(
                secondary: const CircleAvatar(
                  backgroundColor: Color(0xFFE3F2FD),
                  child: Icon(Icons.dark_mode_rounded,
                      color: Color(0xFF1565C0)),
                ),
                title: const Text(
                  'Dark Mode',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Switch between light and dark theme'),
                activeThumbColor: const Color(0xFF1565C0),
                value: mode == ThemeMode.dark,
                onChanged: (isDark) {
                  themeModeNotifier.value =
                      isDark ? ThemeMode.dark : ThemeMode.light;
                },
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFE3F2FD),
              child: Icon(Icons.language_rounded, color: Color(0xFF1565C0)),
            ),
            title: const Text(
              'Language',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Current: $_selectedLanguage'),
            trailing: DropdownButton<String>(
              value: _selectedLanguage,
              underline: const SizedBox.shrink(),
              items: _languages
                  .map((lang) => DropdownMenuItem(
                        value: lang,
                        child: Text(lang),
                      ))
                  .toList(),
              onChanged: (val) {
                if (val == null) return;
                setState(() => _selectedLanguage = val);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: const Color(0xFF0D47A1),
                    content: Text('Language set to $val'),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFE3F2FD),
              child:
                  Icon(Icons.restart_alt_rounded, color: Color(0xFF1565C0)),
            ),
            title: const Text(
              'Reset Progress',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Clear checklist & quiz scores'),
            trailing: OutlinedButton(
              onPressed: _confirmResetProgress,
              child: const Text('Reset'),
            ),
          ),
        ),
      ],
    );
  }
}
