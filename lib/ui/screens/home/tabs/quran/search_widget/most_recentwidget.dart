import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_size.dart';
import 'package:islami_app/cores/app_colors.dart';
import 'package:islami_app/cores/app_styles.dart';

class MostRecentWidget extends StatelessWidget {
  const MostRecentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Most Recent', style: AppStyles.bold16white),

        SizedBox(height: height * 0.01),

        SizedBox(
          height: height * 0.18,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,

            itemBuilder: (context, index) {
              return Container(
                width: width * 0.65,

                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02,
                  vertical: height * 0.02,
                ),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.primaryColor,
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Al-Anbiya',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        Text(
                          'الأنبياء',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        Text(
                          '112 verses',
                          style: TextStyle(fontSize: 12, color: Colors.black),
                        ),
                      ],
                    ),

                    Image.asset(
                      'assets/images/img_most_recent.png',
                      width: width * 0.25,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              );
            },

            separatorBuilder: (context, index) {
              return SizedBox(width: width * 0.02);
            },

            itemCount: 20,
          ),
        ),
      ],
    );
  }
}
