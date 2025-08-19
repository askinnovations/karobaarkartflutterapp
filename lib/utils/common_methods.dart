import 'dart:convert';
import 'dart:developer';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:karobarkart/utils/utils.dart';
import 'package:url_launcher/url_launcher.dart';

import '../main.dart';

// Future<void> onShare(BuildContext context, {required title, subject}) async {
//   final box = context.findRenderObject() as RenderBox?;
//
//   await Share.share(
//     title,
//     subject: subject,
//     sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
//   );
// }

setIsLogin({required bool isLogin}) {
  getPreference.write(PrefConstants.isLogin, isLogin);
}

setIsIntro({required bool isIntro}) {
  getPreference.write(PrefConstants.isIntro, isIntro);
}

setIsLanguage({required bool isEnglish}) {
  getPreference.write(PrefConstants.language, isEnglish);
}

bool getIsEnglish() {
  return (getPreference.read(PrefConstants.language) ?? false);
}

bool getIsLogin() {
  return (getPreference.read(PrefConstants.isLogin) ?? false);
}

bool getIsIntro() {
  return (getPreference.read(PrefConstants.isIntro) ?? false);
}

setCountyCode({required String countyCode}) {
  getPreference.write(PrefConstants.countyCode, countyCode);
}

String? getCountyCode() {
  return (getPreference.read(PrefConstants.countyCode));
}

setUserEmail({required String? email}) {
  getPreference.write(PrefConstants.userEmail, email);
}

String? getUserEmail() {
  return (getPreference.read(PrefConstants.userEmail));
}

setIsGoogleLogin({required bool isLogin}) {
  getPreference.write(PrefConstants.isGoogleLogin, isLogin);
}

bool getIsGoogleLogin() {
  return (getPreference.read(PrefConstants.isGoogleLogin) ?? false);
}

bool getIsGuest() {
  return (getPreference.read(PrefConstants.isGuest) ?? false);
}

double roundToDecimal(double value, int places) {
  double mod = math.pow(10.0, places).toDouble();
  return ((value * mod).round().toDouble() / mod);
}

getFcmToken() {
  return getPreference.read(PrefConstants.fcmTokenPref) ?? "";
}

setFcmToken(String value) {
  getPreference.write(PrefConstants.fcmTokenPref, value);
}

hideKeyBoard(BuildContext context) {
  FocusScope.of(context).requestFocus(FocusNode());
}

isNotEmptyString(String? string) {
  return string != null && string.isNotEmpty;
}

getObject(String key) {
  return getPreference.read(key) != null ? json.decode(getPreference.read(key)) : null;
}

setObject(String key, value) {
  getPreference.write(key, json.encode(value));
}

showLog(text) {
  // if (kDebugMode) {
  log((text ?? "").toString());
  // }
}

readStringDataFromPref(String key) {
  return getPreference.read(key);
}

///to check if string is empty or null
//use it like string.checkIsNotEmptyOrNull
// it will return bool

extension IsNotEmpty on String? {
  bool get isNotEmptyOrNull {
    return this != null && (this?.trim().isNotEmpty ?? false);
  }
}

// extension StringExtension on String {
//   String capitalize() {
//     return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
//   }
// }

String extractHours(String timeString) {
  final RegExp hourPattern = RegExp(r'(\d+)h');
  final match = hourPattern.firstMatch(timeString);

  if (match != null) {
    // Returns the hour part including 'h' (e.g., "11h")
    return match.group(0) ?? "";
  }

  return ""; // Return an empty string if no match is found
}

launchURL(String url, {bool forceWeb = false}) async {
  if (await canLaunch(url)) {
    await launch(url, universalLinksOnly: forceWeb, forceWebView: forceWeb, forceSafariVC: forceWeb);
  } else {
    showSnackBar(message: "could not launch $url", title: ApiConfig.error);
    // throw 'Could not launch $url';
  }
}

passwordValidation(String value, {bool? isConfirm, String? oldValue}) {
  return value.toString().isEmpty
      ? "Please Enter Password."
      : value.toString().length < 6
          ? "Password length must be 6 characters."
          : isConfirm ?? false
              ? oldValue == value
                  ? null
                  : "Both new Password must be same."
              : null;
}

dateFormatter(String? dateTime, {String? dateFormat}) {
  final DateTime now = DateTime.now().toLocal();
  DateFormat formatter = DateFormat(dateFormat ?? 'yyyy-MM-dd');
  final String formatted;
  if (isNotEmptyString(dateTime)) {
    // 'yyyy-MM-dd'
    formatted = formatter.format(DateFormat('yyyy-MM-dd').parse(dateTime!).toLocal());
  } else {
    formatted = formatter.format(now);
  }
  return formatted;
}

timeFormatter(String? dateTime, {String? dateFormat}) {
  final DateTime now = DateTime.now();
  DateFormat formatter = DateFormat(dateFormat ?? "hh:mm a");
  final String formatted;
  if (isNotEmptyString(dateTime)) {
    formatted = formatter.format(DateTime.parse(dateTime!).toLocal());
  } else {
    formatted = formatter.format(now.toLocal());
  }
  return formatted;
}

timeDifferent(String specificTimeString) {
  DateTime specificTime = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parseUtc(specificTimeString);
  DateTime now = DateTime.now().toUtc();
  Duration difference = now.difference(specificTime);
  print(difference);
  int minutes = difference.inMinutes;
  int seconds = difference.inSeconds % 60;
  String formattedDifference = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  return formattedDifference;
}

String timeDifferentInFormat(String specificTimeString) {
  List v = specificTimeString.split("");
  v.removeAt(10);
  v.insert(10, " ");
  v.removeLast();
  String str = v.join("");

  kAuctionController.hour.value = 0;
  kAuctionController.min.value = 0;
  kAuctionController.sec.value = 0;
  DateTime specificTime = DateTime.parse(str);
  // DateTime specificTime = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(specificTimeString, true).toLocal();
  DateTime currentTime = DateTime.now();
  // DateTime currentTime = DateTime.now().toUtc();
  Duration difference = specificTime.difference(currentTime);
  kAuctionController.hour.value = difference.inHours;
  kAuctionController.min.value = difference.inMinutes % 60;
  kAuctionController.sec.value = difference.inSeconds % 60;

  return "${difference.inHours}:${difference.inMinutes % 60 < 10 ? "0${difference.inMinutes % 60}" : difference.inMinutes % 60}:${difference.inSeconds % 60 < 10 ? "0${difference.inSeconds % 60}" : difference.inSeconds % 60}";
  print(
      "vvvvvvvvvvvvvvvvvvvvv =====> ${kAuctionController.hour.value.toString().padLeft(2, '0')}:${kAuctionController.hour.value.toString().padLeft(2, '0')}:${kAuctionController.hour.value.toString().padLeft(2, '0')}");
}

String shortNumberGenerator(num num) {
  return NumberFormat.compactSimpleCurrency().format(num);
}

String convertIsoToCustomFormat(String isoString) {
  // Parse the ISO string to DateTime
  DateTime dateTime = DateTime.parse(isoString).toLocal(); // Convert to local time

  // Define the desired format
  DateFormat formatter = DateFormat('dd-MM-yyyy HH:mm');

  // Format the DateTime object to the desired format
  String formattedString = formatter.format(dateTime);

  return formattedString;
}

bool isURL(String s) => hasMatch(s, r"[\w-]+(\.[\w-]+)+([\w.,@?^=%&amp;:/~+#-]*[\w@?^=%&amp;/~+#-])?");

bool isZipValid(String s) => RegExp(r"^[a-z0-9][a-z0-9\- ]{0,10}[a-z0-9]$", caseSensitive: false).hasMatch(s);

bool hasMatch(String? value, String pattern) {
  return (value == null) ? false : RegExp(pattern).hasMatch(value);
}

String transformString(String input) {
  if (input.length < 4) {
    return input; // Return the original string if it's too short to transform
  }

  String firstPart = input.substring(0, 3); // Get the first 3 characters
  String lastPart = input.substring(input.length - 1); // Get the last character
  String middlePart = "***"; // Define the middle part

  return '$firstPart$middlePart$lastPart'; // Concatenate and return the result
}

bool isPercentage(String s) => hasMatch(s, r"(^100(\.0{1,2})?$)|(^([1-9]([0-9])?|0)(\.[0-9]{1,2})?$)");

String convertIsoToTimeDifference(String isoString) {
  DateTime targetDateTime = DateTime.parse(isoString).toUtc();
  DateTime now = DateTime.now().toUtc();
  Duration difference = now.difference(targetDateTime);
  int hours = difference.inHours.abs();
  int minutes = difference.inMinutes.remainder(60).abs();
  return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')} Hrs';
}

percentageValidation(String value) {
  return value.toString().isEmpty
      ? "Please Enter percentage value."
      : value.toString().length > 5
          ? "Percentage maximum length must be less then 4"
          : !isPercentage(value)
              ? "Please enter valid percentage value."
              : null;
}

bool isPhoneNumber(String s) {
  if (s.length > 16 || s.length < 8) return false;
  return hasMatch(s, r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-\s\./0-9]*$');
}

emailOrPhoneValidation(String data, {bool? isMobileOnly}) {
  if (data.toString().isEmpty) {
    return (isMobileOnly ?? false) ? "Please Enter Phone number." : "Please Enter Email or Phone number.";
  } else if (data.toString().isNumericOnly || (isMobileOnly ?? false)) {
    if (!isPhoneNumber(data)) {
      return "Enter Valid Phone number.";
    }
    /*else if (data.toString().removeAllWhitespace.length >= 15 || data.toString().removeAllWhitespace.length <= 9) {
      return "Enter Valid Phone number.";
    }*/
    else {
      return null;
    }
  } else {
    if (!GetUtils.isEmail(data)) {
      return "Enter Valid Email.";
    } else {
      return null;
    }
  }
}

String differenceAgo(DateTime dateTime) {
  return dateTime.toLocal().day == DateTime.now().toLocal().day ? convertToAgo(dateTime.toLocal()) : DateFormat("dd MMMM yy").format(dateTime.toLocal());
}

String getTimeDifference(String dateString) {
  // print(dateString);
  // Input 1: Current DateTime
  // DateTime currentDateTime = DateTime.now()/*.toLocal()*/;
  String currentDateTime = DateFormat("yyyy-MM-dd HH:mm:ss'Z'").format(DateTime.now());
  /*.toLocal();*/

  // Input 2: Date String
  // String dateString = "2023-09-16 09:36:00.323Z";
  DateTime inputDateTime = DateTime.parse(dateString) /*.toLocal()*/;
  // print(inputDateTime);
  // print(inputDateTime);
  // print(inputDateTime);
  // print(currentDateTime);

  // Calculate the difference
  Duration difference = inputDateTime.difference(DateTime.parse(currentDateTime));

  // Calculate the number of days
  int daysDifference = difference.inDays;

  // Output
  // print('$inputDateTime inputDateTime');
  // print('$currentDateTime currentDateTime');
  // print('${difference.inDays} Days');
  // print('${difference.inMinutes} minuts');
  // print('$difference Days Days');
  return daysDifference.toString();
}

String formatRelativeTime(String datetimeString) {
  DateTime dateTime = DateTime.parse(datetimeString).toLocal();
  DateTime now = DateTime.now();
  Duration difference = now.difference(dateTime);

  if (difference.inDays >= 1) {
    return '${difference.inDays}d${difference.inDays == 1 ? '' : ''}';
  } else if (difference.inHours >= 1) {
    return '${difference.inHours}h${difference.inHours == 1 ? '' : ''}';
  } else if (difference.inMinutes >= 1) {
    return '${difference.inMinutes}min${difference.inMinutes == 1 ? '' : ''}';
  } else {
    return 'Just now';
  }
}

String formatTime(String dateTimeString) {
  // Parse the string into a DateTime object
  DateTime dateTime = DateTime.parse(dateTimeString);

  // Create a DateFormat to format the DateTime object
  DateFormat formatter = DateFormat('hh:mm a');

  // Format the time part of the DateTime object
  return formatter.format(dateTime);
}

String formatDate(String dateTimeString) {
  // Parse the string into a DateTime object
  DateTime dateTime = DateTime.parse(dateTimeString);

  // Create a DateFormat to format the DateTime object
  DateFormat formatter = DateFormat("EEEE, MMMM d, yyyy");

  // Format the DateTime object
  return formatter.format(dateTime);
}

String serviceTimeFunction(int serviceTime) {
  RxInt serviceHours = 0.obs;

  RxInt serviceRemainingMinutes = 0.obs;
  Rx<Duration> serviceTimeDuration = const Duration(hours: 0, minutes: 0).obs;

  serviceTimeDuration.value = Duration(minutes: int.parse(serviceTime.toString()));
  serviceHours.value = serviceTimeDuration.value.inHours;
  serviceRemainingMinutes.value = serviceTimeDuration.value.inMinutes % 60;
  return serviceRemainingMinutes.value == 0
      ? "${serviceHours.value}h"
      : serviceRemainingMinutes.value < 60
          ? "${serviceRemainingMinutes.value}m"
          : "${serviceHours.value}h ${serviceRemainingMinutes.value}m";
}

String convertToAgo(DateTime input) {
  Duration diff = DateTime.now().difference(input);

  if (diff.inHours >= 1) {
    return diff.inHours > 1 ? '${diff.inHours} hour ago' : '${diff.inHours} hours ago';
  } else if (diff.inMinutes >= 1) {
    return diff.inMinutes > 1 ? '${diff.inMinutes} minute ago' : '${diff.inMinutes} minutes ago';
  } else if (diff.inSeconds >= 1) {
    return diff.inSeconds > 1 ? '${diff.inSeconds} second ago' : '${diff.inSeconds} seconds ago';
  } else {
    return 'just now';
  }
}

String currencyFormatter(String amount, {String? symbol, String? emptyStringPlaceHolder}) {
  if (amount == '-' || amount.trim() == 'null' || amount == '') {
    return emptyStringPlaceHolder ?? 'N/A';
  } else {
    return NumberFormat.currency(name: symbol ?? "\$", decimalDigits: 0).format(double.parse(amount));
  }
}

emptyFieldValidation(value) {
  return value.toString().isEmpty || value == null ? notEmptyFieldMessage : null;
}

String formNum(TextEditingController controller) {
  if (controller.text.isNotEmpty) {
    showLog("s ===> ${controller.selection.base.offset}");

    int position = controller.selection.base.offset;
    showLog("NumberFormat.currency ===> ${NumberFormat().format(double.parse(controller.text.replaceAll(",", "")))}");
    controller.text = NumberFormat().format(double.parse(controller.text.replaceAll(",", "")));
    int specialCharLength = 0;
    if (controller.text.contains(",")) {
      specialCharLength = controller.text.split(",").length - 1;
    }

    showLog("xxx ===> ${controller.text.split(",").length - 1}");
    showLog("position ===> $position");
    // controller.selection = TextSelection.fromPosition(TextPosition(offset: position + specialCharLength));
    controller.selection = TextSelection.fromPosition(TextPosition(offset: position));
    showLog("controller.selection ===> ${controller.selection}");
  }
  return controller.text;
}

final priceFormatterList = <TextInputFormatter>[
  FilteringTextInputFormatter.deny("."),
  FilteringTextInputFormatter.deny("-"),
  FilteringTextInputFormatter.deny(" "),
  PriceInputFormatter(),
  LengthLimitingTextInputFormatter(11),
];

class PriceInputFormatter extends TextInputFormatter {
  static const separator = ','; // Change this to '.' for other locales

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // Short-circuit if the new value is empty
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Handle "deletion" of separator character
    String oldValueText = oldValue.text.replaceAll(separator, '');
    String newValueText = newValue.text.replaceAll(separator, '');

    if (oldValue.text.endsWith(separator) && oldValue.text.length == newValue.text.length + 1) {
      newValueText = newValueText.substring(0, newValueText.length - 1);
    }

    // Only process if the old value and new value are different
    if (oldValueText != newValueText) {
      int selectionIndex = newValue.text.length - newValue.selection.extentOffset;
      final chars = newValueText.split('');

      String newString = '';
      for (int i = chars.length - 1; i >= 0; i--) {
        if ((chars.length - 1 - i) % 3 == 0 && i != chars.length - 1) newString = separator + newString;
        newString = chars[i] + newString;
      }

      return TextEditingValue(
        text: newString,
        selection: TextSelection.collapsed(
          offset: newString.length - selectionIndex,
        ),
      );
    }

    // If the new value and old value are the same, just return as-is
    return newValue;
  }
}

String getGoogleMapImage(double lat, double long) {
  return "https://maps.googleapis.com/maps/api/staticmap?center=$lat,%20$long&zoom=12&size=512x250&markers=size:mid%7Ccolor:red%7C$lat,%20$long&key=${PrefConstants.googleApiKey}";
}

void shareLatLongUrl({required double lat, required double long}) async {
  String url = "https://www.google.com/maps/search/?api=1&query=$lat,$long";
  showLog("shareLatLongUrl ===> $url");
  // launchURL(url);
}

String getAddressLine(String floorNo, String address) {
  return "${(floorNo.isEmpty) ? "" : "$floorNo, "}$address";
}

String calculateDistance(lat1, lon1, lat2, lon2) {
  var p = 0.017453292519943295;
  var c = math.cos;
  var a = 0.5 - c((lat2 - lat1) * p) / 2 + c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;
  return (12742 * math.asin(math.sqrt(a)) * 0.621371).toStringAsFixed(2);
}

DateTime? exitBackPressTime;
DateTime? currentBackPressTime;

// Future<bool> onWillPop() {
//   if (kMainController.selectedBottomIndex.value != 0) {
//     kMainController.selectedBottomIndex.value = 0;
//     return Future.value(false);
//   } else {
//     DateTime now = DateTime.now();
//     if (currentBackPressTime == null || now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
//       currentBackPressTime = now;
//       showSnackBar(message: "Back again to Exit!", title: appName, backgroundColor: AppColors.black);
//       // Fluttertoast.showToast(msg: 'Back again to Exit!');
//       return Future.value(false);
//     }
//   }
//   return Future.value(true);
// }

Future<void> openMap(double latitude, double longitude) async {
  String googleMapsUrl = "https://www.google.com/maps/search/?api=1&query=$latitude,$longitude";
  // if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
  //   await launchUrl((Uri.parse(googleMapsUrl)));
  // } else {
  //   throw 'Could not open the map.';
  // }
}

String detectLanguage({required String string}) {
  String languageCodes = 'en';

  final RegExp arabic = RegExp(r'^[\u0621-\u064A]+');

  if (arabic.hasMatch(string)) languageCodes = 'ar';
  // showLog('languageCodes languageCodes ${languageCodes}');
  return languageCodes;
}

TextStyle detectedStyle() {
  return black17w400(isArabic: true);
}

RegExp arabicLanguageExp() {
  return RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0–\u08FF\uFB50–\uFDFF\uFE70–\uFEFF]+', multiLine: true);
}

String formatNumber(int value) {
  final formatter = NumberFormat('#,##,###');
  return formatter.format(value);
}
