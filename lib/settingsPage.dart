import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  const SettingsPage({
    super.key,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness ==Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode
            ),
            title: Text(
              isDark ? "Light mode" : "Dark mode",
            ),
            onTap: onToggleTheme,
          ),
        ],
      ),
    );
  }
}