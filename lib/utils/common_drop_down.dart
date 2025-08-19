import 'package:flutter/material.dart';
import 'package:karobarkart/utils/utils.dart';

import 'common_widget.dart';

// ignore: non_constant_identifier_names
Widget GetDropDown({
  String? selectedValue,
  required List<String> selectionData,
  Function? callback,
  double height = 50,
  String hint = "",
  Color? filledColor,
  EdgeInsetsGeometry? padding,
  double? borderRadius,
  Border? border,
  TextStyle? textStyle,
}) {
  return Container(
    decoration: BoxDecoration(
        border: border ?? Border.all(color: AppColors.grey737f8a.withOpacity(0.5)),
        color: filledColor ?? Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius ?? 12.0)),
    padding: padding ?? const EdgeInsets.only(right: 12),
    child: Row(
      children: [
        Expanded(
          child: Padding(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 8, vertical: 4).copyWith(right: 0),
            child: DropdownButton<String>(
              isExpanded: true,
              value: selectedValue,
              icon: const Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.grey737f8a),
              iconSize: 22,
              elevation: 16,
              borderRadius: BorderRadius.circular(12),
              style: textStyle ?? black17w400(isArabic: isArabic(selectedValue ?? "")).copyWith(fontSize: 15),
              underline: Container(height: 0, color: Colors.transparent),
              onChanged: (String? newValue) {
                // selectedValue = newValue!;
                callback!(newValue);
              },
              hint: commonText(hint, style: grey14w500(isArabic: isArabic(hint))),
              dropdownColor: AppColors.white,
              items: selectionData.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: commonText(value),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget getDropDownField({
  String? selectedValue,
  required List<String> selectionData,
  required Function callback,
  String? hint,
  double? maxHeight,
  Color? filledColor,
  EdgeInsetsGeometry? contentPadding,
  InputBorder? border,
  TextStyle? textStyle,TextStyle? hintStyle,
  Widget? prefixIcon
}) {
  return DropdownButtonFormField(
    dropdownColor: AppColors.white,
    menuMaxHeight: maxHeight ?? 250,
    hint: commonText(hint ?? "Select", style: hintStyle?? white16w500(isArabic: isArabic(hint ?? "Select")).copyWith(color: AppColors.grey737f8a)),
    value: selectedValue,
    style: textStyle ?? black17w400(isArabic: isArabic(selectedValue ?? '')).copyWith(fontSize: 15),
    icon: const Icon(Icons.keyboard_arrow_down,),
    decoration: InputDecoration(
      fillColor: filledColor ?? Colors.transparent,
      filled: false,
      focusColor: AppColors.white,
      contentPadding: contentPadding ?? const EdgeInsets.fromLTRB(13, 16, 13, 16),
      border: border ?? outLineBorderStyle,
      enabledBorder: border ?? outLineBorderStyle,
      focusedBorder: border ?? textFieldBorderStyle,
      disabledBorder: border ?? outLineBorderStyle,
      errorBorder: errorBorder,
      prefixIcon: prefixIcon,
    ),
    items: selectionData.map<DropdownMenuItem<String>>((String value) {
      return DropdownMenuItem<String>(value: value, child: commonText(value, style: black14w400(isArabic: isArabic(value))));
    }).toList(),
    onChanged: (value) {
      callback(value);
    },
  );
}
