import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/colors.dart';
import 'common_widget.dart';
import 'font_styles.dart';

// ignore: non_constant_identifier_names
PreferredSize GetAppBar(BuildContext context, String title,
    {bool isTransparent = false,
    List<Widget> actionWidgets = const [],
    Function? backButtonCallBack,
    PreferredSizeWidget? bottom,
    Widget? leadingIcon,
    TextStyle? textStyle,
    double? height,
    double? elevation,
    bool? isCenterTitle,
    Widget? child,
    Color? bgColor,
    ShapeBorder? shape}) {
  return PreferredSize(
    preferredSize: Size.fromHeight(height ?? 60.0),
    child: AppBar(
      bottom: bottom,
      elevation: elevation ?? 0.0,
      backgroundColor: bgColor ?? AppColors.backgroundColor,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      centerTitle: isCenterTitle ?? true,
      shape: shape,
      leading: GestureDetector(
        onTap: () {
          if (backButtonCallBack != null) {
            backButtonCallBack();
          } else {
            Get.back();
          }
        },
        child: leadingIcon ?? const Icon(Icons.arrow_back_ios, color: AppColors.appGreyColor),
      ),

      title: child ??
          Container(
            margin: const EdgeInsets.only(left: 10, top: 15, bottom: 15, right: 10),
            child: commonText(
              title,
              textAlign: TextAlign.center,
              style: textStyle ?? black17w6000(isArabic: isArabic(title)),
              // style: black22w700,
            ),
          ),
      actions: actionWidgets,
      // actions: actions != null ? actions : null,
    ),
  );
}
