import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_assets.dart';
import 'package:islami_app/cores/app_colors.dart';
import 'package:islami_app/cores/app_size.dart';
import 'package:islami_app/cores/app_styles.dart';
import 'package:islami_app/ui/screens/home/tabs/hadeth/hadeth_tab.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/quran_tab.dart';
import 'package:islami_app/ui/screens/home/tabs/radio/radio_tab.dart';
import 'package:islami_app/ui/screens/home/tabs/time/time_tab.dart';
import 'package:islami_app/ui/screens/home/tabs/sebha/sebha_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Widget> tabslist = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  List<String> backgroundImageslist = [
    AppAssets.quran,
    AppAssets.hadeth,
    AppAssets.sebha,
    AppAssets.radio,
    AppAssets.time,
  ];

  List<String> tabNames = ['Quran', 'Hadeth', 'Sebha', 'Radio', 'Time'];

  @override
  Widget build(BuildContext context) {
    var screenWidth = context.width;
    var screenHeight = context.height;

    return Scaffold(
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: AppColors.primaryColor),

        child: BottomNavigationBar(
          currentIndex: selectedIndex,

          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
            print(selectedIndex);
          },

          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.blackColor,
          selectedLabelStyle: AppStyles.bold12white,

          backgroundColor: AppColors.primaryColor,
          type: BottomNavigationBarType.fixed,

          showSelectedLabels: true,
          showUnselectedLabels: false,

          items: [
            _buildBottomNavBarItem(icon: AppAssets.icquran, label: 'Quran'),
            _buildBottomNavBarItem(icon: AppAssets.ichadeth, label: 'Hadeth'),
            _buildBottomNavBarItem(icon: AppAssets.icsebha, label: 'Sebha'),
            _buildBottomNavBarItem(icon: AppAssets.icradio, label: 'Radio'),
            _buildBottomNavBarItem(icon: AppAssets.ictime, label: 'Time'),
          ],
        ),
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(backgroundImageslist[selectedIndex], fit: BoxFit.cover),

          SafeArea(
            child: Column(
              spacing: context.height * 0.02,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: screenHeight * 0.025),
                  child: Image.asset(
                    AppAssets.logo,
                    width: screenWidth * 0.60,
                    fit: BoxFit.contain,
                  ),
                ),

                Expanded(child: tabslist[selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavBarItem({
    required String icon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: ImageIcon(AssetImage(icon)),

      activeIcon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.transparentColor,
          borderRadius: BorderRadius.circular(66),
        ),
        child: ImageIcon(AssetImage(icon)),
      ),

      label: label,
    );
  }
}
