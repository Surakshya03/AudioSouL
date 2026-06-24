import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EC),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F4EC),
        title: const Text("Settings"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            settingTile(Icons.dark_mode, "Dark Mode"),
            settingTile(Icons.notifications, "Notifications"),
            settingTile(Icons.lock, "Privacy"),
            settingTile(Icons.info, "About"),
          ],
        ),
      ),
    );
  }

  Widget settingTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [

          Icon(icon),

          const SizedBox(width: 15),

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}