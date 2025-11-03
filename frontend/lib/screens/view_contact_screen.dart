// frontend/lib/screens/view_contact_screen.dart
import 'package:flutter/material.dart';
import 'package:frontend/services/hive_service.dart';

class ViewContactScreen extends StatelessWidget {
  const ViewContactScreen({Key? key, required Map<String, dynamic> contact, required int index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args == null) {
      return const Scaffold(
        body: Center(child: Text('No contact data provided.')),
      );
    }

    final contact = args['contact'] as Map<String, dynamic>;
    final index = args['index'] as int?;

    return Scaffold(
      appBar: AppBar(
        title: Text(contact['name'] ?? 'Contact Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              await Navigator.pushNamed(context, '/edit-contact', arguments: {
                'index': index,
                'contact': contact,
              });
              Navigator.pop(context, true);
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Delete Contact'),
                  content: const Text(
                      'Are you sure you want to delete this contact?'),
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

              if (confirmed == true && index != null) {
                await HiveService.deleteContact(index);
                if (context.mounted) Navigator.pop(context, true);
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoRow('Name', contact['name']),
            _infoRow('Company', contact['company']),
            _infoRow('Position', contact['position']),
            _infoRow('Phone', contact['phone']),
            _infoRow('Email', contact['email']),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(value?.isNotEmpty == true ? value! : '—'),
          ),
        ],
      ),
    );
  }
}


