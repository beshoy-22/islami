import 'package:flutter/material.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  static const Color gold = Color(0xFFE2BE7F);
  static const Color dark = Color(0xFF202020);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Prayer Time panel
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
            decoration: BoxDecoration(
              color: gold,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _dateBox('16 Jul,\n2024'),

                    const Column(
                      children: [
                        Text(
                          'Pray Time',
                          style: TextStyle(
                            color: dark,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Tuesday',
                          style: TextStyle(
                            color: dark,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    _dateBox('09 Muh,\n1446'),
                  ],
                ),

                const SizedBox(height: 18),

                // Horizontal prayer times
                SizedBox(
                  height: 110,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      _PrayerTimeCard(
                        name: 'Dhuhr',
                        time: '01:01',
                        period: 'PM',
                      ),
                      _PrayerTimeCard(
                        name: 'ASr',
                        time: '04:38',
                        period: 'PM',
                        selected: true,
                      ),
                      _PrayerTimeCard(
                        name: 'Maghrib',
                        time: '07:57',
                        period: 'PM',
                      ),
                      _PrayerTimeCard(
                        name: 'Isha',
                        time: '09:25',
                        period: 'PM',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Expanded(
                      child: Text(
                        'Next Pray - 02:32',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: dark,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(Icons.volume_off_rounded, color: dark, size: 23),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Azkar',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 14),

          // Azkar cards
          const Row(
            children: [
              Expanded(
                child: _AzkarCard(
                  title: 'Evening Azkar',
                  imagePath: 'assets/images/Evening Azkar.png',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _AzkarCard(
                  title: 'Morning Azkar',
                  imagePath: 'assets/images/Morning Azkar.png',
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _dateBox(String date) {
    return Container(
      width: 76,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF9E7C42),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        date,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
      ),
    );
  }
}

class _PrayerTimeCard extends StatelessWidget {
  final String name;
  final String time;
  final String period;
  final bool selected;

  const _PrayerTimeCard({
    required this.name,
    required this.time,
    required this.period,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: selected ? 96 : 84,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF3B352B), Color(0xFF87795F)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            style: TextStyle(
              color: Colors.white,
              fontSize: selected ? 15 : 13,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            time,
            style: TextStyle(
              color: Colors.white,
              fontSize: selected ? 25 : 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            period,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _AzkarCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const _AzkarCard({required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    // Evening Azkar image already has a border and title
    if (title == 'Evening Azkar') {
      return SizedBox(
        height: 185,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.asset(
            imagePath,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
      );
    }

    // Morning Azkar
    return Container(
      height: 185,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF202020),
        border: Border.all(color: const Color(0xFFE2BE7F), width: 1.5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Expanded(
            child: Image.asset(
              imagePath,
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 10),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              maxLines: 1,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 6),
        ],
      ),
    );
  }
}
