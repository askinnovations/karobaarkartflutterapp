// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:flutter/material.dart';

class AppColors {
  static const Color white = Color(0xffffffff);
  static const Color black = Color(0xff000000);
  static const Color primaryColor = Color(0xff264E81);
  static const Color buttonColor = Color(0xff0C59EA);
  static const Color greenColor = Color(0xff75BF16);
  static const Color greyColor =  Color(0xff1D1617);
  static const Color grey737f8a = Color(0xffF7F5FA);
  static const Color textColor = Color(0xff000000);
  static const Color headingColor = Color(0xffA0A7B0);
  static const Color appGreyColor = Color(0xffEDEDED);
  static const Color greyText = Color(0xff2828284d);
  static const Color colorF7F8F8 = Color(0xffF7F8F8);
  static const Color colorEFEEF0 = Color(0xffefeef0);
  static const Color color7B6F72 = Color(0xff7B6F72);
  static const Color color78828A = Color(0xff78828A);
  static const Color colorF5F5F5 = Color(0xffF5F5F5);
  static const Color colorC4C4C4 = Color(0xffC4C4C4);
  static const Color colorEC6F25 = Color(0xffEC6F25);
  static const Color colorE90E00 = Color(0xffE90E00);
  static const Color redColor = Color(0xffE90E00);
  static const Color color1F1F1F = Color(0xff1F1F1F);
  static const Color tcardColor = Color(0xffF4F4F4);
  static const Color welcomeColor = Color(0xff172671);
  static const Color primaryBlue = Color(0xffF7F8F8);
  static const Color fieldColor = Color(0xffF7F8F8);

  static const Color transparentColor = Colors.transparent;
  static const Color backgroundColor = Color(0xff707070);
  static const Color aapBlueColor = Color(0xff007AFF);
  static const Color appBackgroundColor = Color(0xffF8F8F8);

  static LinearGradient blackGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      AppColors.black.withOpacity(0.4),
      AppColors.black.withOpacity(0.6),
      AppColors.black.withOpacity(0.7),
    ],
  );
}
