import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_size.dart';
import 'package:islami_app/cores/app_styles.dart';
import 'package:islami_app/cores/app_routes.dart';
import 'package:islami_app/cores/model/quran_resources.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/search_widget/sura_item.dart';

class SuraList extends StatelessWidget {
  const SuraList({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Sura List', style: AppStyles.bold16white),

        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,

          itemBuilder: (BuildContext context, int index) {
            return InkWell(
              onTap: () {
                Navigator.of(
                  context,
                ).pushNamed(AppRoutes.suraDetailsRouteName, arguments: index);
              },
              child: SuraItem(index: index),
            );
          },

          separatorBuilder: (BuildContext context, int index) {
            return Divider(
              thickness: 2,
              height: height * 0.04,
              indent: width * 0.06,
              endIndent: width * 0.06,
              color: const Color.fromARGB(255, 255, 255, 255),
            );
          },

          itemCount: QuranResources.arabicQuranSuralist.length,
        ),
      ],
    );
  }
}
