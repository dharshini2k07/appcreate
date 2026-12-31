import 'package:flutter/material.dart';

class FamilyContact {
  final String name;
  final String phone;

  const FamilyContact({required this.name, required this.phone});
}

class FamilyContactsScreen extends StatefulWidget {
  const FamilyContactsScreen({super.key});

  @override
  State<FamilyContactsScreen> createState() => _FamilyContactsScreenState();
}

class _FamilyContactsScreenState extends State<FamilyContactsScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final List<FamilyContact> _contacts = [];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _addContact() {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    if (name.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF0D47A1),
          content: Text('Please enter both name and phone number.'),
        ),
      );
      return;
    }
    setState(() {
      _contacts.add(FamilyContact(name: name, phone: phone));
      _nameController.clear();
      _phoneController.clear();
    });
  }

  void _removeContact(int index) {
    setState(() {
      _contacts.removeAt(index);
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
                    'Add Family Contact',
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
                      labelText: 'Family Member Name',
                      prefixIcon: const Icon(Icons.person_rounded,
                          color: Color(0xFF1565C0)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Emergency Phone Number',
                      prefixIcon: const Icon(Icons.phone_rounded,
                          color: Color(0xFF1565C0)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: _addContact,
                    icon: const Icon(Icons.person_add_rounded),
                    label: const Text('Save Contact'),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: _contacts.isEmpty
              ? const Center(
                  child: Text(
                    'No family contacts saved yet.',
                    style: TextStyle(color: Color(0xFF5C7699)),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: _contacts.length,
                  itemBuilder: (context, index) {
                    final contact = _contacts[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Color(0xFFE3F2FD),
                          child: Icon(Icons.family_restroom_rounded,
                              color: Color(0xFF1565C0)),
                        ),
                        title: Text(
                          contact.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D2B52),
                          ),
                        ),
                        subtitle: Text(
                          contact.phone,
                          style: const TextStyle(color: Color(0xFF5C7699)),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline_rounded,
                              color: Color(0xFF1565C0)),
                          onPressed: () => _removeContact(index),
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
