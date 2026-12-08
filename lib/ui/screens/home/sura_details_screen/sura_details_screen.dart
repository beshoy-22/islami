import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_assets.dart';
import 'package:islami_app/cores/app_colors.dart';
import 'package:islami_app/cores/app_styles.dart';
import 'package:islami_app/cores/model/quran_resources.dart';

class SuraDetailsScreen extends StatelessWidget {
  const SuraDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int index = ModalRoute.of(context)!.settings.arguments as int;

    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.primaryColor),
        title: Text(
          QuranResources.englishQuranSuralist[index],
          style: AppStyles.bold20primary,
        ),
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.detailsbg, fit: BoxFit.fill),

          SafeArea(
            child: Column(
              children: [
                SizedBox(height: height * 0.08),

                Text(
                  QuranResources.arabicQuranSuralist[index],
                  style: AppStyles.bold20primary,
                  textAlign: TextAlign.center,
                ),

                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
