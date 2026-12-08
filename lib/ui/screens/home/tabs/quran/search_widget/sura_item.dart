import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_assets.dart';
import 'package:islami_app/cores/app_size.dart';
import 'package:islami_app/cores/app_styles.dart';
import 'package:islami_app/cores/model/quran_resources.dart';

class SuraItem extends StatelessWidget {
  final int index;

  const SuraItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var width = context.width;

    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                AppAssets.vector,
                width: width * 0.11,
                height: width * 0.11,
                fit: BoxFit.contain,
              ),
              Text('${index + 1}', style: AppStyles.bold16white),
            ],
          ),

          SizedBox(width: width * 0.03),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  QuranResources.englishQuranSuralist[index],
                  style: AppStyles.bold20white,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                Text(
                  '${QuranResources.ayanumberlist[index]} Verses',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: width * 0.02),

          Text(
            QuranResources.arabicQuranSuralist[index],
            style: AppStyles.bold20white,
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }
}
