import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class SleepScreen extends StatefulWidget {
  const SleepScreen({super.key});

  @override
  State<SleepScreen> createState() => _SleepScreenState();
}

class _SleepScreenState extends State<SleepScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _currentlyPlaying;
  bool _isPlaying = false;

  final List<Map<String, String>> _sounds = [
    {
      'title': 'Rain Sounds',
      'time': '20 min',
      'file': 'assets/audio/rain_sounds.mp3'
    },
    {
      'title': 'Ocean Waves',
      'time': '15 min',
      'file': 'assets/audio/ocean_waves.mp3'
    },
    {
      'title': 'Night Forest',
      'time': '30 min',
      'file': 'assets/audio/night_forest.mp3'
    },
  ];

  Future<void> _playPause(String file, String title) async {
    try {
      if (_currentlyPlaying == title && _isPlaying) {
        await _audioPlayer.pause();
        setState(() => _isPlaying = false);
      } else {
        if (_isPlaying) {
          await _audioPlayer.stop();
        }

        // Standard asset method works perfectly once the files exist in the tree
        await _audioPlayer.setAsset(file);
        await _audioPlayer.play();

        setState(() {
          _currentlyPlaying = title;
          _isPlaying = true;
        });
      }
    } catch (e) {
      debugPrint("Audio Playback Error: $e");
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F4EC),
        title: const Text("Sleep"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Sleep Sounds 🌙",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            ..._sounds.map((sound) => sleepTile(
              sound['title']!,
              sound['time']!,
              sound['file']!,
            )),
          ],
        ),
      ),
    );
  }

  Widget sleepTile(String title, String time, String file) {
    final isThisPlaying = _currentlyPlaying == title && _isPlaying;
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                time,
                style: const TextStyle(
                  color: Colors.black54,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () => _playPause(file, title),
            icon: Icon(
              isThisPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
              size: 36,
              color: const Color(0xFF6B8F71),
            ),
          ),
        ],
      ),
    );
  }
}