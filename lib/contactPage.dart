import 'package:flutter/material.dart';
import 'contactsModel_Calls.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  @override
  Widget build(BuildContext context) {
    chatList.sort((a, b) {
      if (a.isOnline == b.isOnline) return 0;
      return a.isOnline ? -1 : 1;
    });
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: Center(
        child: ListView.builder(
          itemCount: chatList.length,
          itemBuilder: (context, index) {
            final contact = chatList[index];
            String contactOnline = contact.online;
            String firstLetter = contact.name.isNotEmpty
                ? contact.name[0].toUpperCase()
                : "";
            return ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundColor: contact.avatarColor,
                child: Text(
                  firstLetter,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                contact.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(contactOnline),
              onTap: () {},
            );
          },
        ),
      ),
    );
  }
}