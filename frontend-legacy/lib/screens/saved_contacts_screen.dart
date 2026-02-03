import 'package:flutter/material.dart';
import 'package:frontend/services/hive_service.dart';
import 'package:frontend/screens/edit_contact_screen.dart';

class SavedContactsScreen extends StatefulWidget {
  const SavedContactsScreen({super.key});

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
      if (!mounted) return;
      setState(() {
        _contacts = contacts;
        _loading = false;
      });
    } catch (e) {
      debugPrint('Failed to load contacts: $e');
      if (!mounted) return;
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

  Future<void> _editContact(int index, Map<String, dynamic> contact) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditContactScreen(
          index: index,
          contact: Map<String, dynamic>.from(contact),
        ),
      ),
    );
    if (result == true && mounted) {
      await _loadContacts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Contacts'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _contacts.isEmpty
              ? const Center(child: Text('No contacts saved yet.'))
              : ListView.builder(
                  itemCount: _contacts.length,
                  itemBuilder: (context, index) {
                    final contact = _contacts[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        title: Text(contact['name'] ?? 'Unnamed'),
                        subtitle: Text(contact['email'] ?? ''),
                        onTap: () => _editContact(index, contact),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            final confirmed = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete Contact'),
                                content: Text(
                                    'Are you sure you want to delete ${contact['name']}?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, false),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, true),
                                    child: const Text('Delete',
                                        style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                            );
                            if (confirmed == true) {
                              await _deleteContact(index);
                            }
                          },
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


