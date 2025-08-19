// ignore_for_file: non_constant_identifier_names, duplicate_ignore

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:karobarkart/utils/utils.dart';

import 'common_widget.dart';

OutlineInputBorder textFieldBorderStyle = OutlineInputBorder(borderSide: const BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(15.0));
OutlineInputBorder outLineBorderStyle = OutlineInputBorder(borderSide: const BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(15.0));
UnderlineInputBorder errorBorder = UnderlineInputBorder(borderSide: const BorderSide(color: Colors.red), borderRadius: BorderRadius.circular(0.0));

// ignore: non_constant_identifier_names
// class GetTextField extends StatefulWidget {
//   TextStyle? textStyle;
//   int? maxLength;
//   String? fieldTitleText;
//   String hintText;
//   bool? isPassword;
//   TextEditingController? textEditingController;
//   Function? validationFunction;
//   Function? onSavedFunction;
//   Function? onFieldSubmit;
//   TextInputType? keyboardType;
//   Function? onEditingComplete;
//   Function? onTapFunction;
//   Function? onChangedFunction;
//   TextAlign? align;
//
//   TextInputAction? inputAction;
//   List<TextInputFormatter>? inputFormatter;
//   bool? isEnabled;
//   int? errorMaxLines;
//
//   // String? initialText = "";
//   int? maxLine;
//   FocusNode? textFocusNode;
//   GlobalKey<FormFieldState>? key;
//   bool? isReadOnly;
//   Widget? suffixIcon;
//   Widget? preFixIcon;
//   bool? isFilled;
//   Color? filledColor;
//   RxBool? showPassword;
//   EdgeInsetsGeometry? contentPadding;
//   ScrollController? scrollController;
//   TextStyle? hintStyle;
//   OutlineInputBorder? outlineInputBorder;
//   UnderlineInputBorder? underlineInputBorder;
//   String? label;
//   String? title;
//   MaxLengthEnforcement? maxLengthEnforcement;
//   TextStyle? labelTextStyle;
//   bool? showSuffixIcon;
//   bool? passwordVisible;
//   Color? cursorColor;
//
//   GetTextField({
//     super.key,
//     this.textStyle,
//     required this.hintText,
//     this.hintStyle,
//     this.title,
//     this.contentPadding,
//     this.align,
//     this.cursorColor,
//     this.errorMaxLines,
//     this.fieldTitleText,
//     this.filledColor,
//     this.inputAction,
//     this.inputFormatter,
//     this.isEnabled,
//     this.isFilled,
//     this.isPassword,
//     this.isReadOnly,
//     this.keyboardType,
//     this.validationFunction,
//     this.underlineInputBorder,
//     this.textFocusNode,
//     this.textEditingController,
//     this.suffixIcon,
//     this.showSuffixIcon,
//     this.showPassword,
//     this.scrollController,
//     this.preFixIcon,
//     this.passwordVisible,
//     this.outlineInputBorder,
//     this.onTapFunction,
//     this.onSavedFunction,
//     this.onFieldSubmit,
//     this.onEditingComplete,
//     this.onChangedFunction,
//     this.maxLine,
//     this.maxLengthEnforcement,
//     this.maxLength,
//     this.labelTextStyle,
//     this.label,
//   });
//
//   @override
//   State<GetTextField> createState() => _GetTextFieldState();
// }
//
// class _GetTextFieldState extends State<GetTextField> {
//   // final multiStyleController = MultiStyleTextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     widget.textEditingController?.addListener(() {
//       setState(() {
//         // multiStyleController.text = widget.textEditingController?.text ?? "";
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // showLog('widget.textEditingController?.text ${multiStyleController.text}');
//     return StatefulBuilder(builder: (context, newSetState) {
//       // focusNode.addListener(() {
//       //   if (focusNode.hasFocus) {
//       //     hintText = "";
//       //   } else {
//       //     hintText = hintText;
//       //   }
//       //   newSetState(() {});
//       // });
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (widget.title != null) commonText(widget.title ?? '', style: black17w400(isArabic: isArabic(widget.title ?? ''))),
//           if (widget.title != null) heightBox(),
//           Directionality(
//             textDirection: isArabic(widget.textEditingController?.text ?? "") ? TextDirection.rtl : TextDirection.ltr,
//             child: TextFormField(
//               scrollController: widget.scrollController,
//               maxLength: widget.maxLength,
//
//               maxLengthEnforcement: widget.maxLengthEnforcement ?? MaxLengthEnforcement.truncateAfterCompositionEnds,
//               // for scroll extra while keyboard open
//               // scrollPadding: EdgeInsets.fromLTRB(20, 20, 20, 120),
//               enabled: widget.isEnabled != null && !(widget.isEnabled ?? false) ? false : true,
//               textAlign: widget.align ?? TextAlign.start,
//               showCursor: !(widget.isReadOnly ?? false),
//               onTap: () {
//                 if (widget.onTapFunction != null) {
//                   widget.onTapFunction!();
//                 }
//               },
//               key: widget.key,
//               readOnly: (widget.isReadOnly ?? false),
//               focusNode: widget.textFocusNode /*?? focusNode*/,
//               onChanged: (value) {
//                 // isArabic(textEditingController?.text ?? "");
//                 if (widget.onChangedFunction != null) {
//                   widget.onChangedFunction!(value);
//                 }
//               },
//               onEditingComplete: () {
//                 if (widget.onEditingComplete != null) {
//                   widget.onEditingComplete!();
//                 }
//               },
//
//               validator: (value) {
//                 return widget.validationFunction != null ? widget.validationFunction!(value) : null;
//               },
//               // onSaved: onSavedFunction != null ? onSavedFunction : (value) {},
//               onSaved: (value) {
//                 // ignore: void_checks
//                 return widget.onSavedFunction != null ? widget.onSavedFunction!(value) : hideKeyBoard(context);
//               },
//               onFieldSubmitted: (value) {
//                 // ignore: void_checks
//                 return widget.onFieldSubmit != null ? widget.onFieldSubmit!(value) : hideKeyBoard(context);
//               },
//               maxLines: widget.maxLine ?? 1,
//               keyboardType: widget.keyboardType,
//               // controller: widget.textEditingController,
//               // controller: MultiStyleTextEditingController()..text = widget.textEditingController?.text ?? '',
//               // initialValue: initialText,
//               cursorColor: widget.cursorColor ?? AppColors.black,
//               obscureText: widget.passwordVisible ?? false,
//               textInputAction: widget.inputAction,
//               style: widget.textStyle ?? white16w500(isArabic: isArabic(widget.textEditingController?.text ?? "")),
//               cursorWidth: 1,
//
//               inputFormatters: widget.inputFormatter,
//               decoration: InputDecoration(
//                 errorMaxLines: widget.errorMaxLines ?? 1,
//                 filled: widget.isFilled ?? true,
//                 isDense: true,
//                 counterText: "",
//                 fillColor: widget.filledColor ?? AppColors.white.withOpacity(0.06),
//                 // contentPadding: EdgeInsets.zero,
//                 contentPadding: isArabic(widget.textEditingController?.text ?? "")
//                     ? const EdgeInsets.fromLTRB(0, 20.0, 15, 20.0)
//                     : widget.contentPadding ?? const EdgeInsets.fromLTRB(15.0, 20.0, 10.0, 20.0),
//                 border: widget.underlineInputBorder ?? widget.outlineInputBorder ?? outLineBorderStyle,
//                 focusedBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? textFieldBorderStyle,
//                 disabledBorder: widget.underlineInputBorder ??
//                     widget.outlineInputBorder ??
//                     (widget.isEnabled == false ? outLineBorderStyle : textFieldBorderStyle),
//                 enabledBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? outLineBorderStyle,
//                 errorBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? errorBorder,
//                 focusedErrorBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? errorBorder,
//                 hintText: widget.hintText,
//                 prefixIcon: widget.preFixIcon,
//                 suffixIcon: widget.showSuffixIcon == true
//                     // ignore: prefer_if_null_operators
//                     ? widget.suffixIcon == null
//                         ? (widget.isPassword ?? false)
//                             ? GestureDetector(
//                                 onTap: () {
//                                   newSetState(() {
//                                     widget.passwordVisible = !(widget.passwordVisible ?? false);
//                                   });
//                                 },
//                                 child: (widget.passwordVisible ?? false)
//                                     ? const Icon(CupertinoIcons.eye_slash, color: AppColors.grey737f8a)
//                                     : const Icon(CupertinoIcons.eye, color: AppColors.grey737f8a))
//                             : const SizedBox()
//                         : widget.suffixIcon
//                     : null,
//                 hintStyle: widget.hintStyle ?? grey14w500(isArabic: isArabic(widget.hintText)),
//                 label: widget.label != null ? commonText(widget.label ?? '') : null,
//                 labelStyle: widget.labelTextStyle,
//               ),
//             ),
//           ),
//         ],
//       );
//     });
//   }
// }

// class GetTextField extends FormField<String> {
//   TextStyle? textStyle;
//   int? maxLength;
//   BuildContext context;
//   String? fieldTitleText;
//   String hintText;
//   bool? isPassword;
//   TextEditingController? textEditingController;
//   Function? validationFunction;
//   Function? onSavedFunction;
//   Function? onFieldSubmit;
//   TextInputType? keyboardType;
//   Function? onEditingComplete;
//   Function? onTapFunction;
//   Function? onSubmit;
//   Function? onChangedFunction;
//   TextAlign? align;
//   double? height;
//   TextInputAction? inputAction;
//   List<TextInputFormatter>? inputFormatter;
//   bool? isEnabled;
//   int? errorMaxLines;
//
//   // String? initialText = "";
//   int? maxLine;
//   FocusNode? textFocusNode;
//   GlobalKey<FormFieldState>? key;
//   bool? isReadOnly;
//   Widget? suffixIcon;
//   Widget? suffix;
//   Widget? icon;
//   Widget? preFixIcon;
//   bool? isFilled;
//   Color? filledColor;
//   RxBool? showPassword;
//   EdgeInsetsGeometry? contentPadding;
//   ScrollController? scrollController;
//   TextStyle? hintStyle;
//   OutlineInputBorder? outlineInputBorder;
//   UnderlineInputBorder? underlineInputBorder;
//   String? label;
//   final String? title;
//   final Widget? titleWidget;
//   MaxLengthEnforcement? maxLengthEnforcement;
//   TextStyle? labelTextStyle;
//   bool? showSuffixIcon;
//   bool? passwordVisible;
//   Color? cursorColor;
//
//   GetTextField({
//     Key? key,
//     FormFieldSetter<String>? onSaved,
//     FormFieldValidator<String>? validator,
//     String? initialValue,
//     bool autovalidate = false,
//     this.textStyle,
//     required this.context,
//     required this.hintText,
//     this.hintStyle,
//     this.suffix,
//     this.title,
//     this.height,
//     this.titleWidget,
//     this.contentPadding,
//     this.align,
//     this.cursorColor,
//     this.errorMaxLines,
//     this.fieldTitleText,
//     this.filledColor,
//     this.inputAction,
//     this.inputFormatter,
//     this.isEnabled,
//     this.isFilled,
//     this.isPassword,
//     this.isReadOnly,
//     this.keyboardType,
//     this.validationFunction,
//     this.underlineInputBorder,
//     this.textFocusNode,
//     this.textEditingController,
//     this.suffixIcon,
//     this.showSuffixIcon,
//     this.showPassword,
//     this.scrollController,
//     this.preFixIcon,
//     this.icon,
//     this.passwordVisible,
//     this.outlineInputBorder,
//     this.onTapFunction,
//     this.onSavedFunction,
//     this.onSubmit,
//     this.onFieldSubmit,
//     this.onEditingComplete,
//     this.onChangedFunction,
//     this.maxLine,
//     this.maxLengthEnforcement,
//     this.maxLength,
//     this.labelTextStyle,
//     this.label,
//     // Add any other parameters relevant to your custom field
//   }) : super(
//           key: key,
//           onSaved: onSaved,
//           validator: validator,
//           initialValue: initialValue,
//           autovalidateMode: autovalidate ? AutovalidateMode.always : AutovalidateMode.disabled,
//           builder: (FormFieldState<String> field) {
//             final _CustomDetectableTextFormFieldState state = field as _CustomDetectableTextFormFieldState;
//             return StatefulBuilder(builder: (context, newSetState) {
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /*if (title != null) ?*/
//                   titleWidget ??
//                       (title != null ? commonText(title ?? '', style: black17w400(isArabic: isArabic(title ?? ''))) : const SizedBox(height: 0)),
//                   titleWidget != null
//                       ? heightBox(height: height ?? 6)
//                       : title != null
//                           ? heightBox()
//                           : const SizedBox(height: 0),
//                   Directionality(
//                     textDirection: isArabic(textEditingController?.text ?? "") ? TextDirection.rtl : TextDirection.ltr,
//                     child: DetectableTextField(
//                       scrollController: scrollController,
//                       maxLength: maxLength,
//                       // onSaved: (value) {
//                       //   ignore: void_checks
//                       // return widget.onSavedFunction != null ? widget.onSavedFunction!(value) : hideKeyBoard(context);
//                       // },
//                       // onFieldSubmit: (value) {
//                       // ignore: void_checks
//                       // return onFieldSubmit != null ? onFieldSubmit(value) : hideKeyBoard(context);
//                       // },
//                       maxLengthEnforcement: maxLengthEnforcement ?? MaxLengthEnforcement.truncateAfterCompositionEnds,
//                       // for scroll extra while keyboard open
//                       // scrollPadding: EdgeInsets.fromLTRB(20, 20, 20, 120),
//                       enabled: isEnabled != null && !(isEnabled ?? false) ? false : true,
//                       textAlign: align ?? TextAlign.start,
//                       showCursor: !(isReadOnly ?? false),
//                       onTap: () {
//                         if (onTapFunction != null) {
//                           onTapFunction!();
//                         }
//                       },
//                       onSubmitted: (value) {
//                         if (onSubmit != null) {
//                           onSubmit();
//                         } else {
//                           hideKeyBoard(context);
//                         }
//                         // onFieldSubmit != null ? onFieldSubmit(value) : hideKeyBoard(context);
//                       },
//                       key: key,
//                       readOnly: (isReadOnly ?? false),
//                       focusNode: textFocusNode /*?? focusNode*/,
//                       onChanged: (value) {
//                         // isArabic(textEditingController?.text ?? "");
//                         if (onChangedFunction != null) {
//                           onChangedFunction!(value);
//                         }
//                       },
//                       onEditingComplete: () {
//                         if (onEditingComplete != null) {
//                           onEditingComplete!();
//                         }
//                       },
//                       maxLines: maxLine ?? 1,
//                       keyboardType: keyboardType,
//                       controller: textEditingController,
//                       // controller: MultiStyleTextEditingController()..text = textEditingController?.text ?? '',
//                       // initialValue: initialText,
//                       cursorColor: cursorColor ?? AppColors.black,
//                       obscureText: passwordVisible ?? false,
//                       textInputAction: inputAction,
//                       style: textStyle ?? black17w400(isArabic: isArabic(textEditingController?.text ?? "")),
//                       cursorWidth: 1,
//                       inputFormatters: inputFormatter,
//                       decoration: InputDecoration(
//                         suffix: suffix,
//                         errorMaxLines: errorMaxLines ?? 1,
//                         filled: isFilled ?? true,
//                         isDense: true,
//                         icon: icon,
//                         counterText: "",
//                         fillColor: filledColor ?? AppColors.white.withOpacity(0.06),
//                         // contentPadding: EdgeInsets.zero,
//                         contentPadding: contentPadding ??
//                             (isArabic(textEditingController?.text ?? "")
//                                 ? const EdgeInsets.fromLTRB(0, 20.0, 15, 20.0)
//                                 : const EdgeInsets.fromLTRB(15.0, 20.0, 10.0, 20.0)),
//                         border: underlineInputBorder ?? outlineInputBorder ?? outLineBorderStyle,
//                         focusedBorder: underlineInputBorder ?? outlineInputBorder ?? textFieldBorderStyle,
//                         disabledBorder:
//                             underlineInputBorder ?? outlineInputBorder ?? (isEnabled == false ? outLineBorderStyle : textFieldBorderStyle),
//                         enabledBorder: underlineInputBorder ?? outlineInputBorder ?? outLineBorderStyle,
//                         errorBorder: underlineInputBorder ?? outlineInputBorder ?? errorBorder,
//                         focusedErrorBorder: underlineInputBorder ?? outlineInputBorder ?? errorBorder,
//                         hintText: hintText,
//                         prefixIcon: preFixIcon,
//
//                         suffixIcon: showSuffixIcon == true
//                             // ignore: prefer_if_null_operators
//                             ? suffixIcon == null
//                                 ? (isPassword ?? false)
//                                     ? GestureDetector(
//                                         onTap: () {
//                                           // newSetState(() {
//                                           //   passwordVisible = !(passwordVisible ?? false);
//                                           // });
//                                         },
//                                         child: (passwordVisible ?? false)
//                                             ? const Icon(CupertinoIcons.eye_slash, color: AppColors.grey737f8a)
//                                             : const Icon(CupertinoIcons.eye, color: AppColors.grey737f8a))
//                                     : const SizedBox()
//                                 : suffixIcon
//                             : null,
//                         hintStyle: hintStyle ?? grey14w500(isArabic: isArabic(hintText)),
//                         label: label != null ? commonText(label ?? '') : null,
//                         labelStyle: labelTextStyle,
//                       ),
//                     ),
//                   ),
//                   if (field.hasError)
//                     Padding(
//                       padding: const EdgeInsets.only(top: 5, left: 20),
//                       child: Text(
//                         field.errorText ?? '',
//                         style: const TextStyle(color: AppColors.redColor, fontSize: 12),
//                       ),
//                     ),
//                 ],
//               );
//             });
//           },
//         );
//
//   @override
//   FormFieldState<String> createState() => _CustomDetectableTextFormFieldState();
// }
//
// class _CustomDetectableTextFormFieldState extends FormFieldState<String> {
//   DetectableTextEditingController _controller = DetectableTextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = DetectableTextEditingController(text: value);
//     _controller.addListener(() {
//       // Update the form field value as the user types
//       didChange(_controller.text);
//     });
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _controller.text = value ?? ''; // Ensure the controller's text is set here.
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
// }

// class GetTextField extends StatefulWidget {
//   TextStyle? textStyle;
//   int? maxLength;
//   String? fieldTitleText;
//   String hintText;
//   bool? isPassword;
//   TextEditingController? textEditingController;
//   Function? validationFunction;
//   Function? onSavedFunction;
//   Function? onFieldSubmit;
//   TextInputType? keyboardType;
//   Function? onEditingComplete;
//   Function? onTapFunction;
//   Function? onChangedFunction;
//   TextAlign? align;
//
//   TextInputAction? inputAction;
//   List<TextInputFormatter>? inputFormatter;
//   bool? isEnabled;
//   int? errorMaxLines;
//
//   // String? initialText = "";
//   int? maxLine;
//   FocusNode? textFocusNode;
//   GlobalKey<FormFieldState>? key;
//   bool? isReadOnly;
//   Widget? suffixIcon;
//   Widget? preFixIcon;
//   bool? isFilled;
//   Color? filledColor;
//   RxBool? showPassword;
//   EdgeInsetsGeometry? contentPadding;
//   ScrollController? scrollController;
//   TextStyle? hintStyle;
//   OutlineInputBorder? outlineInputBorder;
//   UnderlineInputBorder? underlineInputBorder;
//   String? label;
//   String? title;
//   MaxLengthEnforcement? maxLengthEnforcement;
//   TextStyle? labelTextStyle;
//   bool? showSuffixIcon;
//   bool? passwordVisible;
//   Color? cursorColor;
//
//   GetTextField({
//     super.key,
//     this.textStyle,
//     required this.hintText,
//     this.hintStyle,
//     this.title,
//     this.contentPadding,
//     this.align,
//     this.cursorColor,
//     this.errorMaxLines,
//     this.fieldTitleText,
//     this.filledColor,
//     this.inputAction,
//     this.inputFormatter,
//     this.isEnabled,
//     this.isFilled,
//     this.isPassword,
//     this.isReadOnly,
//     this.keyboardType,
//     this.validationFunction,
//     this.underlineInputBorder,
//     this.textFocusNode,
//     this.textEditingController,
//     this.suffixIcon,
//     this.showSuffixIcon,
//     this.showPassword,
//     this.scrollController,
//     this.preFixIcon,
//     this.passwordVisible,
//     this.outlineInputBorder,
//     this.onTapFunction,
//     this.onSavedFunction,
//     this.onFieldSubmit,
//     this.onEditingComplete,
//     this.onChangedFunction,
//     this.maxLine,
//     this.maxLengthEnforcement,
//     this.maxLength,
//     this.labelTextStyle,
//     this.label,
//   });
//
//   @override
//   State<GetTextField> createState() => _GetTextFieldState();
// }
//
// class _GetTextFieldState extends State<GetTextField> {
//   // final multiStyleController = MultiStyleTextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     widget.textEditingController?.addListener(() {
//       setState(() {
//         // multiStyleController.text = widget.textEditingController?.text ?? "";
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // showLog('widget.textEditingController?.text ${multiStyleController.text}');
//     return StatefulBuilder(builder: (context, newSetState) {
//       // focusNode.addListener(() {
//       //   if (focusNode.hasFocus) {
//       //     hintText = "";
//       //   } else {
//       //     hintText = hintText;
//       //   }
//       //   newSetState(() {});
//       // });
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (widget.title != null) commonText(widget.title ?? '', style: black17w400(isArabic: isArabic(widget.title ?? ''))),
//           if (widget.title != null) heightBox(),
//           Directionality(
//             textDirection: isArabic(widget.textEditingController?.text ?? "") ? TextDirection.rtl : TextDirection.ltr,
//             child: TextFormField(
//               scrollController: widget.scrollController,
//               maxLength: widget.maxLength,
//
//               maxLengthEnforcement: widget.maxLengthEnforcement ?? MaxLengthEnforcement.truncateAfterCompositionEnds,
//               // for scroll extra while keyboard open
//               // scrollPadding: EdgeInsets.fromLTRB(20, 20, 20, 120),
//               enabled: widget.isEnabled != null && !(widget.isEnabled ?? false) ? false : true,
//               textAlign: widget.align ?? TextAlign.start,
//               showCursor: !(widget.isReadOnly ?? false),
//               onTap: () {
//                 if (widget.onTapFunction != null) {
//                   widget.onTapFunction!();
//                 }
//               },
//               key: widget.key,
//               readOnly: (widget.isReadOnly ?? false),
//               focusNode: widget.textFocusNode /*?? focusNode*/,
//               onChanged: (value) {
//                 // isArabic(textEditingController?.text ?? "");
//                 if (widget.onChangedFunction != null) {
//                   widget.onChangedFunction!(value);
//                 }
//               },
//               onEditingComplete: () {
//                 if (widget.onEditingComplete != null) {
//                   widget.onEditingComplete!();
//                 }
//               },
//               validator: (value) {
//                 return widget.validationFunction != null ? widget.validationFunction!(value) : null;
//               },
//               // onSaved: onSavedFunction != null ? onSavedFunction : (value) {},
//               onSaved: (value) {
//                 // ignore: void_checks
//                 return widget.onSavedFunction != null ? widget.onSavedFunction!(value) : hideKeyBoard(context);
//               },
//               onFieldSubmitted: (value) {
//                 // ignore: void_checks
//                 return widget.onFieldSubmit != null ? widget.onFieldSubmit!(value) : hideKeyBoard(context);
//               },
//               maxLines: widget.maxLine ?? 1,
//               keyboardType: widget.keyboardType,
//               // controller: widget.textEditingController,
//               // controller: MultiStyleTextEditingController()..text = widget.textEditingController?.text ?? '',
//               // initialValue: initialText,
//               cursorColor: widget.cursorColor ?? AppColors.black,
//               obscureText: widget.passwordVisible ?? false,
//               textInputAction: widget.inputAction,
//               style: widget.textStyle ?? white16w500(isArabic: isArabic(widget.textEditingController?.text ?? "")),
//               cursorWidth: 1,
//
//               inputFormatters: widget.inputFormatter,
//               decoration: InputDecoration(
//                 errorMaxLines: widget.errorMaxLines ?? 1,
//                 filled: widget.isFilled ?? true,
//                 isDense: true,
//                 counterText: "",
//                 fillColor: widget.filledColor ?? AppColors.white.withOpacity(0.06),
//                 // contentPadding: EdgeInsets.zero,
//                 contentPadding: isArabic(widget.textEditingController?.text ?? "")
//                     ? const EdgeInsets.fromLTRB(0, 20.0, 15, 20.0)
//                     : widget.contentPadding ?? const EdgeInsets.fromLTRB(15.0, 20.0, 10.0, 20.0),
//                 border: widget.underlineInputBorder ?? widget.outlineInputBorder ?? outLineBorderStyle,
//                 focusedBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? textFieldBorderStyle,
//                 disabledBorder: widget.underlineInputBorder ??
//                     widget.outlineInputBorder ??
//                     (widget.isEnabled == false ? outLineBorderStyle : textFieldBorderStyle),
//                 enabledBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? outLineBorderStyle,
//                 errorBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? errorBorder,
//                 focusedErrorBorder: widget.underlineInputBorder ?? widget.outlineInputBorder ?? errorBorder,
//                 hintText: widget.hintText,
//                 prefixIcon: widget.preFixIcon,
//                 suffixIcon: widget.showSuffixIcon == true
//                     // ignore: prefer_if_null_operators
//                     ? widget.suffixIcon == null
//                         ? (widget.isPassword ?? false)
//                             ? GestureDetector(
//                                 onTap: () {
//                                   newSetState(() {
//                                     widget.passwordVisible = !(widget.passwordVisible ?? false);
//                                   });
//                                 },
//                                 child: (widget.passwordVisible ?? false)
//                                     ? const Icon(CupertinoIcons.eye_slash, color: AppColors.grey737f8a)
//                                     : const Icon(CupertinoIcons.eye, color: AppColors.grey737f8a))
//                             : const SizedBox()
//                         : widget.suffixIcon
//                     : null,
//                 hintStyle: widget.hintStyle ?? grey14w500(isArabic: isArabic(widget.hintText)),
//                 label: widget.label != null ? commonText(widget.label ?? '') : null,
//                 labelStyle: widget.labelTextStyle,
//               ),
//             ),
//           ),
//         ],
//       );
//     });
//   }
// }

Widget GetTextField({
  TextStyle? textStyle,
  int? maxLength,
  String? fieldTitleText,
  required String hintText,
  bool isPassword = false,
  TextEditingController? textEditingController,
  Function? validationFunction,
  Function? onSavedFunction,
  Function? onFieldSubmit,
  TextInputType? keyboardType,
  Function? onEditingComplete,
  Function? onTapFunction,
  Function? onChangedFunction,
  TextAlign align = TextAlign.start,
  TextInputAction? inputAction,
  List<TextInputFormatter>? inputFormatter,
  bool? isEnabled,
  int? errorMaxLines,
  // String? initialText = "",
  int? maxLine,
  FocusNode? textFocusNode,
  GlobalKey<FormFieldState>? key,
  bool isReadOnly = false,
  Widget? suffixIcon,
  Widget? preFixIcon,
  bool? isFilled,
  Color? filledColor,
  RxBool? showPassword,
  EdgeInsetsGeometry? contentPadding,
  ScrollController? scrollController,
  TextStyle? hintStyle,
  OutlineInputBorder? outlineInputBorder,
  UnderlineInputBorder? underlineInputBorder,
  String? label,
  String? title,
  MaxLengthEnforcement? maxLengthEnforcement,
  TextStyle? labelTextStyle,
  bool? showSuffixIcon = true,
  Color? cursorColor,
  AutovalidateMode? autovalidateMode,
}) {
  bool passwordVisible = isPassword;
  // final focusNode = FocusNode();

  return StatefulBuilder(builder: (context, newSetState) {
    // focusNode.addListener(() {
    //   if (focusNode.hasFocus) {
    //     hintText = "";
    //   } else {
    //     hintText = hintText;
    //   }
    //   newSetState(() {});
    // });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) commonText(title, style: black17w400(isArabic: isArabic(title))),
        if (title != null) heightBox(),
        Directionality(
          textDirection: isArabic(textEditingController?.text ?? "") ? TextDirection.rtl : TextDirection.ltr,
          child: TextFormField(
            scrollController: scrollController,
            maxLength: maxLength,
            maxLengthEnforcement: maxLengthEnforcement ?? MaxLengthEnforcement.truncateAfterCompositionEnds,
            autovalidateMode: autovalidateMode,
            // for scroll extra while keyboard open
            // scrollPadding: EdgeInsets.fromLTRB(20, 20, 20, 120),

            enabled: isEnabled != null && !isEnabled ? false : true,
            textAlign: align,
            showCursor: !isReadOnly,
            onTap: () {
              if (onTapFunction != null) {
                onTapFunction();
              }
            },
            key: key,
            readOnly: isReadOnly,
            focusNode: textFocusNode /*?? focusNode*/,
            onChanged: (value) {
              // isArabic(textEditingController?.text ?? "");

              if (onChangedFunction != null) {
                onChangedFunction(value);
              }
            },
            onEditingComplete: () {
              if (onEditingComplete != null) {
                onEditingComplete();
              }
            },
            validator: (value) {
              return validationFunction != null ? validationFunction(value) : null;
            },
            // onSaved: onSavedFunction != null ? onSavedFunction : (value) {},
            onSaved: (value) {
              // ignore: void_checks
              return onSavedFunction != null ? onSavedFunction(value) : hideKeyBoard(context);
            },
            onFieldSubmitted: (value) {
              // ignore: void_checks
              return onFieldSubmit != null ? onFieldSubmit(value) : hideKeyBoard(context);
            },
            maxLines: maxLine ?? 1,
            keyboardType: keyboardType,
            controller: textEditingController,
            // initialValue: initialText,
            cursorColor: cursorColor ?? AppColors.black,
            obscureText: passwordVisible,
            textInputAction: inputAction,
            style: textStyle ?? white16w500(isArabic: isArabic(textEditingController?.text ?? "")),
            cursorWidth: 1,

            inputFormatters: inputFormatter,
            decoration: InputDecoration(
              errorMaxLines: errorMaxLines ?? 1,
              filled: isFilled ?? true,
              counterText: "",
              fillColor: filledColor ?? AppColors.white.withOpacity(0.06),
              contentPadding: contentPadding ?? const EdgeInsets.fromLTRB(15.0, 20.0, 10.0, 20.0),
              border: underlineInputBorder ?? outlineInputBorder ?? outLineBorderStyle,
              focusedBorder: underlineInputBorder ?? outlineInputBorder ?? textFieldBorderStyle,
              disabledBorder: underlineInputBorder ?? outlineInputBorder ?? (isEnabled == false ? outLineBorderStyle : textFieldBorderStyle),
              enabledBorder: underlineInputBorder ?? outlineInputBorder ?? outLineBorderStyle,
              errorBorder: underlineInputBorder ?? outlineInputBorder ?? errorBorder,
              focusedErrorBorder: underlineInputBorder ?? outlineInputBorder ?? errorBorder,
              hintText: hintText,
              prefixIcon: preFixIcon,
              suffixIcon: showSuffixIcon == true
                  // ignore: prefer_if_null_operators
                  ? suffixIcon == null
                      ? isPassword
                          ? GestureDetector(
                              onTap: () {
                                newSetState(() {
                                  passwordVisible = !passwordVisible;
                                });
                              },
                              child: passwordVisible
                                  ? const Icon(
                                      CupertinoIcons.eye_slash,
                                      color: AppColors.grey737f8a,
                                    )
                                  : const Icon(
                                      CupertinoIcons.eye,
                                      color: AppColors.grey737f8a,
                                    ))
                          : const SizedBox()
                      : suffixIcon
                  : const SizedBox(),
              hintStyle: hintStyle ?? grey14w500(isArabic: isArabic(hintText)),
              label: label != null ? commonText(label) : null,
              labelStyle: labelTextStyle,
            ),
          ),
        ),
      ],
    );
  });
}

class IndianMobileNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Remove all non-digits from the input string
    String formattedText = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    // Limit to 10 digits
    if (formattedText.length > 10) {
      formattedText = formattedText.substring(0, 10);
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
