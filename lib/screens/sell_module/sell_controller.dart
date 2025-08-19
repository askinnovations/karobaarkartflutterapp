import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:karobarkart/screens/sell_module/models/all_vehicle_brand_model.dart';

import '../../services/api_service_call.dart';
import '../../utils/utils.dart';
import 'models/add_and_sell_vehicle.dart';

class SellController extends GetxController {
  RxString selectedBrandId = "".obs;
  RxString manufacturingYear = "".obs;
  RxString modelName = "".obs;
  RxString modelId = "".obs;
  // RxString kmsDriven = "".obs;
  RxString insurance = "".obs;
  RxString fuelType = "".obs;
  RxString tyreHealth = "".obs;
  RxString bodyType = "".obs;
  RxString fitness = "".obs;

  TextEditingController vehicalLocation = TextEditingController();
  TextEditingController kmsDriven = TextEditingController();
  TextEditingController loadingCapacity = TextEditingController();
  TextEditingController seatingCapacity  = TextEditingController();
  TextEditingController contactNumber = TextEditingController();
  TextEditingController priceNumber = TextEditingController();
  TextEditingController mileage = TextEditingController();
  TextEditingController description = TextEditingController();

  clearSellVehicalData() {
    selectedBrandId.value = "";
    kHomeController.imageList.clear();
    manufacturingYear.value = "";
    modelId.value = "";
    modelName.value = "";
    kmsDriven.text = "";
    insurance.value = "";
    fuelType.value = "";
    tyreHealth.value = "";
    bodyType.value = "";
    fitness.value = "";
    vehicalLocation.text = "";
    loadingCapacity.text = "";
    contactNumber.text = "";
    priceNumber.text = "";
    seatingCapacity.text = "";
    mileage.text = "";
    description.text = "";
  }


  Rx<AllVehicleBrandModel> allVehicleBrandModel = AllVehicleBrandModel().obs;
  RxList<AllVehicleBrandModelData> allVehicleBrandList = <AllVehicleBrandModelData>[].obs;
  RxList<String> allVehicleBrandNameList = <String>["All"].obs;
  RxList<String> allVehicleBrandNameForFilterList = <String>["All"].obs;

  getAllVehicalBrandApiCall({Function()? callBack, bool? showLoader}) {
    Api().call(
      url: ApiConfig.allVehicleBrand,
      params: {},
      success: (Map<String, dynamic> response) {
        allVehicleBrandList.clear();
        allVehicleBrandNameList.clear();
        allVehicleBrandNameForFilterList.clear();
        allVehicleBrandNameList.value = ["All"];
        allVehicleBrandModel.value = AllVehicleBrandModel.fromJson(response);
        allVehicleBrandModel.value.data?.forEach((element) {
          if (element != null) {
            allVehicleBrandList.add(element);
            allVehicleBrandNameForFilterList.add(element.brandName ?? '');
            allVehicleBrandNameList.add(element.brandName ?? '');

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

  Rx<AllVehicalNameByBrandModel> allVehicalNameByBrandModel = AllVehicalNameByBrandModel().obs;
  List<AllVehicalNameByBrandModelData> allVehicleByBrandList = <AllVehicalNameByBrandModelData>[];
  List<String> allVehicleNameByBrandList = <String>[];

  getAllVehicalNameByBrandApiCall({Function()? callBack, bool? showLoader,required String id}) {
    Api().call(
      url: ApiConfig.allVehicleNameByBrand+id,
      params: {},
      success: (Map<String, dynamic> response) {
        allVehicleNameByBrandList.clear();
        allVehicalNameByBrandModel.value = AllVehicalNameByBrandModel.fromJson(response);
        allVehicalNameByBrandModel.value.data?.forEach((element) {
          if (element != null) {
            allVehicleByBrandList.add(element);
            allVehicleNameByBrandList.add(element.modelName ?? '');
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

  Rx<AddAndSellVehicle> addAndSellVehicle = AddAndSellVehicle().obs;

  addAndSellVehicleApiCall(
    dio.FormData formData, {
    bool? showLoader,
    Function? callBack,
  }) {
    Api().call(
      params: {},
      formValues: formData,
      url: ApiConfig.addAndSellVehicles,
      success: (Map<String, dynamic> response) {
        addAndSellVehicle.value = AddAndSellVehicle.fromJson(response);
        if (callBack != null) {
          callBack();
        }
      },
      error: (Map<String, dynamic> response) {
        showSnackBar(title: ApiConfig.error, message: response["message"] ?? "");
      },
      isProgressShow: showLoader ?? true,
      methodType: MethodType.post,
    );
  }
}
