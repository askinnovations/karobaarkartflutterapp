import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:karobarkart/services/api_service_call.dart';
import '../../utils/utils.dart';
import '../sell_module/models/all_wishlist_data_model.dart';
import 'model/all_vehical_data_model.dart';

class HomeController extends GetxController {
  RxBool isInternetAvailable = false.obs;
  RxBool isEnglish = true.obs;
  RxBool isSocketConnected = false.obs;
  RxList<String> listOfImages = <String>[].obs;
  RxList<XFile> imageList = <XFile>[].obs;

  Rx<AllVehicalDataModel> allUsedVehicleModel = AllVehicalDataModel().obs;
  RxList<AllVehicalDataModelData> allUsedVehicleList =
      <AllVehicalDataModelData>[].obs;
  RxList<AllVehicalDataModelData> allSelectedUsedVehicleList =
      <AllVehicalDataModelData>[].obs;
  RxBool getAllUsedVehicalLoading = false.obs;
  RxBool getAllUsedVehicalCallNextPageApi = true.obs;
  RxInt getAllUsedVehicalCurrentPage = 1.obs;
  getScrappingCall({Function()? callBack, bool? showLoader}) {
    getAllNewVehicalLoading.value = true; // Use new vehicle loading
    Api().call(
      url: "${ApiConfig.scrapingAPi}?category=new",
      params: {},
      success: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;
        if (getAllNewVehicalCurrentPage.value == 1) {
          allNewVehicleList.clear();
        }

        allNewVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allNewVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            allNewVehicleList.add(element);
          }
        });

        if (getAllNewVehicalCurrentPage.value ==
            allNewVehicleModel.value.totalPages) {
          getAllNewVehicalCallNextPageApi.value = false;
          showLog(
              "getAllNewVehicalCallNextPageApi ====> ${getAllNewVehicalCallNextPageApi.value}");
        }

        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  getAllUsedVehicalApiCall({Function()? callBack, bool? showLoader}) {
    getAllUsedVehicalLoading.value = true;
    Api().call(
      url:
          // "${ApiConfig.retrieveVehicles}?page=$getAllUsedVehicalCurrentPage&limit=10&category=used",
          ApiConfig.retrieveVehicles,
      params: {},
      success: (Map<String, dynamic> response) {
        getAllUsedVehicalLoading.value = false;
        if (getAllUsedVehicalCurrentPage.value == 1) {
          allUsedVehicleList.clear();
        }

        allUsedVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allUsedVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            allUsedVehicleList.add(element);
          }
        });

        if (getAllUsedVehicalCurrentPage.value ==
            allUsedVehicleModel.value.totalPages) {
          getAllUsedVehicalCallNextPageApi.value = false;
          showLog(
              "getAllUsedVehicalCallNextPageApi ====> ${getAllUsedVehicalCallNextPageApi.value}");
        }

        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllUsedVehicalLoading.value = false;

        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  Rx<AllVehicalDataModel> allNewVehicleModel = AllVehicalDataModel().obs;
  RxList<AllVehicalDataModelData> allNewVehicleList =
      <AllVehicalDataModelData>[].obs;
  RxList<AllVehicalDataModelData> allSelectedNewVehicleList =
      <AllVehicalDataModelData>[].obs;
  RxBool getAllNewVehicalLoading = false.obs;
  RxBool getAllNewVehicalCallNextPageApi = true.obs;
  RxInt getAllNewVehicalCurrentPage = 1.obs;

  getAllNewVehicalApiCall({Function()? callBack, bool? showLoader}) {
    getAllNewVehicalLoading.value = true;
    Api().call(
      url: "${ApiConfig.retrieveVehicles}",
      params: {},
      success: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;
        if (getAllNewVehicalCurrentPage.value == 1) {
          allNewVehicleList.clear();
        }

        allNewVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allNewVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            allNewVehicleList.add(element);
          }
        });

        if (getAllNewVehicalCurrentPage.value ==
            allNewVehicleModel.value.totalPages) {
          getAllNewVehicalCallNextPageApi.value = false;
        }

        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;

        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  RxList<AllVehicalDataModelData> allPriceRangeNewVehicleList =
      <AllVehicalDataModelData>[].obs;
  RxList<AllVehicalDataModelData> allPriceRangeUsedVehicleList =
      <AllVehicalDataModelData>[].obs;
  getAllPriceRangeVehicalApiCall({
    Function()? callBack,
    bool? showLoader,
    required String minPrice,
    required String maxPrice,
  }) {
    int? min = int.tryParse(minPrice);
    int? max = int.tryParse(maxPrice);
    if (min == null || max == null) {
      showSnackBar(title: "Error", message: "Invalid price range");
      return;
    }
    Api().call(
      url:
          "${ApiConfig.searchBudgetVehicle}?minPrice=$minPrice&maxPrice=$maxPrice",
      params: {},
      success: (Map<String, dynamic> response) {
        allPriceRangeNewVehicleList.clear();
        allNewVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allNewVehicleModel.value.data?.forEach((element) {
          if (element != null && element.sellingPrice != null) {
            if (element.sellingPrice! >= min && element.sellingPrice! <= max) {
              allPriceRangeNewVehicleList.add(element);
            }
          }
        });
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  getAllFilterBrandVehicalApiCall(
      {Function()? callBack, bool? showLoader, required String brandName}) {
    getAllNewVehicalLoading.value = true;
    Api().call(
      url: "${ApiConfig.searchBrandVehicle}?brandId=$brandName",
      params: {},
      success: (Map<String, dynamic> response) {
        allPriceRangeNewVehicleList.clear();
        allNewVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allNewVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            allPriceRangeNewVehicleList.add(element);
          }
        });
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;

        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  getPriceRangeVehicalApiCall({
    Function()? callBack,
    bool? showLoader,
    required String sort,
    required String category,
  }) {
    Api().call(
      url: "${ApiConfig.priceLowAndHigh}?category=$category&sort=$sort",
      params: {},
      success: (Map<String, dynamic> response) {
        allPriceRangeNewVehicleList.clear();
        allPriceRangeUsedVehicleList.clear();
        allNewVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allNewVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            if (category == "used") {
              allPriceRangeUsedVehicleList.add(element);
            } else {
              allPriceRangeNewVehicleList.add(element);
            }
          }
        });
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;
        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }

  dependentFilterApiCall({
    Function()? callBack,
    bool? showLoader,
    required String fuelType,
    required String category,
    required String loadingCapacity,
    required String seatingCapacity,
  }) {
    getAllNewVehicalLoading.value = true;
    Api().call(
      url:
          "${ApiConfig.dependentFilter}?category=$category&fuelType=$fuelType&loadingCapacity=$loadingCapacity&seatingCapacity=$seatingCapacity",
      params: {},
      success: (Map<String, dynamic> response) {
        allPriceRangeNewVehicleList.clear();
        allNewVehicleModel.value = AllVehicalDataModel.fromJson(response);
        allNewVehicleModel.value.data?.forEach((element) {
          if (element != null) {
            if (category == "used") {
              allPriceRangeUsedVehicleList.add(element);
            } else {
              allPriceRangeNewVehicleList.add(element);
            }
          }
        });
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        getAllNewVehicalLoading.value = false;

        showSnackBar(title: ApiConfig.error, message: response["message"]);
      },
      methodType: MethodType.get,
      isProgressShow: showLoader ?? true,
    );
  }
}
