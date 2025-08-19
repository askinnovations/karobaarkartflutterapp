import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import '../../main_screen/views/main_screen.dart';
import '../../new_used_module/view/used_vehicle_detail.dart';

class MyListingScreen extends StatefulWidget {
  const MyListingScreen({super.key});

  @override
  State<MyListingScreen> createState() => _MyListingScreenState();
}

class _MyListingScreenState extends State<MyListingScreen> {
  @override
  void initState() {
    kProfileController.getAllListedVehicalApiCall();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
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
                  AppTexts.myListing,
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
              body: StreamBuilder(
                  stream: kProfileController.allListedVehicleList.stream,
                  builder: (context, snapshot) {
                    return kProfileController.allListedVehicleList.isEmpty
                        ? SizedBox(
                            height: Get.height,
                            width: Get.width,
                            child: Center(
                              child: Text(
                                AppTexts.noDataFound,
                                style: black16w500(),
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: kProfileController.allListedVehicleList.length,
                            padding: const EdgeInsets.all(8.0).copyWith(bottom: 25, left: 20, right: 20, top: 15),
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              RxList<String> images = <String>[].obs;
                              //images.value = [kProfileController.allListedVehicleList[index].modelCoverImage ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png'];
                              print(kProfileController.allListedVehicleList[index].modelMultiImages?.length);
                              kProfileController.allListedVehicleList[index].modelMultiImages?.forEach((element) {
                                images.add(element?.img ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png');
                              });
                              print(images.length);
                              final element = kProfileController.allListedVehicleList[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: InkWell(
                                    onTap: () {
                                      Get.to(() => MyListUsedVehicleScreen(
                                            data: element,
                                          ));
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.colorF5F5F5,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(top: 12.0, left: 12, right: 12),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "${element.modelName?.modelName ?? ''}",
                                                      style: primary16w600(),
                                                    ),
                                                    Text(
                                                      element.brandId?.brandName ?? '',
                                                      style: black14w400().copyWith(color: AppColors.colorC4C4C4),
                                                    ),
                                                  ],
                                                ),
                                                Text(
                                                  "${convertIsoToCustomFormat(element.createdAt ?? '')}",
                                                  style: primary14w400(),
                                                ),
                                              ],
                                            ),
                                          ),
                                          heightBox(height: 10),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 12.0),
                                            child: Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  // mainAxisAlignment: MainAxisAlignment.,
                                                  children: [
                                                    infoRow(title: "${element.modelYear ?? ''}", imageName: Assets.iconsUpcoming, color: AppColors.color7B6F72, scale: 4),
                                                    heightBox(height: 8),
                                                    infoRow(title: "${element.loadingCapacity}", imageName: Assets.iconsLoadingCapacity, color: AppColors.color7B6F72, scale: 25),
                                                    heightBox(height: 8),
                                                    infoRow(title: "${element.kmsDriven} Kms", imageName: Assets.iconsTrucIcon, color: AppColors.color7B6F72, scale: 3),
                                                    heightBox(height: 8),
                                                    infoRow(title: "${element.fuelType}", imageName: Assets.iconsFuel, color: AppColors.color7B6F72, scale: 25),
                                                  ],
                                                ),
                                                widthBox(width: 10),
                                                Expanded(
                                                  child: SizedBox(
                                                    height: 120,
                                                    child: ListView.builder(
                                                      itemCount: images.length ?? 0,
                                                      shrinkWrap: true,
                                                      primary: false,
                                                      scrollDirection: Axis.horizontal,
                                                      itemBuilder: (context, index) {
                                                        return Container(
                                                          height: 120,
                                                          width: 160,
                                                          margin: const EdgeInsets.only(right: 15),
                                                          decoration: BoxDecoration(
                                                              color: AppColors.white,
                                                              borderRadius: BorderRadius.circular(15),
                                                              image: DecorationImage(image: NetworkImage(images[index] ?? ''))),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          heightBox(height: 12),
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: 12.0, left: 12, right: 12),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      AppTexts.price,
                                                      style: black12w400().copyWith(color: AppColors.color7B6F72),
                                                    ),
                                                    Row(
                                                      children: [
                                                        Image.asset(
                                                          Assets.iconsRupee,
                                                          scale: 4,
                                                        ),
                                                        Text(
                                                          " ${element.modelPrice ?? ''}",
                                                          style: black14w500().copyWith(color: AppColors.colorEC6F25),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    )),
                              );
                            },
                          );
                  }),
            ),
          );
        });
  }
}
