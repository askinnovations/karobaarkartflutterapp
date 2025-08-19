import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import '../../../utils/utils.dart';
import 'otp.dart';
import 'signup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  String selectedValue = "English";

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(height: screenHeight * 0.05),
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        width: 170,
                        margin: const EdgeInsets.symmetric(horizontal: 30.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: AppColors.colorF7F8F8,
                        ),
                        height: 60,
                        child: Center(
                          child: getDropDownField(
                            selectionData: [
                              (AppTexts.english),
                              (AppTexts.hindi),
                            ],
                            selectedValue: selectedValue,
                            callback: (value) {
                              if (value == AppTexts.english) {
                                kHomeController.isEnglish.value = true;
                                setIsLanguage(isEnglish: true);
                              } else {
                                kHomeController.isEnglish.value = false;
                                setIsLanguage(isEnglish: false);
                              }
                            },
                            filledColor: AppColors.primaryColor,
                            hint: AppTexts.selectLanguage,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                      ),
                    ),

                    Image.asset(
                      Assets.imagesLogo,
                      scale: 6,
                      fit: BoxFit.cover,
                    ),
                    // SizedBox(height: screenHeight * 0.08),
                    Text(
                      "${AppTexts.heyThere} ",
                      textAlign: TextAlign.center,
                      style: black16w400(),
                    ),
                    Text(
                      AppTexts.welcomeBack,
                      textAlign: TextAlign.center,
                      style: primary20w700(),
                    ),
                    SizedBox(height: screenHeight * 0.05),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: commonTextField(
                        controller: phoneController,
                        hint: AppTexts.phoneNo,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        inputFormatter: [
                          FilteringTextInputFormatter.digitsOnly,
                          IndianMobileNumberFormatter(),
                        ],
                        validationFunction: (value) {
                          if (value.length > 10 || value.length < 10) {
                            return "Please Enter Valid Number";
                          }
                        },
                        keyboardType: TextInputType.number,
                        prefixWidget: Image.asset(
                          Assets.imagesCall,
                          scale: 3,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.07),
                    InkWell(
                      onTap: () {
                        if (formKey.currentState?.validate() ?? false) {
                          hideKeyBoard(context);
                          kAuthController.loginApiCall(
                              phoneNumber: phoneController.text,
                              callBack: () {
                                Get.to(() => OtpScreen(
                                      phoneNumber: phoneController.text,
                                    ));
                              },
                              errorCallBack: () {
                                Get.to(() => SignupScreen(
                                      isFromLogin: true,
                                      phoneNumber: phoneController.text,
                                    ));
                              });
                        }
                      },
                      child: Image.asset(
                        Assets.imagesLoginbtn,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "${AppTexts.donHaveAnAccountYet} ",
                          style: black14w400(),
                        ),
                        InkWell(
                          onTap: () {
                            Get.offAll(() => SignupScreen(
                                  isFromLogin: false,
                                ));
                          },
                          child: Text(
                            AppTexts.signUp,
                            style: primary15w500(),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
