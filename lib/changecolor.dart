import 'dart:math';
import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  final Random random = Random();

  int r = 255, g = 0, b = 0;

  int directionIndex = 0;

  final List<Map<String, dynamic>> directions = [
    {
      'name': 'Vertical',
      'begin': Alignment.topCenter,
      'end': Alignment.bottomCenter,
    },
    {
      'name': 'Horizontal',
      'begin': Alignment.centerLeft,
      'end': Alignment.centerRight,
    },
    {
      'name': 'Left-Right',
      'begin': Alignment.topLeft,
      'end': Alignment.bottomRight,
    },
    {
      'name': 'Right-Left',
      'begin': Alignment.topRight,
      'end': Alignment.bottomLeft,
    },
  ];

  void changeColor() {
    setState(() {
      r = random.nextInt(256);
      g = random.nextInt(256);
      b = random.nextInt(256);
    });
  }

  void changeDirection() {
    setState(() {
      directionIndex = random.nextInt(directions.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color currentColor = Color.fromRGBO(r, g, b, 1);
    final currentDir = directions[directionIndex];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: currentDir['begin'],
            end: currentDir['end'],
            colors: [currentColor, currentColor.withOpacity(0.0), currentColor],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: changeColor,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white, width: 2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Change Color',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 10),

              Text(
                'Red: $r   Green: $g   Blue: $b',
                style: const TextStyle(
                  fontSize: 17,
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              OutlinedButton(
                onPressed: changeDirection,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white, width: 2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Change Direction',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 10),

              Text(
                'Direction: ${currentDir['name']}',
                style: const TextStyle(
                  fontSize: 17,
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
