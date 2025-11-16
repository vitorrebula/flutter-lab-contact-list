import 'package:flutter/material.dart';
import '../models/contact.dart';

class ContactDetailPage extends StatelessWidget {
  final Contact contact;

  const ContactDetailPage({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(contact.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(contact.imageUrl),
              ),
            ),
            const SizedBox(height: 20),
            Text('Telefone: ${contact.phone}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('E-mail: ${contact.email}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Cidade: ${contact.city}', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
