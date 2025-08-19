import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:karobarkart/app_binding/app_binding.dart';
import 'package:karobarkart/screens/new_used_module/view/used_screen.dart';

import '../../../utils/utils.dart';
import '../../new_used_module/view/used_vehicle_detail.dart';

class ViewAllScreen extends StatefulWidget {
  const ViewAllScreen({super.key});

  @override
  State<ViewAllScreen> createState() => _ViewAllScreenState();
}

class _ViewAllScreenState extends State<ViewAllScreen> {
  RxBool vehicalFilterApply = false.obs;
  RxInt selectedIndex3 = 0.obs;

  ScrollController scrollController = ScrollController();

  pagination() {
    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 1000) {
      if (isUsed.value) {
        showLog("isUsed");
        if (kHomeController.getAllUsedVehicalCallNextPageApi.value && (kHomeController.getAllUsedVehicalLoading.value == false)) {
          showLog("isUsed if");

          kHomeController.getAllUsedVehicalCurrentPage.value++;
          kHomeController.getAllUsedVehicalApiCall();
        }
      } else {
        showLog("isUsed ===> false");
        if (kHomeController.getAllNewVehicalCallNextPageApi.value && (kHomeController.getAllNewVehicalLoading.value == false)) {
          kHomeController.getAllNewVehicalCurrentPage.value++;
          kHomeController.getAllNewVehicalApiCall();
        }
      }
    }
  }

  @override
  void initState() {
    scrollController.addListener(pagination);
    super.initState();
  }

  RxBool isUsed = false.obs;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: isUsed.stream,
              builder: (context, snapshot) {
                return StreamBuilder(
                    stream: vehicalFilterApply.stream,
                    builder: (context, snapshot) {
                      return StreamBuilder(
                          stream: selectedIndex3.stream,
                          builder: (context, snapshot) {
                            return Scaffold(
                              appBar: actionAppBar(title: AppTexts.allVehicle, showBackButton: false, leadingWidth: 20),
                              body: Column(
                                // controller: scrollController,
                                children: [
                                  SizedBox(
                                    height: 30,
                                    child: StreamBuilder(
                                        stream: kSellController.allVehicleBrandNameList.stream,
                                        builder: (context, snapshot) {
                                          return ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: kSellController.allVehicleBrandNameList.length ?? 0,
                                              padding: const EdgeInsets.only(left: 10),
                                              itemBuilder: (BuildContext context, int index) {
                                                return GestureDetector(
                                                  onTap: () {
                                                    selectedIndex3.value = index;
                                                    selectedIndex3.value == 0 ? vehicalFilterApply.value = false : vehicalFilterApply.value = true;
                                                    if (vehicalFilterApply.value) {
                                                      kHomeController.allSelectedUsedVehicleList.clear();
                                                      kHomeController.allSelectedNewVehicleList.clear();
                                                      isUsed.value
                                                          ? kHomeController.allUsedVehicleList.forEach((element) {
                                                              if (element.brandId?.brandName == kSellController.allVehicleBrandNameList[index]) {
                                                                kHomeController.allSelectedUsedVehicleList.add(element);
                                                              }
                                                            })
                                                          : kHomeController.allNewVehicleList.forEach((element) {
                                                              if (element.brandId?.brandName == kSellController.allVehicleBrandNameList[index]) {
                                                                kHomeController.allSelectedNewVehicleList.add(element);
                                                              }
                                                            });
                                                    }
                                                  },
                                                  child: gradientContainer(
                                                    condition: selectedIndex3.value == index,
                                                    child: Center(
                                                      child: Text(
                                                        kSellController.allVehicleBrandNameList[index],
                                                        style: black12w500().copyWith(color: selectedIndex3.value == index ? Colors.white : AppColors.black),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              });
                                        }),
                                  ),
                                  heightBox(height: 20),
                                  newUsedSelectionSection(bool: isUsed, secondCondition: selectedIndex3, secondValue: 0, thirdCondition: vehicalFilterApply),
                                  heightBox(height: 15),
                                  StreamBuilder(
                                      stream: isUsed.value ? kHomeController.allUsedVehicleList.stream : kHomeController.allNewVehicleList.stream,
                                      builder: (context, snapshot) {
                                        return StreamBuilder(
                                            stream: vehicalFilterApply.value ? kHomeController.allSelectedUsedVehicleList.stream : kHomeController.allSelectedNewVehicleList.stream,
                                            builder: (context, snapshot) {
                                              return Expanded(
                                                child: GridView.builder(
                                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount: 2,
                                                    mainAxisSpacing: 8.0,
                                                    childAspectRatio: 1 / 1.6,
                                                    crossAxisSpacing: 8.0,
                                                  ),
                                                  primary: false,
                                                  shrinkWrap: true,
                                                  padding: const EdgeInsets.all(8.0).copyWith(left: 25, right: 25),
                                                  itemCount: vehicalFilterApply.value
                                                      ? isUsed.value
                                                          ? kHomeController.allSelectedUsedVehicleList.length ?? 0
                                                          : kHomeController.allSelectedNewVehicleList.length ?? 0
                                                      : isUsed.value
                                                          ? kHomeController.allUsedVehicleList.length ?? 0
                                                          : kHomeController.allNewVehicleList.length ?? 0,
                                                  itemBuilder: (context, index) {
                                                    final element = isUsed.value
                                                        ? vehicalFilterApply.value
                                                            ? kHomeController.allSelectedUsedVehicleList[index]
                                                            : kHomeController.allUsedVehicleList[index]
                                                        : vehicalFilterApply.value
                                                            ? kHomeController.allSelectedNewVehicleList[index]
                                                            : kHomeController.allNewVehicleList[index];
                                                    return InkWell(
                                                      onTap: () {
                                                        Get.to(() => UsedVehicleScreen(isFromWishlist: false, viewAllData: element));
                                                      },
                                                      child: gridViewContainer(
                                                        brand: element.brandId?.brandName ?? '',
                                                        onTap: () {
                                                          kCommonController.addWishlistVehicalApiCall(id: element.Id ?? '');
                                                        },
                                                        context,
                                                        vehicalImage: element.modelCoverImage,
                                                        price: element.modelPrice ?? 0,
                                                        vehicalName: element.modelName?.modelName ?? '',
                                                        showFillHeart: false,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              );
                                            });
                                      }),
                                  if (vehicalFilterApply.value)
                                    if (isUsed.value && kHomeController.allSelectedUsedVehicleList.isEmpty)
                                      SizedBox(
                                        height: 100,
                                        width: double.infinity,
                                        child: Center(
                                          child: Text(
                                            AppTexts.noDataFound,
                                            style: black14w400(),
                                          ),
                                        ),
                                      )
                                    else if (isUsed.value == false && kHomeController.allSelectedNewVehicleList.isEmpty)
                                      SizedBox(
                                        height: 100,
                                        width: double.infinity,
                                        child: Center(
                                          child: Text(
                                            AppTexts.noDataFound,
                                            style: black14w400(),
                                          ),
                                        ),
                                      ),
                                  if (vehicalFilterApply.value == false)
                                    if (isUsed.value && kHomeController.allUsedVehicleList.isEmpty)
                                      SizedBox(
                                        height: 100,
                                        width: double.infinity,
                                        child: Center(
                                          child: Text(
                                            AppTexts.noDataFound,
                                            style: black14w400(),
                                          ),
                                        ),
                                      )
                                    else if (isUsed.value == false && kHomeController.allNewVehicleList.isEmpty)
                                      SizedBox(
                                        height: 100,
                                        width: double.infinity,
                                        child: Center(
                                          child: Text(
                                            AppTexts.noDataFound,
                                            style: black14w400(),
                                          ),
                                        ),
                                      ),
                                ],
                              ),
                            );
                          });
                    });
              });
        });
  }
}
