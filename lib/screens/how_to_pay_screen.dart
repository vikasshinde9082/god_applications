
import 'package:flutter/material.dart';

class HowToPlayScreen extends StatelessWidget {
  const HowToPlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HOW TO PLAY'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Guess the word in 6 tries.', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text(
              'The color of the tiles will change to show how close your guess was to the word.',
            ),
            SizedBox(height: 20),
            Text('Examples', style: TextStyle(fontWeight: FontWeight.bold)),
            // Your examples using colored containers
            // ...
          ],
        ),
      ),
    );
  }
}

// To show this as a dialog from the crossword screen
void showHowToPlay(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(child: const HowToPlayScreen());
    },
  );
}
