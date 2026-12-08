import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_size.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/search_widget/most_recentwidget.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/search_widget/search_widget.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/search_widget/sura_list.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = context.width;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SearchWidget(),
            const MostRecentWidget(),
            const SuraList(),
          ],
        ),
      ),
    );
  }
}
