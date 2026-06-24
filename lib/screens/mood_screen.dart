import 'package:flutter/material.dart';

class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  void _showMoodMessage(BuildContext context, String mood) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Mood Recorded Successfully $mood"),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EC),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F4EC),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Mood Tracker",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "How are you feeling today?",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [
                GestureDetector(
                  onTap: () => _showMoodMessage(context, "😄"),
                  child: const Text(
                    "😄",
                    style: TextStyle(fontSize: 40),
                  ),
                ),

                GestureDetector(
                  onTap: () => _showMoodMessage(context, "😊"),
                  child: const Text(
                    "😊",
                    style: TextStyle(fontSize: 40),
                  ),
                ),

                GestureDetector(
                  onTap: () => _showMoodMessage(context, "😌"),
                  child: const Text(
                    "😌",
                    style: TextStyle(fontSize: 40),
                  ),
                ),

                GestureDetector(
                  onTap: () => _showMoodMessage(context, "😔"),
                  child: const Text(
                    "😔",
                    style: TextStyle(fontSize: 40),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "Daily Reflection",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Your emotions matter. Take a moment to reflect on how you're feeling today and appreciate yourself. ✨",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}