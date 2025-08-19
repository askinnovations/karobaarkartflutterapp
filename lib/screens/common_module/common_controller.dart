import 'package:get/get.dart';
import 'package:karobarkart/screens/home_module/model/all_vehical_data_model.dart';
import 'package:karobarkart/screens/home_module/model/all_vehical_data_model.dart';
import 'package:karobarkart/screens/home_module/model/all_vehical_data_model.dart';
import 'package:karobarkart/screens/home_module/model/all_vehical_data_model.dart';
import 'package:karobarkart/screens/home_module/model/all_vehical_data_model.dart';
import 'package:karobarkart/screens/home_module/model/all_vehical_data_model.dart';

import '../../services/api_service_call.dart';
import '../../utils/utils.dart';
import '../sell_module/models/all_wishlist_data_model.dart';

class CommonController extends GetxController {
  Rx<AllWishlistDataModel> allWishlistVehicleModel = AllWishlistDataModel().obs;
  RxList<AllWishlistDataModelData> allWishlistVehicleList = <AllWishlistDataModelData>[].obs;
  RxList<AllWishlistDataModelData> allNewWishlistVehicleList = <AllWishlistDataModelData>[].obs;
  RxList<AllWishlistDataModelData> allUsedWishlistVehicleList = <AllWishlistDataModelData>[].obs;

  getAllWishlistVehicalApiCall({Function()? callBack, bool? showLoader}) {
    Api().call(
      url: ApiConfig.getAllWishListVehicle,
      params: {},
      success: (Map<String, dynamic> response) {
        allWishlistVehicleList.clear();
        allNewWishlistVehicleList.clear();
        allUsedWishlistVehicleList.clear();
        showLog("of allUsedWishlistVehicleList ====> ${allUsedWishlistVehicleList.length}");
        showLog("of allUsedWishlistVehicleList ====> ${allNewWishlistVehicleList.length}");
        showLog("of allUsedWishlistVehicleList ====> ${allWishlistVehicleList.length}");
        allWishlistVehicleModel.value = AllWishlistDataModel.fromJson(response);
        allWishlistVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            allWishlistVehicleList.add(element);
            if (element.vehicleId?.category == "used") {
              allUsedWishlistVehicleList.add(element);
            } else {
              allNewWishlistVehicleList.add(element);
            }
          }
        });
        showLog("leanth of allUsedWishlistVehicleList ====> ${allUsedWishlistVehicleList.length}");
        showLog("leanth of allUsedWishlistVehicleList ====> ${allNewWishlistVehicleList.length}");
        showLog("leanth of allUsedWishlistVehicleList ====> ${allWishlistVehicleList.length}");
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

  removeWishlistVehicalApiCall({Function()? callBack, bool? showLoader, required String id}) {
    Api().call(
      url: ApiConfig.removeWishListVehicle,
      params: {"vehicleId": id},
      success: (Map<String, dynamic> response) {
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.put,
      isProgressShow: showLoader ?? true,
    );
  }

  addWishlistVehicalApiCall({Function()? callBack, bool? showLoader, required String id}) {
    Api().call(
      url: ApiConfig.addWishlistWishListVehicle,
      params: {"vehicleId": id},
      success: (Map<String, dynamic> response) {
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.put,
      isProgressShow: showLoader ?? true,
    );
  }

  addVehicalInquiryApiCall({Function()? callBack, bool? showLoader, required String id}) {
    Api().call(
      url: ApiConfig.addVehicleInquiry,
      params: {"vehicleId": id},
      success: (Map<String, dynamic> response) {
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.put,
      isProgressShow: showLoader ?? true,
    );
  }
}
