// lib/screens/petitions_screen.dart
import 'package:flutter/material.dart';

class PetitionsScreen extends StatelessWidget {
  const PetitionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Petitions'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Column(
            children: [
              Expanded(
                child: Center(
                  child: Image.network('https://images.unsplash.com/photo-1517765952925-5e04a4b1f414', fit: BoxFit.cover),
                ),
              ),
              // Your media player controls here
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    Icon(Icons.skip_previous),
                    Icon(Icons.play_circle_fill, size: 50),
                    Icon(Icons.skip_next),
                  ],
                ),
              ),
            ],
            ),
        );
    }
}