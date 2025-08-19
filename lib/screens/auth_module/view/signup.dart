import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/auth_module/view/login.dart';
import '../../../utils/utils.dart';
import 'otp.dart';
import 'package:dio/dio.dart' as dio;

class SignupScreen extends StatefulWidget {
  final bool isFromLogin;
  final String? phoneNumber;
  const SignupScreen({super.key, required this.isFromLogin, this.phoneNumber});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  RxBool isSwitched = false.obs;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController firmController = TextEditingController();
  final TextEditingController panCardController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController businessController = TextEditingController();
  final TextEditingController secondPhoneController = TextEditingController();
  final TextEditingController accountHolderController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController bankIFSCController = TextEditingController();
  final TextEditingController paymentController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  File? identityCardImage;
  File? businessProofImage;
  XFile? businessProofImagePath;
  XFile? identityCardImagePath;

  RxBool isIdentityProof = true.obs;
  final picker = ImagePicker();

  @override
  void initState() {
    if(widget.isFromLogin){
      secondPhoneController.text = widget.phoneNumber ?? '';
    }
    super.initState();
  }

  Future getImage({required ImageSource source}) async {
    XFile? pickedFile = await ImagePicker().pickImage(source: source);
    isIdentityProof.value == true ? identityCardImagePath = pickedFile : businessProofImagePath = pickedFile;
    setState(() {
      if (pickedFile != null) {
        if (isIdentityProof.value == true) {
          identityCardImage = File(pickedFile.path);
        } else {
          businessProofImage = File(pickedFile.path);
        }
        showLog("file path =====> ${isIdentityProof.value ? identityCardImage : businessProofImage}");
      } else {
        showLog(AppTexts.noImageSelected);
      }
    });
  }

  void _showUploadOptionsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.camera),
              title: Text(AppTexts.uploadFromCamera),
              onTap: () {
                Navigator.pop(context);
                getImage(
                  source: ImageSource.camera,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(AppTexts.uploadFromGallery),
              onTap: () {
                Navigator.pop(context);
                getImage(
                  source: ImageSource.gallery,
                );
              },
            ),
          ],
        );
      },
    );
  }

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: StreamBuilder(
          stream: isSwitched.stream,
          builder: (context, snapshot) {
            return StreamBuilder(
                stream: kHomeController.isEnglish.stream,
                builder: (context, snapshot) {
                  return Form(
                    key: formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          heightBox(height: Get.height * 0.04),
                          commonBackButton(onTap: () {
                            Get.offAll(const LoginScreen());
                          }),
                          heightBox(height: Get.height * 0.04),
                          Text(
                            AppTexts.createNewAccount,
                            textAlign: TextAlign.center,
                            style: primary20w700(),
                          ),
                          Text(
                            AppTexts.itWillHelpUsToKnowMoreAboutYou,
                            textAlign: TextAlign.center,
                            style: black12w400().copyWith(color: AppColors.color7B6F72),
                          ),
                          SizedBox(height: screenHeight * 0.06),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppTexts.areYouADealer,
                                      style: primary14w600(),
                                    ),
                                    Transform.scale(
                                      scale: 0.8,
                                      child: CupertinoSwitch(
                                        activeColor: AppColors.colorEC6F25,
                                        value: isSwitched.value,
                                        // changes the state of the switch
                                        onChanged: (value) {
                                          isSwitched.value = value;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                heightBox14(height: 32),
                                commonTextField(
                                  prefixWidget: Image.asset(
                                    Assets.iconsPhUser,
                                    scale: 4,
                                  ),
                                  hint: AppTexts.fullName,
                                  controller: nameController,
                                ),
                                heightBox14(),
                                commonTextField(
                                  prefixWidget: Image.asset(
                                    Assets.iconsEmail,
                                    scale: 30,
                                    color: AppColors.color7B6F72,
                                  ),
                                  validationFunction: (value) {
                                    return emailOrPhoneValidation(value);
                                  },
                                  hint: AppTexts.emailUs,
                                  controller: emailController,
                                ),
                                isSwitched.value == false ? const SizedBox() : heightBox14(),
                                isSwitched.value == false
                                    ? const SizedBox()
                                    : commonTextField(
                                        prefixWidget: Image.asset(
                                          Assets.iconsFirmIcon,
                                          scale: 4,
                                        ),
                                        hint: AppTexts.firmName,
                                        controller: firmController,
                                      ),
                                heightBox14(),
                                commonTextField(
                                  prefixWidget: Image.asset(
                                    Assets.imagesCall,
                                    scale: 4,
                                  ),
                                  hint: AppTexts.phoneNo,
                                  keyboardType: TextInputType.number,
                                  controller: secondPhoneController,
                                ),
                                heightBox14(),
                                commonTextField(
                                  prefixWidget: Image.asset(
                                    Assets.iconsLocation,
                                    scale: 4,
                                  ),
                                  hint: AppTexts.address,
                                  controller: addressController,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                isSwitched.value == false ? const SizedBox() :Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "${AppTexts.bankDetaile}",
                                      style: black14w400(),
                                    )),
                                isSwitched.value == false ? const SizedBox() : heightBox14(height: 10),
                                isSwitched.value == false
                                    ? const SizedBox()
                                    : isSwitched.value == false
                                        ? const SizedBox()
                                        : commonTextField(
                                            prefixWidget: const Icon(
                                              Icons.account_balance_outlined,
                                              color: AppColors.color7B6F72,
                                              size: 18,
                                            ),

                                            validationFunction: (value) {
                                              if (value.toString().length > 12 && value.toString().length < 10) {
                                                return "Please Enter Valid Account Number";
                                              }
                                            },
                                            keyboardType: TextInputType.number,
                                            hint: AppTexts.accountNumber,
                                            controller: accountNumberController,
                                          ),
                                isSwitched.value == false ? const SizedBox() : heightBox14(),
                                isSwitched.value == false
                                    ? const SizedBox()
                                    : isSwitched.value == false
                                        ? const SizedBox()
                                        : commonTextField(
                                            prefixWidget: Image.asset(
                                              Assets.imagesIfsc,
                                              scale: 30,
                                              color: AppColors.color7B6F72,
                                            ),
                                            validationFunction: (value) {
                                              if (value.toString().length > 12 && value.toString().length < 10) {
                                                return "Please Enter Valid Account Number";
                                              }
                                            },
                                            hint: AppTexts.bankIFSCNumber,
                                            controller: bankIFSCController,
                                          ),
                                isSwitched.value == false ? const SizedBox() : heightBox14(),
                                isSwitched.value == false
                                    ? const SizedBox()
                                    : isSwitched.value == false
                                        ? const SizedBox()
                                        : commonTextField(
                                            prefixWidget: const Icon(
                                              Icons.account_circle_outlined,
                                              color: AppColors.color7B6F72,
                                              size: 18,
                                            ),
                                            hint: AppTexts.accountHolderName,
                                            controller: accountHolderController,
                                          ),
                                heightBox14(),
                                isSwitched.value == false ? const SizedBox() : heightBox(height: 18),
                                isSwitched.value == false
                                    ? const SizedBox()
                                    : Container(
                                        height: 150,
                                        decoration: BoxDecoration(
                                          color: AppColors.fieldColor,
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Stack(
                                          children: [
                                            Center(
                                              child: identityCardImage == null
                                                  ? Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            isIdentityProof.value = true;
                                                            _showUploadOptionsBottomSheet(
                                                              context,
                                                            );
                                                          },
                                                          child: Image.asset(
                                                            'assets/images/add.png',
                                                            height: 36,
                                                            width: 36,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        Text(AppTexts.addYourPanOrAadharCardPhoto),
                                                      ],
                                                    )
                                                  : Image.file(
                                                      identityCardImage ?? File(""),
                                                      height: 200,
                                                      width: double.infinity,
                                                      fit: BoxFit.cover,
                                                    ),
                                            ),
                                            if (identityCardImage != null)
                                              Positioned(
                                                top: 0,
                                                right: 0,
                                                child: IconButton(
                                                  icon: const Icon(
                                                    Icons.close,
                                                    color: Colors.red,
                                                  ),
                                                  onPressed: () {
                                                    isIdentityProof.value = true;
                                                    _showUploadOptionsBottomSheet(
                                                      context,
                                                    );
                                                  },
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                isSwitched.value == false ? const SizedBox() : heightBox(height: 18),
                                isSwitched.value == false
                                    ? const SizedBox()
                                    : Container(
                                        height: 150,
                                        decoration: BoxDecoration(
                                          color: AppColors.fieldColor,
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Stack(
                                          children: [
                                            Center(
                                              child: businessProofImage == null
                                                  ? Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            isIdentityProof.value = false;
                                                            _showUploadOptionsBottomSheet(
                                                              context,
                                                            );
                                                          },
                                                          child: Image.asset(
                                                            'assets/images/add.png',
                                                            height: 36,
                                                            width: 36,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        Text(AppTexts.businessProof),
                                                      ],
                                                    )
                                                  : Image.file(
                                                      businessProofImage ?? File(""),
                                                      height: 200,
                                                      width: double.infinity,
                                                      fit: BoxFit.cover,
                                                    ),
                                            ),
                                            if (businessProofImage != null)
                                              Positioned(
                                                top: 0,
                                                right: 0,
                                                child: IconButton(
                                                  icon: const Icon(
                                                    Icons.close,
                                                    color: Colors.red,
                                                  ),
                                                  onPressed: () {
                                                    isIdentityProof.value = false;
                                                    _showUploadOptionsBottomSheet(
                                                      context,
                                                    );
                                                  },
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                SizedBox(height: screenHeight * 0.04),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () async {
                              var formData = dio.FormData.fromMap(isSwitched.value == false
                                  ? {
                                      'userName': nameController.text,
                                      'address': addressController.text,
                                      'phoneNumber': secondPhoneController.text,
                                      'email': emailController.text,
                                      'userType': 'user',
                                    }
                                  : {
                                      'docImage': [await dio.MultipartFile.fromFile("${identityCardImagePath?.path}", filename: 'identity Image of ${nameController.text}')],
                                      'businessProof': [await dio.MultipartFile.fromFile("${businessProofImagePath?.path}", filename: 'Business Proof of ${nameController.text}')],
                                      'userName': nameController.text,
                                      'address': addressController.text,
                                      'phoneNumber': secondPhoneController.text,
                                      'email': emailController.text,
                                      'userType': "dealer",
                                      'firmName': firmController.text,
                                      'bankAccNo': accountNumberController.text,
                                      'bankAccName': accountHolderController.text,
                                      'ifscCode': bankIFSCController.text
                                    });

                              if (isSwitched.value) {
                                if (businessProofImage != null) {
                                  if (identityCardImage != null) {
                                    if (formKey.currentState?.validate() ?? false) {
                                      kAuthController.signUpApiCall(formData, callBack: () {
                                        kAuthController.loginApiCall(phoneNumber: secondPhoneController.text,callBack: (){
                                          Get.to(() => OtpScreen(phoneNumber: secondPhoneController.text));
                                        }, errorCallBack: () {});
                                      }, isSignUp: true);
                                    }
                                  } else {
                                    showSnackBar(title: "Failed", message: "Please Upload Pan Or Aadhar Card");
                                  }
                                } else {
                                  showSnackBar(title: "Failed", message: "Please Upload Business Proof");
                                }
                              } else {
                                if (nameController.text.isNotEmptyOrNull &&
                                    emailController.text.isNotEmptyOrNull &&
                                    secondPhoneController.text.isNotEmptyOrNull &&
                                    addressController.text.isNotEmptyOrNull) {
                                  kAuthController.signUpApiCall(formData, callBack: () {
                                    kAuthController.loginApiCall(phoneNumber: secondPhoneController.text,callBack: (){
                                      Get.to(() => OtpScreen(phoneNumber: secondPhoneController.text));
                                    }, errorCallBack: () {  });
                                  }, isSignUp: true);
                                } else {
                                  showSnackBar(title: "Failed", message: "Please Fill The Fields");
                                }
                              }
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 20),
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
                              height: 60,
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      Assets.iconsSignup,
                                      scale: 4,
                                    ),
                                    Text(
                                      "  ${AppTexts.signUp}",
                                      style: white18w700(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          heightBox(height: 15),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "${AppTexts.haveAnAccount} ",
                                style: black14w400(),
                              ),
                              InkWell(
                                onTap: () {
                                  Get.offAll(() => const LoginScreen());
                                },
                                child: Text(
                                  AppTexts.logIn,
                                  style: primary15w500(),
                                ),
                              ),
                            ],
                          ),
                          heightBox(),
                        ],
                      ),
                    ),
                  );
                });
          }),
    );
  }
}
// socket listen,abhi bidding list,watch live msg in text
