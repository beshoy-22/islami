import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: const Color(0xFF202020),

      rawPages: [
        for (int i = 1; i <= 5; i++)
          SizedBox.expand(
            child: Image.asset(
              'assets/images/intro screen/Intro Screen ($i).png',
              fit: BoxFit.contain,
            ),
          ),
      ],

      isProgress: false,
      showBackButton: true,
      showSkipButton: false,

      back: const Text(
        'Back',
        style: TextStyle(color: Color(0xFFE2BE7F), fontSize: 14),
      ),

      next: const Text(
        'Next',
        style: TextStyle(color: Color(0xFFE2BE7F), fontSize: 14),
      ),

      done: const Text(
        'Finish',
        style: TextStyle(color: Color(0xFFE2BE7F), fontSize: 14),
      ),

      controlsPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),

      onDone: () {
        Navigator.pushReplacementNamed(context, '/home');
      },
    );
  }
}
