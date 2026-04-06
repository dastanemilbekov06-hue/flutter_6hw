import 'package:flutter/material.dart';
import 'contactPage.dart';
import 'contactsModel_Calls.dart';
import 'appDrawer.dart';
import 'callPage.dart';

void main() => runApp(const TelegramApp());

class TelegramApp extends StatefulWidget {
  const TelegramApp({super.key});

  @override
  State<TelegramApp> createState() => _TelegramAppState();
}

class _TelegramAppState extends State<TelegramApp> {
  ThemeMode themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Telegram',
      themeMode: themeMode,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color.fromARGB(255, 195, 195, 195),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 127, 127, 127),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1D2733),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF2AABEE)),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.black.withValues(alpha: 0.5),
        ),
      ),
      home: HomePage(onToggleTheme: toggleTheme, themeMode: themeMode),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Telegram',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      drawer: AppDrawer(onToggleTheme: onToggleTheme, themeMode: themeMode),
      body: ListView.separated(
        itemCount: chatList.length,
        itemBuilder: (context, index) {
          final contact = chatList[index];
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
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
            subtitle: Text(contact.lastMessage),
            trailing: Text(contact.time, style: const TextStyle(fontSize: 10)),
            onTap: () {},
          );
        },
        separatorBuilder: (context, index) => Divider(
          height: 1,
          thickness: 1,
          indent: 70,
          endIndent: 10,
          color: Colors.grey.shade300,
        ),
      ),
      bottomNavigationBar: BottomNavigatorBar(
        onToggleTheme: onToggleTheme,
        themeMode: themeMode,
      ),
    );
  }
}

class BottomNavigatorBar extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const BottomNavigatorBar({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chat_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HomePage(
                    onToggleTheme: onToggleTheme,
                    themeMode: themeMode,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_2_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ContactPage()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.call_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CallPage()),
            ),
          ),
        ],
      ),
    );
  }
}