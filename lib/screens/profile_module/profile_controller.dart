import 'package:get/get.dart';
import 'package:karobarkart/screens/profile_module/model/bidding_history_model.dart';
import 'package:karobarkart/screens/profile_module/model/bidding_history_model.dart';
import 'package:karobarkart/screens/profile_module/model/bidding_history_model.dart';
import 'package:karobarkart/screens/profile_module/model/listing_model.dart';

import '../../services/api_service_call.dart';
import '../../utils/utils.dart';
import '../home_module/model/all_vehical_data_model.dart';
import '../sell_module/models/all_wishlist_data_model.dart';

class ProfileController extends GetxController {
  Rx<AllVehicalDataModel> allListedVehicleModel = AllVehicalDataModel().obs;
  RxList<AllVehicalDataModelData> allListedVehicleList = <AllVehicalDataModelData>[].obs;
  RxBool getAllListedVehicalLoading = false.obs;
  RxBool getAllListedVehicalCallNextPageApi = true.obs;
  RxInt getAllListedVehicalCurrentPage = 1.obs;

  getAllListedVehicalApiCall({Function()? callBack, bool? showLoader}) {
    getAllListedVehicalLoading.value = true;
    Api().call(
      url: "${ApiConfig.allListedVehicles}",
      // "?page=$getAllListedVehicalCurrentPage&limit=10",
      params: {},
      success: (Map<String, dynamic> response) {
        getAllListedVehicalLoading.value = false;
        if (getAllListedVehicalCurrentPage.value == 1) {
          allListedVehicleList.clear();
        }

        allListedVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allListedVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            allListedVehicleList.add(element);
          }
        });

        // if (getAllListedVehicalCurrentPage.value == allListedVehicleModel.value.totalPage) {
        //   getAllListedVehicalCallNextPageApi.value = false;
        // }

        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllListedVehicalLoading.value = false;
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  Rx<AllWishlistDataModel> allVehicleInquiryModel = AllWishlistDataModel().obs;
  RxList<AllWishlistDataModelData> allNewVehicleInquiryList = <AllWishlistDataModelData>[].obs;
  RxList<AllWishlistDataModelData> allUsedVehicleInquiryList = <AllWishlistDataModelData>[].obs;

  getAllVehicalInquiryApiCall({Function()? callBack, bool? showLoader}) {
    Api().call(
      url: ApiConfig.allVehicleInquiry,
      params: {},
      success: (Map<String, dynamic> response) {
        allUsedVehicleInquiryList.clear();
        allNewVehicleInquiryList.clear();
        allVehicleInquiryModel.value = AllWishlistDataModel.fromJson(response);
        allVehicleInquiryModel.value.data?.forEach((element) {
          if (element != null) {
            if (element.vehicleId?.category == "new") {
              allNewVehicleInquiryList.add(element);
            } else {
              allUsedVehicleInquiryList.add(element);
            }
          }
        });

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

  Rx<BiddingHistoryModel> bidHistoryModel = BiddingHistoryModel().obs;
  RxList<BiddingHistoryModelData> bidHistoryList = <BiddingHistoryModelData>[].obs;

  bidHistoryApiCall({Function()? callBack, bool? showLoader}) {
    Api().call(
      url: ApiConfig.bidHistory,
      params: {},
      success: (Map<String, dynamic> response) {
        bidHistoryList.clear();
        bidHistoryModel.value = BiddingHistoryModel.fromJson(response);
        bidHistoryModel.value.data?.forEach((element) {
          if (element != null) {
            bidHistoryList.add(element);
          }
        });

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
}
