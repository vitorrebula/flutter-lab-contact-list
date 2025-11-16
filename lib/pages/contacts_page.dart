import 'package:flutter/material.dart';
import '../data/contacts_data.dart';
import '../widgets/contact_tile.dart';
import 'contact_detail_page.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meus Contatos')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (_, i) {
          final contact = contacts[i];
          return ContactTile(
            contact: contact,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ContactDetailPage(contact: contact),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
