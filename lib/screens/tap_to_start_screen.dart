import 'package:flutter/material.dart';
import 'character_selection_screen.dart';

// 1️⃣ Tap to Start Screen
class TapToStartScreen extends StatelessWidget {
  const TapToStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CharacterSelectionScreen()),
          );
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.black,
          child: const Center(
            child: Text(
              "Tap to Start",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
} 