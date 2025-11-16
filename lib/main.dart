import 'package:flutter/material.dart';
import 'pages/contacts_page.dart';

void main() {
  runApp(const ContactsApp());
}

class ContactsApp extends StatelessWidget {
  const ContactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App de Contatos',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ContactsPage(),
    );
  }
}
