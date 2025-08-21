
import 'package:flutter/material.dart';

class CrosswordScreen extends StatelessWidget {
  const CrosswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Crossword'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Column(
            children: [
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    childAspectRatio: 1.0,
                    crossAxisSpacing: 10.0,
                    mainAxisSpacing: 10.0,
                  ),
                  itemCount: 30, // 6 rows of 5
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(border: Border.all()),
                      child: const Center(child: Text('')),
                    );
                  },
                ),
              ),
              // The keyboard
              Container(
                padding: const EdgeInsets.all(8),
                child: Image.asset('assets/keyboard.png'), // Placeholder for keyboard UI
              ),
            ],
            ),
        );
    }
}