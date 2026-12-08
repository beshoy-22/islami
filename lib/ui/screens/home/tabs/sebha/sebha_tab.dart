import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_colors.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int count = 0;
  int totalTaps = 0;
  int zekrIndex = 0;

  final List<String> azkar = ['سبحان الله', 'الحمد لله', 'الله أكبر'];

  void onSebhaTap() {
    setState(() {
      count++;
      totalTaps++;

      if (count == 33) {
        count = 0;
        zekrIndex = (zekrIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final ringSize = math.min(
          constraints.maxWidth * 0.80,
          constraints.maxHeight * 0.56,
        );

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 12),

              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onSebhaTap,
                child: SizedBox(
                  width: ringSize,
                  height: ringSize + 40,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        top: 40,
                        child: AnimatedRotation(
                          turns: totalTaps / 33,
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          child: SebhaRing(size: ringSize),
                        ),
                      ),

                      Positioned(
                        top: 0,
                        child: Transform.rotate(
                          angle: -0.3,
                          child: Icon(
                            Icons.touch_app_rounded,
                            color: AppColors.primaryColor,
                            size: 60,
                          ),
                        ),
                      ),

                      Positioned(
                        top: 40,
                        left: 0,
                        right: 0,
                        height: ringSize,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              azkar[zekrIndex],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 18),

                            Text(
                              '$count',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class SebhaRing extends StatelessWidget {
  final double size;

  const SebhaRing({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    final beadSize = size * 0.10;
    final radius = size * 0.39;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: List.generate(33, (index) {
          final angle = (2 * math.pi * index / 33) - math.pi / 2;

          final left = size / 2 + radius * math.cos(angle) - beadSize / 2;

          final top = size / 2 + radius * math.sin(angle) - beadSize / 2;

          return Positioned(
            left: left,
            top: top,
            child: Container(
              width: beadSize,
              height: beadSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  center: const Alignment(-0.4, -0.4),
                  radius: 0.9,
                  colors: [
                    index == 0 ? Colors.white : const Color(0xFFFFE6A3),
                    AppColors.primaryColor,
                    const Color(0xFF9A6A29),
                  ],
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 3,
                    offset: Offset(1, 2),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
