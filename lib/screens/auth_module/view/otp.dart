import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:karobarkart/app_binding/app_binding.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/main_screen/views/main_screen.dart';
import 'package:karobarkart/utils/app_texts.dart';
import 'package:karobarkart/utils/colors.dart';
import 'package:karobarkart/utils/common_methods.dart';
import 'package:karobarkart/utils/common_widget.dart';
import 'package:karobarkart/utils/font_styles.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import 'login.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return StreamBuilder(
        stream: kAuthController.loginModel.stream,
        builder: (context, snapshot) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  heightBox(height: Get.height * 0.04),
                  commonBackButton(onTap: () {
                    Get.offAll(const LoginScreen());
                  }),
                  // heightBox(height: Get.height * 0.04),
                  SizedBox(height: screenHeight * 0.1),
                  Text(
                    AppTexts.enterOTP,
                    textAlign: TextAlign.center,
                    style: primary20w700(),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Text(
                    AppTexts.weHaveJustSentYouDigitCodeViaYour,
                    textAlign: TextAlign.center,
                    style: black14w400().copyWith(color: AppColors.color78828A),
                  ).paddingSymmetric(horizontal: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        '${AppTexts.phoneNo} : ',
                        textAlign: TextAlign.center,
                        style: black14w400()
                            .copyWith(color: AppColors.color78828A),
                      ),
                      Text(
                        widget.phoneNumber,
                        style: primary14w400(),
                      ),
                    ],
                  ),
                  Text(
                      "Otp ===> ${kAuthController.loginModel.value.data?.otp ?? 0}"),
                  SizedBox(height: screenHeight * 0.06),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: screenWidth * 0.10),
                    child: PinCodeTextField(
                      controller: otpController,
                      length: 4,
                      appContext: context,
                      obscureText: false,
                      validator: (value) {
                        return emptyFieldValidation(value);
                      },
                      cursorColor: Colors.black,
                      enablePinAutofill: true,
                      animationType: AnimationType.fade,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      textStyle: primary18w500(),
                      keyboardType: TextInputType.number,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(5),
                        fieldHeight: 50,
                        fieldWidth: 50,
                        borderWidth: 1,
                        activeBorderWidth: 1,
                        activeFillColor: AppColors.black.withOpacity(0.08),
                        activeColor: AppColors.black.withOpacity(0.08),
                        disabledColor: AppColors.black.withOpacity(0.08),
                        inactiveFillColor: AppColors.black.withOpacity(0.08),
                        inactiveColor: AppColors.black.withOpacity(0.08),
                        selectedFillColor: AppColors.black.withOpacity(0.08),
                        selectedColor: AppColors.black.withOpacity(0.08),
                      ),
                      autoFocus: true,
                      animationDuration: const Duration(milliseconds: 300),
                      onCompleted: (v) {
                        // if (kAuthController.loginModel.value.data?.otp == otpController.text) {
                        //   kAuthController.currentIndex.value = 0;
                        //   Navigator.of(context).push(
                        //     MaterialPageRoute(builder: (context) => const MainScreen()),
                        //   );
                        // } else {
                        //   showSnackBar(title: "Failed", message: "Please Enter Valid OTP");
                        // }
                        kAuthController.otpVerificationApiCall(
                            phoneNumber: widget.phoneNumber,
                            otp: int.parse(otpController.text),
                            callBack: () {
                              kAuthController.currentIndex.value = 0;
                              Get.offAll(() => const MainScreen());
                              // Navigator.of(context).pushReplacement(
                              //   MaterialPageRoute(builder: (context) => const MainScreen()),
                              // );
                            });
                      },
                      onChanged: (value) {},
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.06),
                  InkWell(
                      onTap: () {},
                      child: Image.asset(
                        Assets.imagesOtpbtn,
                      )),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${AppTexts.didnReceiveCode} ",
                        style: black14w400(),
                      ),
                      InkWell(
                        onTap: () {
                          kAuthController.loginApiCall(
                              phoneNumber: widget.phoneNumber,
                              errorCallBack: () {});
                        },
                        child: Text(
                          AppTexts.resendCode,
                          style: primary15w500(),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }
}
