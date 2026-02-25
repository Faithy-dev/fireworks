import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class FireworkScreen extends StatefulWidget {
  const FireworkScreen({super.key});

  @override
  State<FireworkScreen> createState() => _FireworkScreenState();
}

class _FireworkScreenState extends State<FireworkScreen> {
  List<Particle> particles = [];
  Timer? timer;

  void createFirework(Offset position) {
    final random = Random();
    particles.clear();

   
    for (int i = 0; i < 40; i++) {
      particles.add(
        Particle(
          x: position.dx,
          y: position.dy,
          dx: random.nextDouble() * 6 - 3,
          dy: random.nextDouble() * 6 - 3,
          color: Colors.primaries[random.nextInt(Colors.primaries.length)],
        ),
      );
    }

   
    timer?.cancel();
    timer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      setState(() {
        for (var p in particles) {
          p.update();
        }
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        createFirework(details.localPosition);
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: particles.map((p) {
            return Positioned(
              left: p.x,
              top: p.y,
              child: Opacity(
                opacity: p.life,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: p.color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class Particle {
  double x;
  double y;
  double dx;
  double dy;
  double life = 1.0;
  Color color;

  Particle({
    required this.x,
    required this.y,
    required this.dx,
    required this.dy,
    required this.color,
  });

  void update() {
    x += dx;
    y += dy;

    dx *= 0.98; 
    dy *= 0.98;

    life -= 0.02; 
    if (life < 0) life = 0;
  }
}
