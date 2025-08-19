import 'dart:convert';

import 'package:get/get.dart';
import 'package:karobarkart/screens/auction_module/model/auction_model.dart';
import 'package:karobarkart/screens/auction_module/model/one_auction_model.dart';
import 'package:karobarkart/utils/utils.dart';

import '../../services/api_service_call.dart';

class AuctionController extends GetxController {
  RxInt hour = 0.obs;
  RxInt sec = 0.obs;
  RxInt min = 0.obs;
  RxBool isLive = true.obs;
  RxBool showAnimation = false.obs;
  RxInt initialAmount = 0.obs;

  Rx<AuctionModel> allActionVehicleModel = AuctionModel().obs;
  RxList<AuctionModelData> allUpcomingActionVehicleList = <AuctionModelData>[].obs;
  RxList<AuctionModelData> allLiveActionVehicleList = <AuctionModelData>[].obs;

  getAllAuctionVehicalInquiryApiCall({Function()? callBack, bool? showLoader}) {
    Api().call(
      url: "${ApiConfig.allAuction}?page=3",
      params: {},
      success: (Map<String, dynamic> response) {
        allUpcomingActionVehicleList.clear();
        allLiveActionVehicleList.clear();
        allActionVehicleModel.value = AuctionModel.fromJson(response);
        allActionVehicleModel.value.data?.forEach((element) {
          if (element != null) {
           
            if (element.auctionStatus == "upcoming") {
              allUpcomingActionVehicleList.add(element);
            } else if (element.auctionStatus == "ongoing") {
              String year = element.endTime!.substring(0, 4);
              String month = element.endTime!.substring(5, 7);
              String date = element.endTime!.substring(8, 10);
              String hour = element.endTime!.substring(11, 13);
              String min = element.endTime!.substring(14, 16);
              String sec = element.endTime!.substring(17, 19);
              DateTime dateTime = DateTime.parse("$year-$month-$date $hour:$min:$sec");
              if (dateTime.isAfter(DateTime.now())) {
                allLiveActionVehicleList.add(element);
              }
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

  Rx<OneAuctionModel> oneActionVehicleModel = OneAuctionModel().obs;

  getOneAuctionVehicalInquiryApiCall({Function()? callBack, bool? showLoader, required String id}) {
    Api().call(
      url: ApiConfig.oneAuction + id,
      params: {},
      success: (Map<String, dynamic> response) {
        print("<==bid response==> $response");
        oneActionVehicleModel = OneAuctionModel().obs;
        hour.value = DateTime.parse(oneActionVehicleModel.value.data?.endTime ?? DateTime.now().toString()).hour;
        min.value = DateTime.parse(oneActionVehicleModel.value.data?.endTime ?? DateTime.now().toString()).minute;
        sec.value = DateTime.parse(oneActionVehicleModel.value.data?.endTime ?? DateTime.now().toString()).second;
        oneActionVehicleModel.value = OneAuctionModel.fromJson(response);
        initialAmount.value = oneActionVehicleModel.value.data?.currentBid ?? oneActionVehicleModel.value.data?.startingBid ?? 0;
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

  placeABidAuctionVehicalInquiryApiCall({Function()? callBack, bool? showLoader, required String id, required Map<String, dynamic> params}) {
    Api().call(
      url: ApiConfig.placeABid + id,
      params: params,
      success: (Map<String, dynamic> response) {
        // oneActionVehicleModel.value = OneAuctionModel.fromJson(response);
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
}
