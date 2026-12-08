import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/intro');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202020),

      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash screen/Splash_Screen.png',

          width: double.infinity,
          height: double.infinity,

          fit: BoxFit.cover,

          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Text(
                'Splash image not found',
                style: TextStyle(color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }
}
