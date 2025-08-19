import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/main_screen/views/main_screen.dart';
import '../../../utils/utils.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppTexts.confirmVehicleDetail,
          style: primary14w600(),
        ),
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back_ios,
            size: 18,
            color: Colors.black,
          ),
        ),
        titleSpacing: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Cover Image",
              style: black16w400(),
            ),
            heightBox(height: 5),
            Container(
              height: 198,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(
                  File(kHomeController.imageList[0].path),
                  height: 198,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            heightBox(),
            Container(
              height: 110, // Adjusted height to fit both fields
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColors.colorF5F5F5,
              ),
              padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 35),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly, // Space fields evenly
                crossAxisAlignment:
                    CrossAxisAlignment.stretch, // Align both fields
                children: [
                  // Minimum Price Field
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${AppTexts.minPrice}  ",
                            style: black14w500(),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                Assets.iconsRupee,
                                scale: 3,
                              ),
                              Flexible(
                                child: Text(
                                  " ${kSellController.addAndSellVehicle.value.data?.modelPricemin ?? ''}",
                                  style: black16w700()
                                      .copyWith(color: AppColors.colorEC6F25),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Maximum Price Field
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${AppTexts.maxPrice}  ",
                            style: black14w500(),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                Assets.iconsRupee,
                                scale: 3,
                              ),
                              Flexible(
                                child: Text(
                                  " ${kSellController.addAndSellVehicle.value.data?.modelPricemex ?? ''}",
                                  style: black16w700()
                                      .copyWith(color: AppColors.colorEC6F25),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            heightBox(),
            kHomeController.imageList.length < 2
                ? const SizedBox()
                : Container(
                    padding: const EdgeInsets.only(
                        top: 11, left: 12, right: 12, bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.colorF5F5F5,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Other Images",
                          style: black14w400(),
                        ),
                        heightBox(height: 5),
                        SizedBox(
                          height: 80,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            primary: false,
                            itemCount:
                                kHomeController.imageList.length - 1 ?? 0,
                            itemBuilder: (context, index) {
                              return Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 2),
                                height: 80,
                                width: 120,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: AppColors.white,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.file(
                                    File(kHomeController
                                        .imageList[index + 1].path),
                                    height: 198,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
            heightBox(height: 12),
            Scrollbar(
              thickness: 5,
              scrollbarOrientation: ScrollbarOrientation.bottom,
              trackVisibility: true,
              thumbVisibility: true,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 10),
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 10),
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      generalDetaileContainer(),
                      widthBox(),
                      otherDetaileContainer(),
                    ],
                  ),
                ),
              ),
            ),
            heightBox(),
            Text(
              AppTexts.description,
              style: black14w400(),
            ),
            heightBox(height: 5),
            Text(
              kSellController.description.text,
              style: black12w400(),
            ),
            heightBox(),
          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          kSellController.clearSellVehicalData();

          // List<dio.MultipartFile> data = [];
          // kHomeController.imageList.forEach((element) async {
          //   data.add(await dio.MultipartFile.fromFile(element.path, filename: 'vehical cover image ${element.path}'));
          // });
          // // final data = List.generate(kHomeController.imageList.length, (index) async => await dio.MultipartFile.fromFile(kHomeController.imageList[index].path, filename: 'vehical cover image ${kHomeController.imageList[index].path}'));
          // // final data = kHomeController.imageList.map((p0) async => await dio.MultipartFile.fromFile(p0.path, filename: 'vehical cover image ${p0.path}')).toList();
          // var formData = dio.FormData.fromMap({
          //   'modelCoverImage': [await dio.MultipartFile.fromFile(kHomeController.imageList[0].path, filename: 'vehical cover image ${kHomeController.imageList[0].path}')],
          //   "modelMultiImages": data,
          //   // "modelMultiImages": kHomeController.imageList.map((p0) => p0.path).toList(),
          //   'modelName': kSellController.modelName.value,
          //   'brandId': kSellController.selectedBrandId.value,
          //   'modelYear': kSellController.manufacturingYear.value,
          //   'seatingCapacity': int.parse(kSellController.seatingCapacity.text ?? '0'),
          //   // 'modelPrice': kSellController.priceNumber.text,
          //   'fuelType': kSellController.fuelType.value,
          //   'loadingCapacity': kSellController.loadingCapacity.text,
          //   'insurance': kSellController.insurance.value ? 'valid' : 'notvalid',
          //   'kmsDriven': kSellController.kmsDriven.text,
          //   'category': 'used',
          //   'body type': kSellController.bodyType.value,
          //   'fitness': kSellController.fitness.value ? 'valid' : 'notvalid',
          //   'tyre health': kSellController.tyreHealth.value,
          //   'description': kSellController.description.text,
          //   'mileage': kSellController.mileage.text,
          //   'contact number': kAuthController.userData.value.phoneNumber ?? '',
          //   // 'contact number': kSellController.contactNumber.text,
          //   "location": kSellController.vehicalLocation.text,
          // });
          // showLog("prams ====> ${formData.fields}");
          // kSellController.addAndSellVehicleApiCall(formData, callBack: () {
          //   kSellController.clearSellVehicalData();
          kAuthController.currentIndex.value = 0;
          Get.offAll(() => const MainScreen());
          // });
        },
        child: Container(
          height: 60,
          width: double.infinity,
          margin: const EdgeInsets.only(
            bottom: 10,
            left: 30,
            right: 30,
          ),
          decoration: ShapeDecoration(
            gradient: const LinearGradient(
              begin: Alignment(-0.99, 0.13),
              end: Alignment(0.99, -0.13),
              colors: [Color(0xFFFFC09B), Color(0xFFEC6F25)],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                CupertinoIcons.checkmark_alt_circle_fill,
                color: Colors.white,
              ),
              Text(
                "  ${AppTexts.confirm}",
                style: white16w700(),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget otherDetaileContainer() {
    return Container(
      padding: const EdgeInsets.only(top: 11, left: 7, right: 14, bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.colorF5F5F5,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${AppTexts.otherDetaile}:",
            style: black12w500().copyWith(color: AppColors.color7B6F72),
          ),
          heightBox(height: 15),
          specificationRow(
            title: AppTexts.location,
            subTitle: kSellController.vehicalLocation.text,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.seatingCapacity,
            subTitle: kSellController.seatingCapacity.text,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.mileage,
            subTitle: kSellController.mileage.text,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.bodyType,
            subTitle: kSellController.bodyType.value,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.fitness,
            subTitle:
                kSellController.fitness.value == true ? "Valid" : "Not Valid",
          ),
        ],
      ),
    );
  }

  Widget generalDetaileContainer() {
    return Container(
      padding: const EdgeInsets.only(top: 11, left: 7, right: 14, bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.colorF5F5F5,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${AppTexts.generalDetaile}:",
            style: black12w500().copyWith(color: AppColors.color7B6F72),
          ),
          heightBox(height: 15),
          specificationRow(
            title: AppTexts.yearOfManufacturing,
            subTitle: kSellController.manufacturingYear.value,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.modelName,
            subTitle: kSellController.modelId.value ?? '',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.kmsDriven,
            subTitle: kSellController.kmsDriven.text,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.insurance,
            subTitle:
                kSellController.insurance.value == true ? "Valid" : "Not Valid",
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.fuelType,
            subTitle: kSellController.fuelType.value,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.tyreHealth,
            subTitle: kSellController.tyreHealth.value,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.loadingCapacity,
            subTitle: kSellController.tyreHealth.value,
          ),
        ],
      ),
    );
  }

  specificationRow({String? title, String? subTitle}) {
    return Row(
      children: [
        Text(
          "$title: ",
          style: black12w400().copyWith(fontSize: 11.5),
        ),
        Text(
          " $subTitle",
          style: black14w500().copyWith(fontSize: 11.5),
        ),
      ],
    );
  }
}
