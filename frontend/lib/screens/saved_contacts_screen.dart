// frontend/lib/screens/saved_contacts_screen.dart
import 'package:flutter/material.dart';
import 'package:frontend/services/hive_service.dart';

class SavedContactsScreen extends StatefulWidget {
  const SavedContactsScreen({Key? key}) : super(key: key);

  @override
  State<SavedContactsScreen> createState() => _SavedContactsScreenState();
}

class _SavedContactsScreenState extends State<SavedContactsScreen> {
  List<Map<String, dynamic>> _contacts = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    try {
      final contacts = HiveService.getAllContacts();
      setState(() {
        _contacts = contacts;
        _loading = false;
      });
    } catch (e) {
      debugPrint('Failed to load contacts: $e');
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('⚠️ Error loading contacts: $e')),
      );
    }
  }

  Future<void> _deleteContact(int index) async {
    await HiveService.deleteContact(index);
    await _loadContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Contacts')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _contacts.isEmpty
              ? const Center(child: Text('No contacts saved yet.'))
              : ListView.builder(
                  itemCount: _contacts.length,
                  itemBuilder: (context, index) {
                    final contact = _contacts[index];
                    return Card(
                      child: ListTile(
                        title: Text(contact['name'] ?? 'Unnamed'),
                        subtitle: Text(contact['email'] ?? ''),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async => await _deleteContact(index),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadContacts,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

