import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:karobarkart/utils/utils.dart';

import '../generated/assets.dart';
import '../services/api_service_call.dart';

showSnackBar(
    {required String title, required String message, Color? backgroundColor}) {
  return Get.rawSnackbar(
    title: title,
    message: message,
    snackStyle: SnackStyle.FLOATING,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: backgroundColor ??
        (title.isEmpty || title == ApiConfig.warning
            ? const Color(0xffFFCC00)
            : title == ApiConfig.success
                ? Colors.green
                : Colors.red),
    icon: Icon(
      title.isEmpty || title == ApiConfig.warning
          ? Icons.warning_amber_outlined
          : title == ApiConfig.success
              ? Icons.check_circle
              : Icons.error,
      color: title.isEmpty || title == ApiConfig.warning
          ? Colors.black
          : Colors.white,
    ),
    onTap: (_) {},
    shouldIconPulse: true,
    barBlur: 10,
    isDismissible: true,
    margin: EdgeInsets.zero,
    duration: Duration(seconds: (message.length > 20 ? 3 : 2)),
  );
}

Widget commonDialog({
  String? title,
  String? desc1,
  String? desc2,
  String? desc3,
  String? desc4,
  String? yesButtonName,
  String? noButtonName,
  Widget? child,
  VoidCallback? yesCallBack,
  VoidCallback? noCallBack,
}) {
  return AlertDialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    title: commonText(title ?? "",
        style: blue22w700(isArabic: isArabic(title ?? "")),
        textAlign: TextAlign.center),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
            textAlign: TextAlign.center,
            text: TextSpan(children: [
              TextSpan(
                  text: desc1 ?? "",
                  style: black17w400(isArabic: isArabic(desc1 ?? ""))),
              TextSpan(
                  text: desc2 ?? "",
                  style: black16w700(isArabic: isArabic(desc2 ?? ""))),
              TextSpan(
                  text: desc3 ?? "",
                  style: black17w400(isArabic: isArabic(desc3 ?? ""))),
              TextSpan(
                  text: desc4 ?? "",
                  style: black16w700(isArabic: isArabic(desc4 ?? ""))),
            ])),
        if (child != null) heightBox(height: 15),
        child ?? const SizedBox()
      ],
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(
              child: GetButton(
                  ontap: noCallBack ??
                      () {
                        Get.back();
                      },
                  height: 50.0,
                  borderRadius: 15,
                  backGroundColor: AppColors.grey737f8a,
                  text: noButtonName ?? "No",
                  textStyle:
                      white18w600(isArabic: isArabic(noButtonName ?? "No"))),
            ),
            widthBox(width: 15),
            Expanded(
              child: GetButton(
                  ontap: yesCallBack ??
                      () {
                        Get.back();
                      },
                  height: 50.0,
                  borderRadius: 15,
                  backGroundColor: AppColors.buttonColor,
                  text: yesButtonName ?? "Yes",
                  textStyle:
                      white18w600(isArabic: isArabic(yesButtonName ?? "Yes"))),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget titleTextForField({String? text, TextStyle? style}) {
  return commonText(text ?? "",
      style: style ?? black17w400(isArabic: isArabic(text ?? "")));
}

double getScreenWidth(BuildContext context) {
  return MediaQuery.of(context).size.width;
}

double getScreenHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

Widget heightBox({double height = 10}) {
  return SizedBox(height: height);
}

Widget heightBox14({double height = 14}) {
  return SizedBox(height: height);
}

Widget widthBox({double width = 10}) {
  return SizedBox(width: width);
}

Widget customToolTip({String? text}) {
  return Tooltip(
    message: text ?? "",
    triggerMode: TooltipTriggerMode.tap,
    showDuration: const Duration(seconds: 30),
    child:
        const Icon(Icons.help_outline, color: AppColors.buttonColor, size: 20),
  );
}

Widget getNetworkImage({
  double? height = 45.0,
  double? width = 45.0,
  double? borderRadius = 0,
  BorderRadiusGeometry? borderRadiusGeometry,
  bool? showCircularProgressIndicator = false,
  bool? isSizeNull,
  BoxFit? fit,
  BoxFit? errorFit,
  required String url,
}) {
  return ClipRRect(
    borderRadius:
        borderRadiusGeometry ?? BorderRadius.circular(borderRadius ?? 0),
    child: SizedBox(
      height: (isSizeNull ?? false) ? null : height,
      width: (isSizeNull ?? false) ? null : width,
      child: FittedBox(
        clipBehavior: Clip.hardEdge,
        // fit: fit ?? BoxFit.cover,
        child: FancyShimmerImage(
          // boxFit: fit ?? BoxFit.fill,

          boxFit: fit ?? BoxFit.cover,
          imageUrl: url,
          // placeholder: (context, url) {
          //   showCircularProgressIndicator ??= true;
          //   if (showCircularProgressIndicator == true) {
          //     return Center(
          //       child: Container(
          //         padding: const EdgeInsets.all(7),
          //         decoration: BoxDecoration(
          //           // color: const Color(0xff0C59EA).withOpacity(0.35),
          //           borderRadius: BorderRadius.circular(10),
          //         ),
          //         child: Platform.isAndroid ? const CircularProgressIndicator() : const CupertinoActivityIndicator(),
          //       ),
          //     );
          //   } else {
          //     return Image.network("'https://upload.wikimedia.org/wikipedia/commons/8/89/Portrait_Placeholder.png'");
          //
          //     /// TODO A
          //     // Center(
          //     //     child: Image.asset(
          //     //   ((height ?? 45) >= 100 || (width ?? 45.0) >= 100) ? Assets.imagesPlaceHolder : Assets.imagesAppLogo,
          //     //   fit: errorFit ?? (((height ?? 45) >= 100 || (width ?? 45.0) >= 100) ? BoxFit.fill : BoxFit.cover),
          //     // ));
          //   }
          // },
          errorWidget: const Icon(
            Icons.image_aspect_ratio_outlined,
            size: 120,
          ), /*Image.network("https://upload.wikimedia.org/wikipedia/commons/8/89/Portrait_Placeholder.png")*/

          ///TODO A
          // return Image.asset(
          //   ((height ?? 45) >= 100 || (width ?? 45.0) >= 100) ? Assets.imagesPlaceHolder : Assets.imagesAppLogo,
          //   fit: errorFit ?? (((height ?? 45) >= 100 || (width ?? 45.0) >= 100) ? BoxFit.fill : BoxFit.cover),
          // );
        ),
      ),
    ),
  );
}

Widget getTitleRow(String title, {String? endString}) {
  return Column(
    children: [
      const SizedBox(
        height: 20.0,
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          commonText(
            title,
            style: black16w700(isArabic: isArabic(title)),
          ),
          commonText(
            endString ?? "",
            style: black16w700(isArabic: isArabic(endString ?? "")),
          )
        ],
      ),
      const SizedBox(
        height: 15.0,
      )
    ],
  );
}

Widget noDataFoundWidget({String? message}) {
  return const SizedBox();
  // return  Center(
  //   child: Column(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     children: [
  //       Image.asset(Assets.imagesNoDataFound, scale: 3.5),
  //       heightBox(),
  //       commonText(message ?? AppTexts.noDataFound, style: black24w700),
  //     ],
  //   ),
  // );
}

Widget noInternetWidget({String? message, required Function() callBack}) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(Assets.iconsNoInternet, scale: 3.5),
        heightBox(),
        commonText(message ?? AppTexts.noConnection,
            style: white24w700(
                isArabic: isArabic(message ?? AppTexts.noConnection))),
        heightBox(height: 40),
        GetButton(
          ontap: () async {
            if (await checkInternet()) {
              kHomeController.isInternetAvailable.value = true;
              callBack();
            } else {
              kHomeController.isInternetAvailable.value = false;
              showSnackBar(title: appName, message: "No Internet Available");
            }
          },
          text: AppTexts.tryAgain,
          width: 140.0,
          borderRadius: 40.0,
          backGroundColor: AppColors.white,
          // decoration: BoxDecoration(borderRadius: BorderRadius.circular(40.0), gradient: AppColors.linearGradient),
          textStyle: black17w400(isArabic: isArabic(AppTexts.tryAgain)),
        ),
      ],
    ),
  );
}

Widget commonTextField({
  String? hint,
  int? maxLine,
  TextEditingController? controller,
  Widget? prefixWidget,
  Widget? suffixIcon,
  TextInputType? keyboardType,
  Function? validationFunction,
  Function? onChange,
  bool? readOnly,
  bool? implementValidation,
  AutovalidateMode? autovalidateMode,
  List<TextInputFormatter>? inputFormatter,
}) {
  return GetTextField(
    autovalidateMode: autovalidateMode,
    textEditingController: controller,
    inputFormatter: inputFormatter,
    maxLine: maxLine ?? 1,
    isReadOnly: readOnly ?? false,
    outlineInputBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.colorF7F8F8)),
    label: hint ?? '',
    hintText: hint ?? '',
    preFixIcon: prefixWidget,
    suffixIcon: suffixIcon,
    hintStyle: black12w400().copyWith(
      color: const Color(0xffADA4A5),
    ),
    contentPadding: const EdgeInsets.all(17),
    keyboardType: keyboardType,
    textStyle: black16w400(),
    onChangedFunction: onChange,
    validationFunction: implementValidation == false
        ? null
        : validationFunction ??
            (value) {
              return emptyFieldValidation(value);
            },
    filledColor: AppColors.colorF7F8F8,
  );
}

Widget commonGradientWithImage(
    {required bool condition,
    required String imagePath,
    required String name}) {
  return Container(
    height: 30,
    margin: const EdgeInsets.symmetric(horizontal: 10),
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: condition
        ? ShapeDecoration(
            gradient: const LinearGradient(
              begin: Alignment(-0.99, 0.13),
              end: Alignment(0.99, -0.13),
              colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
          )
        : ShapeDecoration(
            color: AppColors.colorF5F5F5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            )),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          imagePath,
          scale: 3.5,
          color: condition ? Colors.white : AppColors.color7B6F72,
        ),
        widthBox(width: 3.5),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: black12w500()
              .copyWith(color: condition ? Colors.white : AppColors.black),
        ),
      ],
    ),
  );
}

Widget commonAppBar({required Widget child}) {
  return Container(
    height: Get.height * 0.12,
    width: double.infinity,
    decoration: const ShapeDecoration(
      gradient: LinearGradient(
        begin: Alignment(
          0.80,
          -0.11,
        ),
        end: Alignment(-0.99, 0.11),
        colors: [
          Color(0xFFEC6F25),
          Color(0xFFFFC09B),
        ],
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(6),
          bottomRight: Radius.circular(6),
        ),
      ),
      shadows: [
        BoxShadow(
          color: Color(0x4712154C),
          blurRadius: 22,
          offset: Offset(0, 4),
          spreadRadius: 0,
        )
      ],
    ),
    padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
    alignment: Alignment.centerLeft,
    child: child,
  );
}

Widget vehicleCard({bool? condition, required bool isFromAuction}) {
  return Container(
    decoration: BoxDecoration(
      color: AppColors.colorF5F5F5,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12.0, left: 12, right: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.tataAce,
                    style: primary16w600(),
                  ),
                  Text(
                    AppTexts.modelName,
                    style: black14w400().copyWith(color: AppColors.colorC4C4C4),
                  ),
                ],
              ),
              Image.asset(
                Assets.imagesHeartgrey,
                scale: 2.2,
              )
            ],
          ),
        ),
        heightBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.,
                children: [
                  infoRow(
                      title: "2015",
                      imageName: Assets.iconsUpcoming,
                      color: AppColors.color7B6F72,
                      scale: 4),
                  heightBox(height: 8),
                  infoRow(
                      title: "Indore",
                      imageName: Assets.iconsLocation,
                      color: AppColors.color7B6F72,
                      scale: 4),
                  heightBox(height: 8),
                  infoRow(
                      title: "56457 Kms",
                      imageName: Assets.iconsTrucIcon,
                      color: AppColors.color7B6F72,
                      scale: 3),
                  heightBox(height: 8),
                  infoRow(
                      title: "8.5",
                      iconWidget: const Icon(
                        CupertinoIcons.star,
                        color: AppColors.color7B6F72,
                        size: 16,
                      ),
                      imageName: Assets.iconsUpcoming,
                      color: AppColors.color7B6F72,
                      scale: 4,
                      textColor: AppColors.greenColor),
                ],
              ),
              widthBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 120,
                  child: ListView.builder(
                    itemCount: 2,
                    shrinkWrap: true,
                    primary: false,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 120,
                        width: 160,
                        margin: const EdgeInsets.only(right: 15),
                        decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(15),
                            image: const DecorationImage(
                                image: AssetImage(Assets.imagesTruk))),
                      );
                    },
                  ),
                ),
              )
            ],
          ),
        ),
        heightBox(height: 12),
        Padding(
          padding: const EdgeInsets.only(bottom: 12.0, left: 12, right: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.biddingStartPrice,
                    style: black12w400().copyWith(color: AppColors.color7B6F72),
                  ),
                  Row(
                    children: [
                      Image.asset(
                        Assets.iconsRupee,
                        scale: 4,
                      ),
                      Text(
                        " 5.5 Lakh",
                        style: black14w500()
                            .copyWith(color: AppColors.colorEC6F25),
                      ),
                    ],
                  ),
                ],
              ),
              isFromAuction == false
                  ? const SizedBox()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "${AppTexts.auction} ${(condition ?? false) ? AppTexts.ending : AppTexts.starting} ${AppTexts.iin}:",
                          style: black12w400()
                              .copyWith(color: AppColors.color7B6F72),
                        ),
                        Row(
                          children: [
                            Image.asset(
                              Assets.iconsTime,
                              scale: 3,
                            ),
                            Text(
                              " -128 : 46 Hrs",
                              style: black14w500()
                                  .copyWith(color: AppColors.colorE90E00),
                            ),
                          ],
                        ),
                      ],
                    )
            ],
          ),
        )
      ],
    ),
  );
}

Widget commonBackButton({Function()? onTap}) {
  return Align(
    alignment: Alignment.centerLeft,
    child: InkWell(
      onTap: onTap ??
          () {
            Get.back();
          },
      child: Container(
        margin: const EdgeInsets.only(left: 20, top: 12),
        height: 32,
        width: 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Get.width * 0.02),
          color: AppColors.primaryBlue,
        ),
        child: const Padding(
          padding: EdgeInsets.only(left: 4.0),
          child: Icon(
            Icons.arrow_back_ios,
            size: 15,
            color: Colors.black,
          ),
        ),
      ),
    ),
  );
}

Widget commonRadioTile({
  required String title,
  required RxString groupValue,
  Function? callBack,
  String? value,
}) {
  return Obx(() {
    return RadioListTile(
      visualDensity: const VisualDensity(
          horizontal: VisualDensity.minimumDensity,
          vertical: VisualDensity.minimumDensity),
      title: commonText(title),
      value: value ?? title,
      groupValue: groupValue.value,
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
      activeColor: AppColors.buttonColor,
      selectedTileColor: AppColors.buttonColor,
      onChanged: (value) {
        groupValue.value = value.toString();
        if (callBack != null) {
          callBack();
        }
      },
    );
  });
}

String extractNumber(String inputString) {
  // Define a RegExp to find one or more digits
  final RegExp regExp = RegExp(r'\d+');

  // Find the first match in the string
  final Match? match = regExp.firstMatch(inputString);

  // If a match is found, return the matched string
  if (match != null) {
    return match.group(0)!; // Use group(0) to get the matched string
  }

  // If no match is found, return an empty string or handle as needed
  return '';
}

String convertDateTime(String originalDateTimeString) {
  // Step 1: Parse the string to a DateTime object
  DateTime dateTime = DateTime.parse(originalDateTimeString);

  // Step 2: Format the DateTime object to a string in the desired format
  // Since 'DateTime.parse' assumes the date string is in the local time zone if no time zone is specified,
  // and you want to append 'Z' to indicate UTC time, you should format it accordingly.
  // Note: This does not actually convert the time to UTC, it merely formats the string representation.
  String formattedDateTime = "${dateTime.toIso8601String().split('.')[0]}Z";

  return formattedDateTime;
}

bool isCorrectFormat(String input) {
  final RegExp pattern =
      RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3}$');
  return pattern.hasMatch(input);
}

commonAlertDialog({
  String? title,
  String? message,
  String? yesText,
  String? noText,
  Function? okCall,
  Function? cancelCall,
  bool? showOkButton,
  bool? showCancelButton,
  double? titleFontSize,
}) async {
  if (!(Get.isDialogOpen ?? false)) {
    return Get.dialog(
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: AppColors.appBackgroundColor,
                  borderRadius: BorderRadius.circular(15.0)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20.0),
                  commonText(title ?? appName,
                      style: black17w400(isArabic: isArabic(title ?? appName))
                          .copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10.0),
                  commonText(message ?? "",
                      style: black17w400(isArabic: isArabic(message ?? "")),
                      textAlign: TextAlign.center),
                  const SizedBox(height: 20.0),
                  Row(
                    children: [
                      if (showCancelButton ?? true)
                        Expanded(
                            child: GetButton(
                          text: noText ?? "No",
                          ontap: () {
                            if (cancelCall != null) {
                              cancelCall();
                            }
                            Get.back();
                          },
                          isBorder: true,
                          backGroundColor: Colors.grey,
                          textStyle:
                              white18w600(isArabic: isArabic(noText ?? "No")),
                        )),
                      const SizedBox(width: 10.0),
                      if (showOkButton ?? true)
                        Expanded(
                            child: GetButton(
                          text: yesText ?? "Yes",
                          textStyle:
                              white18w600(isArabic: isArabic(yesText ?? "Yes")),
                          backGroundColor: AppColors.aapBlueColor,
                          // fontColor: colorFFFFFF,
                          isBorder: false,
                          ontap: () {
                            Get.back();
                            if (okCall != null) {
                              okCall();
                            }
                          },
                        )),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                ],
              ).paddingSymmetric(horizontal: 20.0),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }
}

// Widget pinCodeFieald(
//   context,
//   TextEditingController controlleer, {
//   Function? validationFunction,
//   required String countyCode,
//   required Map<String, dynamic> params,
// }) {
//   return StreamBuilder<Object>(
//       stream: kAuthController.loginModelData.stream,
//       builder: (context, snapshot) {
//         return PinCodeTextField(
//           length: 4,
//           controller: controlleer,
//           appContext: context,
//           obscureText: false,
//           validator: (value) {
//             return validationFunction != null ? validationFunction(value) : null;
//           },
//           animationType: AnimationType.fade,
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           textStyle: black17w400().copyWith(fontSize: 24, fontWeight: FontWeight.w300),
//           keyboardType: TextInputType.number,
//           pinTheme: PinTheme(
//             shape: PinCodeFieldShape.underline,
//
//             borderRadius: BorderRadius.circular(5),
//             borderWidth: 1,
//             activeBorderWidth: 1,
//             activeFillColor: AppColors.aapBlueColor.withOpacity(0.00001),
//             activeColor: AppColors.black.withOpacity(0.1),
//             disabledColor: AppColors.aapBlueColor.withOpacity(0.00001),
//             inactiveFillColor: AppColors.aapBlueColor.withOpacity(0.0000001),
//             inactiveColor: AppColors.black.withOpacity(0.1),
//             selectedFillColor: AppColors.black.withOpacity(0.00001),
//             selectedColor: AppColors.aapBlueColor.withOpacity(0.08),
//             //
//             // activeFillColor: AppColors.white.withOpacity(0.01),
//             // activeColor: AppColors.white.withOpacity(0.01),
//             // disabledColor: AppColors.aapBlueColor.withOpacity(0.01),
//             // inactiveFillColor: AppColors.white.withOpacity(0.01),
//             // inactiveColor: AppColors.white.withOpacity(0.01),
//             // selectedFillColor: AppColors.white.withOpacity(0.01),
//             // selectedColor: AppColors.white.withOpacity(0.01),
//           ),
//           animationDuration: const Duration(milliseconds: 300),
//           enableActiveFill: true,
//           onCompleted: (v) {
//             final params1 = {
//               "phone": params["phone"],
//               "otp": controlleer.text,
//               "fcm_token": params["fcm_token"],
//             };
//             showLog("Phone ===> $params1");
//             kAuthController.callLoginApiCall(params1, () {
//               Get.offAllAll(() => const HomeScreen());
//             });
//             setCountyCode(countyCode: countyCode);
//           },
//           onChanged: (value) {},
//           beforeTextPaste: (text) {
//             return true;
//           },
//         );
//       });
// }

// commonTextFieald(
//     {required String title,
//     required String hint,
//     required bool isnumber,
//     required Color color,
//     Color? fillColor,
//     bool? isReadOnly,
//     TextEditingController? textController,
//     bool? isFilled,
//     Widget? sufix}) {
//   return Column(
//     children: [
//       Container(
//         width: double.infinity,
//         color: AppColors.appBackgroundColor,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
//           child: commonText(
//             title,
//             style: black14w500(isArabic: isArabic(title)).copyWith(color: const Color(0xffA0A7B0), fontSize: 12),
//             // style: black14w5000,
//           ),
//         ),
//       ),
//       Container(
//         height: 50,
//         color: fillColor ?? color,
//         padding: const EdgeInsets.only(top: 8.0),
//         child: TextField(
//           style: black17w400(isArabic: isArabic(textController?.text ?? "")),
//           readOnly: isReadOnly ?? false,
//
//           /// need to change
//           // controller: textController,
//           // controller: textEditingController,
//           controller: MultiStyleTextEditingController()..text = textController?.text ?? '',
//           onChanged: (value) {
//             // detectLanguage(string: value);
//           },
//           keyboardType: isnumber == true ? TextInputType.number : TextInputType.text,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: black18W500(isArabic: isArabic(hint)).copyWith(fontSize: 17, fontWeight: FontWeight.w400, color: const Color(0xffc5c5c7)),
//             // hintStyle: black18W5000,
//             filled: isFilled ?? true,
//             contentPadding: const EdgeInsets.fromLTRB(12, 20, 12, 12),
//             fillColor: fillColor ?? color,
//             suffix: sufix,
//             enabledBorder: const OutlineInputBorder(
//               borderSide: BorderSide(
//                 color: Colors.transparent,
//               ),
//             ),
//             focusedBorder: const OutlineInputBorder(
//               borderSide: BorderSide(color: Colors.transparent),
//             ),
//           ),
//         ),
//       ),
//     ],
//   );
// }

commonAppBars(
  BuildContext context, {
  required String title,
  Widget? leadingIcon,
  required Widget tileIngWidget,
  TextStyle? textStyle,
  Color? backgroundColor,
  required Function()? onTap,
  bool? centerTitle,
  bool? showLeading,
  bool? automaticallyImplyLeading,
}) {
  return AppBar(
    title: commonText(
      title,
      style: /*textStyle ?? */
          black18W400(isArabic: isArabic("Customer Feedback"))
              .copyWith(fontSize: 20),
      // style: textStyle ?? black17w500(isArabic: isArabic(title)),
// style: black17w400.copyWith(fontWeight: FontWeight.w600),
    ),
    elevation: 0,
    leadingWidth: 30,
    backgroundColor: backgroundColor ?? AppColors.white,
    centerTitle: centerTitle ?? false,
    automaticallyImplyLeading: automaticallyImplyLeading ?? true,
    leading: Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: leadingIcon ??
          IconButton(
            onPressed: () {
              // Navigator.pop(context, Transition.leftToRight);
              Navigator.of(context, rootNavigator: true).pop();
              // Get.back();
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.greyText,
            ),
          ),
    ),
    actions: [
      InkWell(
        onTap: onTap,
        child: Center(
          child: Padding(
              padding: const EdgeInsets.all(12.0), child: tileIngWidget),
        ),
      ),
    ],
  ); /*InkWell(
            onTap: onTap,
            child: commonText(
              ButtonName,
              style: black16w600.copyWith(color: AppColors.aapBlueColor),
            ),
          ),*/
}

// Widget rating({
//   required Function(double) onRating,
//   required bool tapMode,
//   required double initialRating,
//   double? minRating,
//   double? itemSize,
//   double? spacing,
// }) {
//   return RatingBar(
//     initialRating: initialRating,
//     minRating: minRating ?? 1,
//     direction: Axis.horizontal,
//     allowHalfRating: true,
//     ignoreGestures: tapMode,
//     // <---- add this
//     itemCount: 5,
//
//     unratedColor: const Color(0xffDEDEDE),
//     itemSize: itemSize ?? 32,
//     ratingWidget: RatingWidget(
//       full: SvgPicture.asset(Assets.imagesFillStar, color: AppColors.orangeColor),
//       half: SvgPicture.asset(Assets.imagesHalfStar, color: AppColors.orangeColor),
//       empty: SvgPicture.asset(Assets.imagesEmptyStar, color: AppColors.colorCCCCCC),
//       // full: Image.asset(
//       //   Assets.iconsFillStar,
//       //   scale: 4,
//       //   color: AppColors.orangeColor,
//       // ),
//       // half: Image.asset(
//       //   Assets.iconsFillStar,
//       //   scale: 4,
//       // ),
//       // empty: Image.asset(
//       //   Assets.iconsStar,
//       //   scale: 4,
//       // ),
//     ),
//     itemPadding: /*EdgeInsets.symmetric(horizontal: */ /*spacing ??*/ /* 0.0)*/ EdgeInsets.zero,
//     // itemBuilder: (context, _) => Image.asset(
//     //   Assets.iconsStar,
//     //   color: AppColors.orangeColor,
//     // ),
//     onRatingUpdate: (rating) {
//       onRating(rating);
//     },
//   );
// }

String calculateTimeDifference(String timestampString) {
  DateTime timestamp = DateTime.parse(timestampString);
  DateTime now = DateTime.now()
      .toUtc(); // Ensure the current time is in UTC to match the format

  Duration difference = now.difference(timestamp);

  if (difference.inDays.abs() >= 1) {
    // If difference is more than or exactly 1 day
    return "${difference.inDays.abs()}d";
  } else if (difference.inHours.abs() == 0) {
    // If difference is less than 1 day, show in hours
    return "${difference.inMinutes.abs()}m";
  } else {
    // If difference is less than 1 day, show in hours
    return "${difference.inHours.abs()}h";
  }
}

dividedContainer({required double height, EdgeInsetsGeometry? margin}) {
  return Container(
    height: height,
    margin: margin,
    color: AppColors.appBackgroundColor,
    width: double.infinity,
  );
}

Widget getShortTime(String time) {
  return (getTimeDifference(time) != '0')
      ? DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inHours >= 25 &&
              DateTime.parse(time)
                      .difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                          .format(DateTime.now())))
                      .inHours <=
                  36
          ? commonText(
              "1.5d",
              style: black17w6000(isArabic: isArabic("1.5d"))
                  .copyWith(fontSize: 28, color: AppColors.white),
            )
          : DateTime.parse(time)
                          .difference(DateTime.parse(
                              DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                  .format(DateTime.now())))
                          .inHours >=
                      37 &&
                  DateTime.parse(time)
                          .difference(DateTime.parse(
                              DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now())))
                          .inHours <=
                      48
              ? commonText(
                  "2d",
                  style: black17w6000(isArabic: isArabic("2d"))
                      .copyWith(fontSize: 28, color: AppColors.white),
                )
              : commonText(
                  "${getTimeDifference(time)}d",
                  style: black17w6000(
                          isArabic: isArabic("${getTimeDifference(time)}d"))
                      .copyWith(fontSize: 28, color: AppColors.white),
                )
      : Center(
          child: commonText(
            DateTime.parse(time)
                        .difference(DateTime.parse(
                            DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                .format(DateTime.now())))
                        .inHours <=
                    1
                ? '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inMinutes}m'
                : DateTime.parse(time)
                                .difference(DateTime.parse(
                                    DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                        .format(DateTime.now())))
                                .inHours >=
                            25 &&
                        DateTime.parse(time)
                                .difference(DateTime.parse(
                                    DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                        .format(DateTime.now())))
                                .inHours <=
                            36
                    ? "1.5d"
                    : '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inHours}h',
            style: black17w6000(
                isArabic: isArabic(
              DateTime.parse(time)
                          .difference(DateTime.parse(
                              DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                  .format(DateTime.now())))
                          .inHours <=
                      1
                  ? '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inMinutes}m'
                  : DateTime.parse(time)
                                  .difference(DateTime.parse(
                                      DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                          .format(DateTime.now())))
                                  .inHours >=
                              25 &&
                          DateTime.parse(time)
                                  .difference(DateTime.parse(
                                      DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                          .format(DateTime.now())))
                                  .inHours <=
                              36
                      ? "1.5d"
                      : '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inHours}h',
            )).copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: AppColors.white),
          ),
        );
}

Widget getCompletedShortTime(String time) {
  // return Container(
  //   padding: const EdgeInsets.all(10),
  //   decoration: const BoxDecoration(
  //     shape: BoxShape.circle,
  //     color: AppColors.redColor,
  //   ),
  //   child: Center(
  //     child: Text(
  //       "1",
  //       style: white16w500(isArabic: isArabic("1")),
  //     ),
  //   ),
  // );
  return (getTimeDifference(time) != '0')
      ? DateTime.parse(time)
                      .difference(DateTime.parse(
                          DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                              .format(DateTime.now())))
                      .inHours >=
                  47 &&
              DateTime.parse(time)
                      .difference(DateTime.parse(
                          DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                              .format(DateTime.now())))
                      .inHours <=
                  49
          ? commonText(
              "2d",
              style: black17w6000(isArabic: isArabic("2d"))
                  .copyWith(fontSize: 28, color: AppColors.white),
            )
          : commonText(
              "${getTimeDifference(time)}d",
              style: black17w6000(
                      isArabic: isArabic("${getTimeDifference(time)}d"))
                  .copyWith(fontSize: 28, color: AppColors.white),
            )
      : Center(
          child: commonText(
            DateTime.parse(time)
                        .difference(DateTime.parse(
                            DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                .format(DateTime.now())))
                        .inHours >=
                    -1
                ? '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inMinutes}m'
                : DateTime.parse(time)
                                .difference(DateTime.parse(
                                    DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                        .format(DateTime.now())))
                                .inHours >=
                            25 &&
                        DateTime.parse(time)
                                .difference(DateTime.parse(
                                    DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                        .format(DateTime.now())))
                                .inHours <=
                            36
                    ? "1.5d"
                    : '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inHours}h',
            style: black17w6000(
                isArabic: isArabic(
              DateTime.parse(time)
                          .difference(DateTime.parse(
                              DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                  .format(DateTime.now())))
                          .inHours <=
                      1
                  ? '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inMinutes}m'
                  : DateTime.parse(time)
                                  .difference(DateTime.parse(
                                      DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                          .format(DateTime.now())))
                                  .inHours >=
                              25 &&
                          DateTime.parse(time)
                                  .difference(DateTime.parse(
                                      DateFormat("yyyy-MM-dd HH:mm:ss'Z'")
                                          .format(DateTime.now())))
                                  .inHours <=
                              36
                      ? "1.5d"
                      : '${DateTime.parse(time).difference(DateTime.parse(DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now()))).inHours}h',
            )).copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: AppColors.white),
          ),
        );
}

Widget commonText(
  String text, {
  TextStyle? style,
  TextAlign? textAlign,
  int? maxLines,
  TextOverflow? overflow,
}) {
  final words = text.split(' ');
  final textSpanChildren = <TextSpan>[];
  // Add your text styling rules
  for (final word in words) {
    TextStyle wordStyle;
    if (isArabic(word)) {
      // style?.fontFamily == "sfArabic";
      wordStyle = style?.copyWith(fontFamily: "sfArabic") ??
          black17w400(isArabic: true);
    } else {
      // style?.fontFamily ==  "sfArabic";
      wordStyle = style ?? black17w400(isArabic: false);
    }
    final child = TextSpan(text: word, style: wordStyle);
    textSpanChildren.add(child);
    // Add the space back in
    textSpanChildren.add(const TextSpan(text: ' '));
  }
  // return TextSpan(children: textSpanChildren);
  return RichText(
    textAlign: textAlign ?? TextAlign.start,
    text: TextSpan(children: textSpanChildren),
    // style: style,
    // textAlign: isArabic(text) ? TextAlign.end : textAlign,
    // overflow: overflow,
    // maxLines: maxLines,
  ); /*return Text(
    text,
    style: style,
    textAlign: isArabic(text) ? TextAlign.end : textAlign,
    overflow: overflow,
    maxLines: maxLines,
  );*/
}

bool isArabic(String input) {
  final RegExp arabicRegex = RegExp(r'^[\u0621-\u064A]+');
  return arabicRegex.hasMatch(input);
}

class MultiStyleTextEditingController extends TextEditingController {
  @override
  TextSpan buildTextSpan(
      {required BuildContext context,
      TextStyle? style,
      required bool withComposing}) {
    // Let's break our text into blocks divided by spaces
    showLog('text text $text');
    final words = text.split(' ');
    final textSpanChildren = <TextSpan>[];

    // Add your text styling rules
    for (final word in words) {
      TextStyle wordStyle;
      if (isArabic(word)) {
        wordStyle = black17w400(isArabic: true);
      } else {
        wordStyle = black17w400(isArabic: false);
      }
      final child = TextSpan(text: word, style: wordStyle);
      textSpanChildren.add(child);
      // Add the space back in
      textSpanChildren.add(const TextSpan(text: ' '));
    }
    return TextSpan(children: textSpanChildren);
  }
}

// TextEditingController textEditingController = SocialTextEditingController()
//   ..setTextStyle(DetectedType.mention, TextStyle(color: Colors.purple, backgroundColor: Colors.purple.withAlpha(50)))
//   ..setRegexp(DetectedType.mention, RegExp(r'^[\u0621-\u064A]+'));

// final textEditingController = useFormattedTextController();
infoRow(
    {required String imageName,
    required String title,
    double? scale,
    Color? color,
    Color? textColor,
    Widget? iconWidget}) {
  return Row(
    children: [
      iconWidget ??
          Image.asset(
            imageName,
            scale: scale,
            color: color,
          ),
      widthBox(width: 10),
      Text(
        title,
        style:
            black14w400().copyWith(color: textColor ?? AppColors.color7B6F72),
      )
    ],
  );
}

Widget buildTimeCard(
        {required String time,
        required String header,
        Color? color,
        double? width,
        double? height}) =>
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: height,
          width: width,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: color ?? AppColors.colorF5F5F5,
              borderRadius: BorderRadius.circular(8)),
          child: Text(
            time,
            style: black14w600().copyWith(color: AppColors.colorE90E00),
          ),
        ),
        // Text(header, style: const TextStyle(color: Colors.black45)),
      ],
    );

Widget gridViewContainer(
  BuildContext context, {
  required String? vehicalImage,
  required String brand,
  required String vehicalName,
  required int price,
  required bool showFillHeart,
  required Function() onTap,
}) {
  return Container(
    alignment: Alignment.topCenter,
    width: MediaQuery.of(context).size.width * 0.5 - 20,
    decoration: BoxDecoration(
        color: AppColors.tcardColor, borderRadius: BorderRadius.circular(15)),
    child: Stack(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(vehicalName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        black14w500().copyWith(color: AppColors.primaryColor))
                .paddingOnly(left: 10, right: 40),
            const SizedBox(height: 5),
            Text(
              brand,
              style: black14w500(),
            ).paddingOnly(left: 8),
            // const SizedBox(height: 8),
            Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  // color: Colors.white,
                  border: Border.all(color: AppColors.tcardColor),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: getNetworkImage(
                    url: vehicalImage ?? "",
                    height:
                        120) /* CommonNetworkImg(
                imgUrl: vehicalImage ?? " ",
                height: 120,
              ),*/
                /* Image.network(
                vehicalImage ?? "https://finance.wb.gov.in/writereaddata/no-image_mos.png",
                height: 120,
              ),*/
                // getNetworkImage(url: vehicalImage,height: 120,borderRadius: 10,fit: BoxFit.fill,width: !(MediaQuery.of(context).size.width > 450) ? (MediaQuery.of(context).size.width / 2.2) : 220,),
                // child: Image(
                //   height: 120,
                //   // fit: BoxFit.fill,
                //   width: !(MediaQuery.of(context).size.width > 450) ? (MediaQuery.of(context).size.width / 2.2) : 220,
                //   image: NetworkImage(vehicalImage),
                // ),
                ),
            // const SizedBox(height: 8),
            Text("₹ $price",
                    style: black12w500().copyWith(color: AppColors.colorEC6F25))
                .paddingOnly(left: 8),
            const SizedBox(height: 3),
          ],
        ),
        Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 12, right: 12),
              child: InkWell(
                  onTap: onTap,
                  child: Image.asset(
                    showFillHeart ? Assets.imagesHeart : Assets.imagesHeartgrey,
                    scale: showFillHeart ? 22 : 2,
                  )),
            )),
      ],
    ),
  );
}

Decoration boxDecorationWithRoundedCorners({
  BorderRadius? borderRadius,
  LinearGradient? gradient,
  BoxBorder? border,
  List<BoxShadow>? boxShadow,
  DecorationImage? decorationImage,
  BoxShape boxShape = BoxShape.rectangle,
}) {
  return BoxDecoration(
    color: AppColors.colorEC6F25,
    borderRadius: boxShape == BoxShape.circle ? null : (borderRadius),
    gradient: gradient,
    border: border,
    boxShadow: boxShadow,
    image: decorationImage,
    shape: boxShape,
  );
}

Widget nextButton(
    {Function()? onTap,
    IconData? icon,
    Color? iconColor,
    required String title,
    double? bottomMargin}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      height: 60,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: bottomMargin ?? 125, left: 30, right: 30),
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          begin: Alignment(-0.99, 0.13),
          end: Alignment(0.99, -0.13),
          colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(100)),
            child: Center(
              child: Icon(
                icon ?? Icons.arrow_forward,
                size: 18,
                color: iconColor ?? const Color(0xffEC6F25),
              ),
            ),
          ),
          Text(
            "  $title",
            style: white16w700(),
          )
        ],
      ),
    ),
  );
}

Widget gradientContainer({Widget? child, required bool condition}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 5),
    padding: const EdgeInsets.symmetric(horizontal: 15),
    // padding: const EdgeInsets.all(2).copyWith(left: 15,right: 15),
    decoration: condition
        ? ShapeDecoration(
            gradient: const LinearGradient(
              begin: Alignment(-0.99, 0.13),
              end: Alignment(0.99, -0.13),
              colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
          )
        : ShapeDecoration(
            color: AppColors.colorF5F5F5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            )),
    child: child,
  );
}

Widget horizontalListContainer({
  required String networkImageUrl,
  required String vehicalName,
  required String rate,
  required String desc,
  required bool isFromLive,
  Function()? onTap,
}) {
  return Stack(
    children: [
      Container(
        height: 182,
        width: 180,
        margin: const EdgeInsets.only(left: 10, right: 15),
        decoration: BoxDecoration(
          color: AppColors.tcardColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 15.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: getNetworkImage(
                      url: networkImageUrl ?? "",
                      height: 130,
                      width: 80,
                      fit: BoxFit.fill,
                    ),
                    /*CommonNetworkImg(
                      imgUrl: networkImageUrl,
                      fit: BoxFit.fill,
                      // height: 105,
                      // width: 140,
                    ),*/
                    /* Image.network(
                      networkImageUrl ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png',
                      height: 105,
                      width: 140,
                    ),*/
                  ),
                  // getNetworkImage(
                  //   url: networkImageUrl,
                  //   height: 105,
                  //   borderRadius: 15,
                  //   width: 140,
                  // ),
                ),
              ),
              // Positioned(
              //   top: 0,
              //   right: 0,
              //   child: GestureDetector(
              //     onTap: () {},
              //     child: Image.asset(
              //       'assets/images/heartgrey.png',
              //       height: 24,
              //       width: 24,
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
      Positioned(
        bottom: 0,
        right: 30,
        child: Container(
          height: 95,
          width: 150,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: AppColors.white, borderRadius: BorderRadius.circular(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                vehicalName,
                style: black16w500(),
              ),
              Text(
                desc,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: black10w500().copyWith(
                    fontSize: 8, color: AppColors.greyColor.withOpacity(0.6)),
              ),
              heightBox(height: 7),
              InkWell(
                  onTap: onTap,
                  child: gradientRoundedContainer(
                      title: isFromLive
                          ? AppTexts.auctionLive
                          : AppTexts.upcomingAuction,
                      width: isFromLive ? 100 : 140,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      height: 25)),
            ],
          ),
        ),
      )
    ],
  );
}

Widget gradientRoundedContainer(
    {required String title,
    TextStyle? style,
    EdgeInsetsGeometry? padding,
    double? width,
    double? height,
    double? rounded}) {
  return Container(
    padding: padding ?? const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: ShapeDecoration(
      gradient: const LinearGradient(
        begin: Alignment(-0.99, 0.13),
        end: Alignment(0.99, -0.13),
        colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(rounded ?? 100),
      ),
    ),
    width: width,
    height: height ?? 50,
    child: Center(
      child: Text(
        title,
        style: style ?? white14w400().copyWith(fontSize: 12),
      ),
    ),
  );
}

actionAppBar(
    {required String title,
    Function()? searchOnTap,
    Function()? notificationOnTap,
    required bool showBackButton,
    required double leadingWidth}) {
  return AppBar(
    title: Text(
      title,
      style: primary14w600(),
    ),
    leading: showBackButton
        ? Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                Get.back();
              },
              child: const Icon(
                Icons.arrow_back_ios,
                size: 18,
                color: Colors.black,
              ),
            ),
          )
        : const SizedBox(),
    titleSpacing: 0,
    leadingWidth: leadingWidth,
    automaticallyImplyLeading: false,
    // actions: [
    //   Padding(
    //     padding: const EdgeInsets.only(right: 18.0),
    //     child: Row(
    //       children: [
    //         // InkWell(
    //         //   onTap: searchOnTap,
    //         //   child: const Icon(
    //         //     CupertinoIcons.search,
    //         //     color: Colors.black,
    //         //   ),
    //         // ),
    //         // widthBox(width: 15),
    //         InkWell(
    //           onTap: notificationOnTap,
    //           child: Image.asset(
    //             Assets.imagesBlueNotification,
    //             height: 20,
    //             width: 20,
    //             // width: 20,
    //           ),
    //         ),
    //       ],
    //     ),
    //   )
    // ],
  );
}

Widget newUsedSelectionSection({
  required RxBool bool,
  RxInt? secondCondition,
  secondValue,
  RxBool? thirdCondition,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      InkWell(
        onTap: () {
          secondCondition?.value = secondValue;
          thirdCondition?.value = false;
          bool.value = false;
        },
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: bool.value == false
              ? ShapeDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment(-0.99, 0.13),
                    end: Alignment(0.99, -0.13),
                    colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                )
              : ShapeDecoration(
                  color: AppColors.colorF5F5F5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  )),
          child: Row(
            children: [
              Image.asset(
                Assets.imagesNewTruck,
                scale: 3.5,
                color: bool.value == false ? Colors.white : AppColors.black,
              ),
              widthBox(width: 3.5),
              Text(
                '  ${AppTexts.newW}',
                style: black14w500().copyWith(
                    color:
                        bool.value == false ? Colors.white : AppColors.black),
              ),
            ],
          ),
        ),
      ),
      widthBox(width: 20),
      InkWell(
        onTap: () {
          bool.value = true;
          secondCondition?.value = secondValue;
          thirdCondition?.value = false;
        },
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: bool.value == true
              ? ShapeDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment(-0.99, 0.13),
                    end: Alignment(0.99, -0.13),
                    colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                )
              : ShapeDecoration(
                  color: AppColors.colorF5F5F5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  )),
          child: Row(
            children: [
              Image.asset(
                Assets.imagesUserTruck,
                scale: 3.5,
                color: bool.value == true ? Colors.white : AppColors.black,
              ),
              widthBox(width: 3.5),
              Text(
                ' ${AppTexts.used}',
                style: black14w500().copyWith(
                    color: bool.value == true ? Colors.white : AppColors.black),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
