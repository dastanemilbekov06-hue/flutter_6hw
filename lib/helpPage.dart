import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Q&A')),
      body: Column(
        children: [
          Padding(padding: EdgeInsets.symmetric(vertical: 5, horizontal: 0)),
          ListTile(
            leading: Icon(Icons.question_mark_outlined),
            title: Text(
              'Почему чаты перемешаны по дате и их нельзя распределить в настройках?',
            ),
            onTap: () {},
          ),
          Divider(color: Colors.grey.shade300),
          ListTile(
            leading: Icon(Icons.question_mark_outlined),
            title: Text(
              'Почему при переходе на другие страницы предыдущая не закрывается и они открывается слоями?',
            ),
            onTap: () {},
          ),
          Divider(color: Colors.grey.shade300),
          ListTile(
            leading: Icon(Icons.question_mark_outlined),
            title: Text('Почему не работают звонки?'),
            onTap: () {},
          ),
          Divider(color: Colors.grey.shade300),
          ListTile(
            leading: Icon(Icons.question_mark_outlined),
            title: Text('Как создать группу?'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}