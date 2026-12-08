import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_colors.dart';
import 'package:islami_app/cores/app_styles.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: AppStyles.bold20white,
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        hintText: 'sura name',
        hintStyle: AppStyles.bold16white,

        prefixIcon: Padding(
          padding: const EdgeInsets.all(12),
          child: Image.asset(
            'assets/icons/ic_quransearch.png',
            width: 24,
            height: 24,
          ),
        ),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),

        enabledBorder: buildDecoratedBorder(),
        focusedBorder: buildDecoratedBorder(),
        border: buildDecoratedBorder(),
      ),
    );
  }

  OutlineInputBorder buildDecoratedBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(width: 2, color: AppColors.primaryColor),
    );
  }
}
