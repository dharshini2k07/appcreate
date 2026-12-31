import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/cyclone_models.dart';
import '../services/local_storage_service.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final List<ChecklistItem> _items = SampleCycloneData.initialChecklist();

  @override
  void initState() {
    super.initState();
    _loadSavedChecklist();
  }

  Future<void> _loadSavedChecklist() async {
    final savedIds = await LocalStorageService.loadCompletedChecklistIds();
    if (!mounted) return;
    setState(() {
      for (final item in _items) {
        item.isCompleted = savedIds.contains(item.id);
      }
    });
  }

  Future<void> _saveChecklist() async {
    final completedIds =
        _items.where((i) => i.isCompleted).map((i) => i.id).toList();
    await LocalStorageService.saveCompletedChecklistIds(completedIds);
  }

  void _resetAll() {
    setState(() {
      for (final item in _items) {
        item.isCompleted = false;
      }
    });
    _saveChecklist();
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _items.where((i) => i.isCompleted).length;
    final progress = _items.isEmpty ? 0.0 : completedCount / _items.length;
    final percentage = (progress * 100).round();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Preparedness Checklist',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D2B52),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '$percentage% ($completedCount/${_items.length})',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1565C0),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: completedCount > 0 ? _resetAll : null,
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
                backgroundColor: const Color(0xFFE3F2FD),
                color: const Color(0xFF1565C0),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: CheckboxListTile(
                  value: item.isCompleted,
                  activeColor: const Color(0xFF1565C0),
                  checkColor: Colors.white,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (val) {
                    setState(() {
                      item.isCompleted = val ?? false;
                    });
                    _saveChecklist();
                  },
                  title: Text(
                    item.title,
                    style: TextStyle(
                      color: const Color(0xFF0D2B52),
                      fontWeight: FontWeight.w500,
                      decoration:
                          item.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(
                    'Phase: ${item.phase}',
                    style: const TextStyle(color: Color(0xFF5C7699)),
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
