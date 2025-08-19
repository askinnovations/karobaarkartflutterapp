import 'package:get/get.dart';
import 'package:karobarkart/screens/auth_module/model/login_and_otp_model.dart';
import 'package:karobarkart/screens/auth_module/model/user_data_model.dart';
import 'package:karobarkart/services/api_service_call.dart';
import 'package:dio/dio.dart' as dio;
import '../../main.dart';
import '../../utils/utils.dart';

class AuthController extends GetxController {
  RxInt currentIndex = 0.obs;

  Rx<LoginModel> loginModel = LoginModel().obs;

  loginApiCall({
    required String phoneNumber,
    bool? showLoader,
    Function? callBack,
    required Function() errorCallBack,
  }) {
    Api().call(
      params: {"phoneNumber": phoneNumber},
      url: ApiConfig.login,
      success: (Map<String, dynamic> response) {
        loginModel.value = LoginModel.fromJson(response);
        print("sucess message is ${response}");
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        // if (response["message"] == "User Is Not Register Yet") {
          errorCallBack();
        // }
          print("objectobjectobjectobject ===> ${response["message"] ?? ""}");
        showLoader = false;
        // showSnackBar(title: ApiConfig.error, message: response["message"] ?? "");
      },
      isProgressShow: showLoader ?? true,
      methodType: MethodType.post,
    );
  }

  Rx<OTPModel> otpModel = OTPModel().obs;
  Rx<OTPModelData> userData = OTPModelData().obs;

  otpVerificationApiCall({
    required String phoneNumber,
    required int otp,
    bool? showLoader,
    Function? callBack,
  }) {
    Api().call(
      params: {"phoneNumber": phoneNumber, "otpCode": otp,"fcm_token": getPreference.read(PrefConstants.fcmTokenPref) ?? ""},
      url: ApiConfig.otpVerification,
      success: (Map<String, dynamic> response) {
        otpModel.value = OTPModel.fromJson(response);
        getPreference.write(PrefConstants.userDetails, kAuthController.otpModel.value.data?.toJson());
        getPreference.write(PrefConstants.loginToken, kAuthController.otpModel.value.data?.token ?? "");
        kAuthController.userData.value = kAuthController.otpModel.value.data ?? OTPModelData();

        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        showSnackBar(title: ApiConfig.error, message: response["message"] ?? "");
      },
      isProgressShow: showLoader ?? false,
      methodType: MethodType.post,
    );
  }

  Rx<UserDataModel> signUpModel = UserDataModel().obs;

  signUpApiCall(
    dio.FormData formData, {
    required bool isSignUp,
    Function()? callBack,
    bool? showLoader,
  }) {
    Api().call(
      url: isSignUp ? ApiConfig.register : ApiConfig.updateProfile,
      params: {},
      formValues: formData,
      success: (Map<String, dynamic> response) {
        signUpModel.value = UserDataModel.fromJson(response);
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.post,
      isProgressShow: showLoader ?? true,
    );
  }

  Rx<UserDataModel> getUserAllDataModel = UserDataModel().obs;
  RxBool isUserAllDataAPICall = false.obs;

  getUserAllDataApiCall({
    Function()? callBack,
    bool? showLoader,
  }) {
    Api().call(
      url: ApiConfig.getAllUserData + (kAuthController.userData.value.Id ?? ''),
      params: {},
      success: (Map<String, dynamic> response) {
        getUserAllDataModel.value = UserDataModel.fromJson(response);
        isUserAllDataAPICall.value = true;
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  // ba - ho(2), section 1(3), section 2(3),section 3(2), detail(16)
  // na - ho(1(bottom), 1(difficulty)), section 1(1), section 2(1), section 3(1), detaile(push button,) intro bottomsheet screen when game is start(16),back button of detaile(16)
  // in - dark light(1), sections back button, detaile back button, detaile enter, time out,

}
