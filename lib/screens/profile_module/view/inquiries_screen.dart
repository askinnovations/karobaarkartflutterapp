import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import '../../main_screen/views/main_screen.dart';

class InquiriesScreen extends StatefulWidget {
  final bool? isFromProfile;
  final bool? isFromUsedVehicle;
  const InquiriesScreen({super.key, this.isFromProfile, this.isFromUsedVehicle});

  @override
  State<InquiriesScreen> createState() => _InquiriesScreenState();
}

class _InquiriesScreenState extends State<InquiriesScreen> {
  RxBool isUsed = false.obs;

  @override
  void initState() {
    kProfileController.getAllVehicalInquiryApiCall(
      callBack: () {},
    );
    super.initState();
    isUsed.value = widget.isFromUsedVehicle!;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        bool isFromProfile = widget.isFromProfile ?? false;
        if (isFromProfile) {
          kAuthController.currentIndex.value = 4;
        } else {
          Get.back();
        }
        Get.offAll(() => const MainScreen());
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            AppTexts.yourInquiries,
            style: primary14w600(),
          ),
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                bool isFromProfile = widget.isFromProfile ?? false;
                if (isFromProfile) {
                  kAuthController.currentIndex.value = 4;
                } else {
                  Get.back();
                }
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
            stream: isUsed.stream,
            builder: (context, snapshot) {
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          isUsed.value = false;
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: isUsed.value == false
                              ? ShapeDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment(-0.99, 0.13),
                                    end: Alignment(0.99, -0.13),
                                    colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                )
                              : ShapeDecoration(
                                  color: AppColors.colorF5F5F5,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100),
                                  )),
                          child: Row(
                            children: [
                              Image.asset(
                                Assets.imagesNewTruck,
                                scale: 3.5,
                                color: isUsed.value == false ? Colors.white : AppColors.black,
                              ),
                              widthBox(width: 3.5),
                              Text(
                                '  ${AppTexts.newW}',
                                style: black14w500().copyWith(color: isUsed.value == false ? Colors.white : AppColors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                      widthBox(width: 20),
                      InkWell(
                        onTap: () {
                          isUsed.value = true;
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: isUsed.value == true
                              ? ShapeDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment(-0.99, 0.13),
                                    end: Alignment(0.99, -0.13),
                                    colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                )
                              : ShapeDecoration(
                                  color: AppColors.colorF5F5F5,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100),
                                  )),
                          child: Row(
                            children: [
                              Image.asset(
                                Assets.imagesUserTruck,
                                scale: 3.5,
                                color: isUsed.value == true ? Colors.white : AppColors.black,
                              ),
                              widthBox(width: 3.5),
                              Text(
                                ' ${AppTexts.used}',
                                style: black14w500().copyWith(color: isUsed.value == true ? Colors.white : AppColors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  isUsed.value
                      ? Expanded(
                          child: StreamBuilder(
                              stream: kProfileController.allUsedVehicleInquiryList.stream,
                              builder: (context, snapshot) {
                                return kProfileController.allUsedVehicleInquiryList.isEmpty
                                    ? SizedBox(
                                        height: Get.height * 0.8,
                                        width: Get.width * 0.8,
                                        child: Center(
                                          child: Text(
                                            AppTexts.noDataFound,
                                            style: black16w500(),
                                          ),
                                        ),
                                      )
                                    : ListView.builder(
                                        itemCount: kProfileController.allUsedVehicleInquiryList.length ?? 0,
                                        padding: const EdgeInsets.all(8.0).copyWith(bottom: 25, left: 20, right: 20, top: 15),
                                        shrinkWrap: true,
                                        physics: const BouncingScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          RxList<String> images = <String>[].obs;
                                          images.value = [
                                            kProfileController.allUsedVehicleInquiryList[index].vehicleId?.modelCoverImage ??
                                                'https://finance.wb.gov.in/writereaddata/no-image_mos.png'
                                          ];
                                          kProfileController.allUsedVehicleInquiryList[index].vehicleId?.modelMultiImages?.forEach((element) {
                                            images.add(element?.img ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png');
                                          });
                                          final element = kProfileController.allUsedVehicleInquiryList[index];
                                          return Padding(
                                            padding: const EdgeInsets.only(bottom: 10),
                                            child: InkWell(
                                                onTap: () {
                                                  /// todo vivek uncomment below line
                                                  // Get.to(() => const UsedVehicleScreen());
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: AppColors.colorF5F5F5,
                                                    borderRadius: BorderRadius.circular(15),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Padding(
                                                        padding: const EdgeInsets.only(top: 12.0, left: 12, right: 12),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            Text(
                                                              element.vehicleId?.modelName?.modelName ?? '',
                                                              style: primary16w600(),
                                                            ),
                                                            Text(
                                                              element.vehicleId?.brandId?.brandName ?? '',
                                                              style: black14w400().copyWith(color: AppColors.colorC4C4C4),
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
                                                                infoRow(
                                                                    title: "${element.vehicleId?.modelYear ?? ''}",
                                                                    imageName: Assets.iconsUpcoming,
                                                                    color: AppColors.color7B6F72,
                                                                    scale: 4),
                                                                heightBox(height: 8),
                                                                infoRow(
                                                                    title: "${element.vehicleId?.loadingCapacity}",
                                                                    imageName: Assets.iconsLoadingCapacity,
                                                                    color: AppColors.color7B6F72,
                                                                    scale: 25),
                                                                heightBox(height: 8),
                                                                infoRow(
                                                                    title: "${element.vehicleId?.kmsDriven} Kms",
                                                                    imageName: Assets.iconsTrucIcon,
                                                                    color: AppColors.color7B6F72,
                                                                    scale: 3),
                                                                heightBox(height: 8),
                                                                infoRow(
                                                                    title: "${element.vehicleId?.fuelType}", imageName: Assets.iconsFuel, color: AppColors.color7B6F72, scale: 25),
                                                              ],
                                                            ),
                                                            widthBox(width: 10),
                                                            Expanded(
                                                              child: SizedBox(
                                                                height: 120,
                                                                child: ListView.builder(
                                                                  itemCount: images.length,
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
                                                                          image: DecorationImage(image: NetworkImage(images[index]))),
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
                                                          children: [
                                                            Text(
                                                              "${AppTexts.price} :  ",
                                                              style: black12w400().copyWith(color: AppColors.color7B6F72),
                                                            ),
                                                            Image.asset(
                                                              Assets.iconsRupee,
                                                              scale: 4,
                                                            ),
                                                            Text(
                                                              " ${element.vehicleId?.modelPrice ?? 0}",
                                                              style: black14w500().copyWith(color: AppColors.colorEC6F25),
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
                        )
                      : Expanded(
                          child: StreamBuilder(
                              stream: kProfileController.allNewVehicleInquiryList.stream,
                              builder: (context, snapshot) {
                                return kProfileController.allNewVehicleInquiryList.isEmpty
                                    ? SizedBox(
                                        height: Get.height,
                                        width: Get.width,
                                        child: Center(
                                          child: Text(
                                            AppTexts.noDataFound,
                                            style: black14w400(),
                                          ),
                                        ),
                                      )
                                    : ListView.builder(
                                        itemCount: kProfileController.allNewVehicleInquiryList.length ?? 0,
                                        padding: const EdgeInsets.all(8.0).copyWith(bottom: 25, left: 20, right: 20, top: 15),
                                        shrinkWrap: true,
                                        physics: const BouncingScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          RxList<String> images = <String>[].obs;
                                          images.value = [
                                            kProfileController.allNewVehicleInquiryList[index].vehicleId?.modelCoverImage ??
                                                'https://finance.wb.gov.in/writereaddata/no-image_mos.png'
                                          ];
                                          kProfileController.allNewVehicleInquiryList[index].vehicleId?.modelMultiImages?.forEach((element) {
                                            images.add(element?.img ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png');
                                          });
                                          final element = kProfileController.allNewVehicleInquiryList[index];
                                          return Padding(
                                            padding: const EdgeInsets.only(bottom: 10),
                                            child: InkWell(
                                              onTap: () {
                                                /// todo vivek uncomment below line
                                                // Get.to(() => const NewVehicleDetaileScreen());
                                              },
                                              // child: vehicleCard(isFromAuction: false)),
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
                                                                element.vehicleId?.modelName?.modelName ?? '',
                                                                style: primary16w600(),
                                                              ),
                                                              Text(
                                                                element.vehicleId?.brandId?.brandName ?? '',
                                                                style: black14w400().copyWith(color: AppColors.colorC4C4C4),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    heightBox(height: 10),
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 12.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                            child: SizedBox(
                                                              height: 120,
                                                              child: ListView.builder(
                                                                itemCount: images.length,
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
                                                          Row(
                                                            children: [
                                                              Text(
                                                                "${AppTexts.price} :  ",
                                                                style: black12w400().copyWith(color: AppColors.color7B6F72),
                                                              ),
                                                              Image.asset(
                                                                Assets.iconsRupee,
                                                                scale: 4,
                                                              ),
                                                              Text(
                                                                " ${element.vehicleId?.modelPrice ?? ''}",
                                                                style: black14w500().copyWith(color: AppColors.colorEC6F25),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisAlignment: MainAxisAlignment.end,
                                                            children: [
                                                              Text(
                                                                "${AppTexts.mileage} : ",
                                                                style: black12w400().copyWith(color: AppColors.color7B6F72),
                                                              ),
                                                              Text(
                                                                "${element.vehicleId?.mileage ?? ''} kmpl",
                                                                style: black14w500().copyWith(color: AppColors.colorEC6F25),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                              }),
                        ),
                ],
              );
            }),
      ),
    );
  }
}
