import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import '../../main_screen/views/main_screen.dart';

class EdiProfileScreen extends StatefulWidget {
  const EdiProfileScreen({super.key});

  @override
  State<EdiProfileScreen> createState() => _EdiProfileScreenState();
}

class _EdiProfileScreenState extends State<EdiProfileScreen> {
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController ifscCode = TextEditingController();
  TextEditingController bankAccName = TextEditingController();
  TextEditingController bankAccNo = TextEditingController();
  TextEditingController firmController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    nameController.text = kAuthController.getUserAllDataModel.value.data?.userName ?? '';
    addressController.text = kAuthController.getUserAllDataModel.value.data?.address ?? '';
    email.text = kAuthController.getUserAllDataModel.value.data?.email ?? '';
    phoneNumber.text = kAuthController.getUserAllDataModel.value.data?.phoneNumber ?? '';
    if (kAuthController.getUserAllDataModel.value.data?.userType == "dealer") {
      ifscCode.text = kAuthController.getUserAllDataModel.value.data?.ifscCode ?? '';
      bankAccName.text = kAuthController.getUserAllDataModel.value.data?.bankAccName ?? '';
      bankAccNo.text = kAuthController.getUserAllDataModel.value.data?.bankAccNo ?? '';
      firmController.text = kAuthController.getUserAllDataModel.value.data?.firmName ?? '';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: kAuthController.getUserAllDataModel.stream,
              builder: (context, snapshot) {
                return WillPopScope(
                  onWillPop: () async {
                    kAuthController.currentIndex.value = 4;
                    Get.offAll(() => const MainScreen());
                    return false;
                  },
                  child: Scaffold(
                    backgroundColor: Colors.white,
                    appBar: AppBar(
                      backgroundColor: Colors.white,
                      title: Text(
                        AppTexts.editProfile,
                        style: primary14w600(),
                      ),
                      leading: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () {
                            kAuthController.currentIndex.value = 4;
                            Get.offAll(() => const MainScreen());
                          },
                          child: const Icon(
                            Icons.arrow_back_ios,
                            size: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      elevation: 0,
                      titleSpacing: 0,
                      automaticallyImplyLeading: false,
                    ),
                    body: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: kAuthController.getUserAllDataModel.value.data?.userType == "dealer"
                          ? Form(
                              key: formKey,
                              child: Column(
                                children: [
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
                                      Assets.iconsFirmIcon,
                                      scale: 4,
                                    ),
                                    hint: AppTexts.firmName,
                                    controller: firmController,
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
                                  heightBox14(),
                                  commonTextField(
                                    prefixWidget: Image.asset(
                                      Assets.iconsEmail,
                                      scale: 30,
                                      color: AppColors.color7B6F72,
                                    ),
                                    readOnly: true,
                                    hint: AppTexts.emailUs,
                                    controller: email,
                                  ),
                                  heightBox14(),
                                  commonTextField(
                                    prefixWidget: Image.asset(
                                      Assets.imagesCall,
                                      scale: 4,
                                    ),
                                    hint: AppTexts.phoneNo,
                                    readOnly: true,
                                    controller: phoneNumber,
                                  ),
                                  heightBox14(),
                                  commonTextField(
                                    prefixWidget: const Icon(
                                      Icons.account_circle_outlined,
                                      color: AppColors.color7B6F72,
                                      size: 18,
                                    ),
                                    hint: AppTexts.accountHolderName,
                                    controller: bankAccName,
                                  ),
                                  heightBox14(),
                                  commonTextField(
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
                                    controller: bankAccNo,
                                  ),
                                  heightBox14(),
                                  commonTextField(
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
                                    controller: ifscCode,
                                  ),
                                  heightBox(height: 25),
                                  InkWell(
                                    onTap: () {
                                      var formData = dio.FormData.fromMap({
                                        'userName': nameController.text,
                                        'address': addressController.text,
                                        'firmName': firmController.text,
                                        'bankAccNo': bankAccNo.text,
                                        'bankAccName': bankAccName.text,
                                        'ifscCode': ifscCode.text
                                      });
                                      kAuthController.signUpApiCall(formData, callBack: () {}, isSignUp: true);
                                    },
                                    child: gradientRoundedContainer(
                                      title: "Save",
                                      width: double.infinity,
                                      style: white16w500(),
                                      rounded: 15,
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                    ),
                                  ),

                                ],
                              ),
                            )
                          : Form(
                              key: formKey,
                              child: Column(
                                children: [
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
                                      Assets.iconsLocation,
                                      scale: 4,
                                    ),
                                    hint: AppTexts.address,
                                    controller: addressController,
                                  ),
                                  heightBox14(),
                                  commonTextField(
                                    prefixWidget: Image.asset(
                                      Assets.iconsEmail,
                                      scale: 30,
                                      color: AppColors.color7B6F72,
                                    ),
                                    readOnly: true,
                                    hint: AppTexts.emailUs,
                                    controller: email,
                                  ),
                                  heightBox14(),
                                  commonTextField(
                                    prefixWidget: Image.asset(
                                      Assets.imagesCall,
                                      scale: 4,
                                    ),
                                    hint: AppTexts.phoneNo,
                                    readOnly: true,
                                    controller: phoneNumber,
                                  ),
                                  heightBox(height: 25),
                                  InkWell(
                                    onTap: () {
                                      var formData = dio.FormData.fromMap({
                                        'userName': nameController.text,
                                        'address': addressController.text,
                                      });
                                      kAuthController.signUpApiCall(formData, callBack: () {}, isSignUp: true);
                                    },
                                    child: gradientRoundedContainer(
                                      title: "Save",
                                      width: double.infinity,
                                      style: white16w500(),
                                      rounded: 15,
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                );
              });
        });
  }
}
