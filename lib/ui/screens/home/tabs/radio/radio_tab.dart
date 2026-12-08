import 'dart:math' as math;

import 'package:flutter/material.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  static const Color gold = Color(0xFFE2BE7F);
  static const Color dark = Color(0xFF202020);

  bool isRadioSelected = true;
  int? playingIndex = 1;
  bool isMuted = false;

  final List<String> radios = [
    'Radio Ibrahim Al-Akdar',
    'Radio Al-Qaria Yassen',
    'Radio Ahmed Al-trabulsi',
    'Radio Addokali Mohammad Alalim',
  ];

  final List<String> reciters = [
    'Ibrahim Al-Akdar',
    'Akram Alalaqmi',
    'Majed Al-Enezi',
    'Malik shaibat Alhamed',
  ];

  @override
  Widget build(BuildContext context) {
    final items = isRadioSelected ? radios : reciters;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          // Radio / Reciters buttons
          Row(
            children: [
              Expanded(
                child: _buildTabButton(
                  title: 'Radio',
                  selected: isRadioSelected,
                  onTap: () {
                    setState(() {
                      isRadioSelected = true;
                      playingIndex = 1;
                    });
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildTabButton(
                  title: 'Reciters',
                  selected: !isRadioSelected,
                  onTap: () {
                    setState(() {
                      isRadioSelected = false;
                      playingIndex = 1;
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Radio cards
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: items.length,
              separatorBuilder: (context, index) {
                return const SizedBox(height: 12);
              },
              itemBuilder: (context, index) {
                final isPlaying = playingIndex == index;

                return Container(
                  height: 120,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: gold,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: RadioCardPainter(showWave: isPlaying),
                        ),
                      ),

                      Column(
                        children: [
                          const SizedBox(height: 15),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              items[index],
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: dark,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Spacer(),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    playingIndex = isPlaying ? null : index;
                                  });
                                },
                                icon: Icon(
                                  isPlaying
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  color: dark,
                                  size: 34,
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    isMuted = !isMuted;
                                  });
                                },
                                icon: Icon(
                                  isMuted
                                      ? Icons.volume_off_rounded
                                      : Icons.volume_up_rounded,
                                  color: dark,
                                  size: 25,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? gold : dark.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? dark : Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// Decorative card background
class RadioCardPainter extends CustomPainter {
  final bool showWave;

  RadioCardPainter({required this.showWave});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFAA8851).withValues(alpha: 0.37);

    if (showWave) {
      // Wave bars
      for (int i = 0; i < 65; i++) {
        final x = i * size.width / 64;
        final barHeight =
            9 +
            32 *
                (0.5 + 0.5 * math.sin(i * 0.9)) *
                (0.5 + 0.5 * math.cos(i * 0.31));

        canvas.drawRect(
          Rect.fromLTWH(x, size.height - barHeight, 2, barHeight),
          paint,
        );
      }
    } else {
      // Mosque silhouette
      final bottom = size.height;

      for (int i = 0; i < 9; i++) {
        final x = (i + 0.5) * size.width / 9;
        final buildingWidth = size.width / 14;
        final buildingHeight = 12.0 + (i % 3) * 9.0;

        canvas.drawRect(
          Rect.fromLTWH(
            x - buildingWidth / 2,
            bottom - buildingHeight,
            buildingWidth,
            buildingHeight,
          ),
          paint,
        );

        final dome = Path()
          ..moveTo(x - buildingWidth / 2, bottom - buildingHeight)
          ..quadraticBezierTo(
            x,
            bottom - buildingHeight - 18,
            x + buildingWidth / 2,
            bottom - buildingHeight,
          )
          ..close();

        canvas.drawPath(dome, paint);

        canvas.drawRect(
          Rect.fromLTWH(x - 1.5, bottom - buildingHeight - 22, 3, 12),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant RadioCardPainter oldDelegate) {
    return oldDelegate.showWave != showWave;
  }
}
