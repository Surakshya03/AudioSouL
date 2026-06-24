import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class MeditationScreen extends StatefulWidget {
  const MeditationScreen({super.key});

  @override
  State<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> {
  // Initialize a single AudioPlayer instance
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Track variables to manage playback states
  String? _currentlyPlayingFile;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();

    // Listen to background player state changes to keep the UI perfectly synced
    _audioPlayer.onPlayerStateChanged.listen((PlayerState state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
        });
      }
    });
  }

  // Unified audio toggle logic
  void _toggleAudio(String fileName) async {
    try {
      if (_currentlyPlayingFile == fileName && _isPlaying) {
        // Same track clicked while playing -> Pause it
        await _audioPlayer.pause();
      } else if (_currentlyPlayingFile == fileName && !_isPlaying) {
        // Same track clicked while paused -> Resume it
        await _audioPlayer.resume();
      } else {
        // Completely different track clicked -> Stop old track, start new track
        await _audioPlayer.stop();
        _currentlyPlayingFile = fileName;
        await _audioPlayer.play(AssetSource('audio/$fileName'));
      }
    } catch (e) {
      debugPrint("Audio Playback Error: $e");
    }
  }

  @override
  void dispose() {
    // Release system memory and stop audio when navigating away from this screen
    _audioPlayer.dispose();
    super.dispose();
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
          "Meditation",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF6D8B74),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Daily Calm",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "10 Minute\nMeditation",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 18),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF6D8B74),
                        ),
                        onPressed: () {
                          // Optional: Bind the main banner to a file if desired
                          _toggleAudio("morning_focus.mp3");
                        },
                        child: const Text("Start"),
                      ),
                    ],
                  ),
                  const Icon(
                    Icons.spa,
                    size: 70,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "Popular Sessions",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Connected UI to the actual filenames inside assets/audio/
            meditationTile("Stress Relief", "8 min", Icons.self_improvement, "stress_relief.mp3"),
            meditationTile("Deep Sleep", "12 min", Icons.nightlight_round, "deep_sleep.mp3"),
            meditationTile("Morning Focus", "10 min", Icons.wb_sunny_outlined, "morning_focus.mp3"),
            meditationTile("Anxiety Relief", "15 min", Icons.favorite_border, "anxiety_relief.mp3"),
          ],
        ),
      ),
    );
  }

  Widget meditationTile(String title, String duration, IconData icon, String audioFile) {
    // Check if this specific tile is currently running active audio
    final bool isThisTrackPlaying = _currentlyPlayingFile == audioFile && _isPlaying;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFFE7EFE8),
            child: Icon(icon, color: const Color(0xFF6D8B74)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          // Interactive Action Button
          GestureDetector(
            onTap: () => _toggleAudio(audioFile),
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF6D8B74),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(
                isThisTrackPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}