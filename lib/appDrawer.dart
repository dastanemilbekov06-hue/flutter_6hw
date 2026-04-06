import 'package:flutter/material.dart';
import 'helpPage.dart';
import 'settingsPage.dart';
import 'callPage.dart';
import 'contactPage.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) {
    final telegramBlue = const Color(0xFF2AABEE);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 170,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: telegramBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 34, color: Color(0xFF2AABEE)),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Azimkanov Abai',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  '+996 709 322 520',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          drawerItem(
            title: 'Chats',
            icon: Icons.chat_outlined,
            onTap: () => Navigator.pop(context),
          ),
          drawerItem(
            title: 'Calls',
            icon: Icons.call_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CallPage()),
            ),
          ),
          drawerItem(
            title: 'Contacts',
            icon: Icons.person_2_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ContactPage()),
            ),
          ),
          const Divider(),
          drawerItem(
            icon: Icons.settings_outlined,
            title: 'Settings',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsPage(onToggleTheme: onToggleTheme),
              ),
            ),
          ),
          drawerItem(
            icon: Icons.help_outlined,
            title: 'Help',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HelpPage()),
            ),
          ),
        ],
      ),
    );
  }

  Widget drawerItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(leading: Icon(icon), title: Text(title), onTap: onTap);
  }
}