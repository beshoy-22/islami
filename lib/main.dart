import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_theme.dart';

import 'package:islami_app/ui/screens/home/sura_details_screen/sura_details_screen.dart';
import 'package:islami_app/ui/screens/splash/splash_screen.dart';
import 'package:islami_app/ui/screens/intro/intro_screen.dart';
import 'package:islami_app/ui/screens/home/home_screen.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/splash',

      routes: {
        '/splash': (context) => const SplashScreen(),
        '/intro': (context) => const IntroScreen(),
        '/home': (context) => const HomeScreen(),
        '/sura_details': (context) => const SuraDetailsScreen(),
      },

      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
