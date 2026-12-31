import 'package:flutter/material.dart';

class VerifiedShelter {
  final String name;
  final String address;
  final String notes;

  const VerifiedShelter({
    required this.name,
    required this.address,
    required this.notes,
  });
}

class SavedSheltersScreen extends StatefulWidget {
  const SavedSheltersScreen({super.key});

  @override
  State<SavedSheltersScreen> createState() => _SavedSheltersScreenState();
}

class _SavedSheltersScreenState extends State<SavedSheltersScreen> {
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();
  final List<VerifiedShelter> _shelters = [];

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveShelter() {
    final name = _nameController.text.trim();
    final address = _addressController.text.trim();
    final notes = _notesController.text.trim();

    if (name.isEmpty || address.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF0D47A1),
          content: Text('Please enter both shelter name and address.'),
        ),
      );
      return;
    }

    setState(() {
      _shelters.add(VerifiedShelter(
        name: name,
        address: address,
        notes: notes.isEmpty ? 'Verified nearby shelter' : notes,
      ));
      _nameController.clear();
      _addressController.clear();
      _notesController.clear();
    });
  }

  void _removeShelter(int index) {
    setState(() {
      _shelters.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Add Verified Shelter',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D2B52),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Shelter Name',
                      prefixIcon: const Icon(Icons.night_shelter_rounded,
                          color: Color(0xFF1565C0)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _addressController,
                    decoration: InputDecoration(
                      labelText: 'Address / Landmark',
                      prefixIcon: const Icon(Icons.location_on_rounded,
                          color: Color(0xFF1565C0)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _notesController,
                    decoration: InputDecoration(
                      labelText: 'Capacity / Facilities (Optional)',
                      prefixIcon: const Icon(Icons.info_outline_rounded,
                          color: Color(0xFF1565C0)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: _saveShelter,
                    icon: const Icon(Icons.verified_rounded),
                    label: const Text('Save Verified Shelter'),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: _shelters.isEmpty
              ? const Center(
                  child: Text(
                    'No verified shelters saved yet.',
                    style: TextStyle(color: Color(0xFF5C7699)),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: _shelters.length,
                  itemBuilder: (context, index) {
                    final shelter = _shelters[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Color(0xFFE3F2FD),
                          child: Icon(Icons.verified_rounded,
                              color: Color(0xFF1565C0)),
                        ),
                        title: Text(
                          shelter.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D2B52),
                          ),
                        ),
                        subtitle: Text(
                          '${shelter.address}\n${shelter.notes}',
                          style: const TextStyle(color: Color(0xFF5C7699)),
                        ),
                        isThreeLine: true,
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline_rounded,
                              color: Color(0xFF1565C0)),
                          onPressed: () => _removeShelter(index),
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
