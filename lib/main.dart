import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const BalloonGame());
}

class BalloonGame extends StatelessWidget {
  const BalloonGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Balloon Pop Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.red),
      home: const GameHome(),
    );
  }
}

class GameHome extends StatefulWidget {
  const GameHome({super.key});

  @override
  State<GameHome> createState() => _GameHomeState();
}

class _GameHomeState extends State<GameHome> {
  double balloonX = 0.0;
  double balloonY = 1.2; // Start below the screen
  double speed = 0.02;
  int score = 0;
  int level = 1;
  Timer? timer;
  final Random random = Random();

  void startBalloon() {
    balloonY = 1.2;
    balloonX = random.nextDouble() * 1.8 - 0.9; // Random horizontal position
    timer?.cancel();
    timer = Timer.periodic(const Duration(milliseconds: 50), (t) {
      setState(() {
        balloonY -= speed;
        if (balloonY < -0.2) {
          balloonY = 1.2;
          balloonX = random.nextDouble() * 1.8 - 0.9;
        }
      });
    });
  }

  void popBalloon() {
    setState(() {
      score++;
      balloonY = 1.2;
      balloonX = random.nextDouble() * 1.8 - 0.9;

      if (score % 5 == 0) {
        speed *= 2; // Double the speed every 5 balloons
        level++;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startBalloon();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Balloon Pop Game - Level $level'),
      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment(balloonX, balloonY),
            child: GestureDetector(
              onTap: popBalloon,
              child: Container(
                width: 60,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            child: Text(
              'Score: $score',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
