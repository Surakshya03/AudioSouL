import 'package:flutter/material.dart';

import 'meditation_screen.dart';
import 'yoga_screen.dart';
import 'mood_screen.dart';
import 'sleep_screen.dart';
import 'journal_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  Widget _card({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Widget screen,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _open(context, screen),
        child: Container(
          height: 140,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: const Color(0xFF6D8B74)),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EC),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Good Morning ☀️",
                  style: TextStyle(color: Colors.black54),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // 🌿 Highlight Card (Meditation)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6D8B74),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Today's Mood",
                            style: TextStyle(color: Colors.white70),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Calm & Balanced",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF6D8B74),
                            ),
                            onPressed: () {
                              _open(
                                context,
                                const MeditationScreen(),
                              );
                            },
                            child: const Text("Meditate"),
                          )
                        ],
                      ),
                      const Icon(
                        Icons.spa,
                        color: Colors.white,
                        size: 60,
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Explore",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                // ROW 1
                Row(
                  children: [
                    _card(
                      context: context,
                      icon: Icons.self_improvement,
                      title: "Yoga",
                      screen: const YogaScreen(),
                    ),
                    const SizedBox(width: 15),
                    _card(
                      context: context,
                      icon: Icons.favorite,
                      title: "Mood",
                      screen: const MoodScreen(),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // ROW 2
                Row(
                  children: [
                    _card(
                      context: context,
                      icon: Icons.nightlight_round,
                      title: "Sleep",
                      screen: const SleepScreen(),
                    ),
                    const SizedBox(width: 15),
                    _card(
                      context: context,
                      icon: Icons.edit_note,
                      title: "Journal",
                      screen: const JournalScreen(),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // ROW 3
                Row(
                  children: [
                    _card(
                      context: context,
                      icon: Icons.person,
                      title: "Profile",
                      screen: const ProfileScreen(),
                    ),
                    const SizedBox(width: 15),
                    _card(
                      context: context,
                      icon: Icons.settings,
                      title: "Settings",
                      screen: const SettingsScreen(),
                    ),
                  ],
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}