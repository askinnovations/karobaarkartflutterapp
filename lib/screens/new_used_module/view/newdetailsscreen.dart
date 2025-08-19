import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/home_module/model/all_vehical_data_model.dart';
import 'package:karobarkart/screens/sell_module/models/all_wishlist_data_model.dart';

import '../../../utils/utils.dart';
import '../../profile_module/view/inquiries_screen.dart';

class NewUsedVehicleScreen extends StatefulWidget {
  final AllWishlistDataModelData? wishlistData;
  final AllVehicalDataModelData? viewAllData;
  final bool isFromWishlist;

  const NewUsedVehicleScreen({
    super.key,
    this.wishlistData,
    required this.isFromWishlist,
    this.viewAllData,
  });

  @override
  State<NewUsedVehicleScreen> createState() => _NewUsedVehicleScreenState();
}

class _NewUsedVehicleScreenState extends State<NewUsedVehicleScreen> {
  RxInt pageViewIndex = 0.obs;

  RxList<String> images = <String>[].obs;

  @override
  void initState() {
    if (widget.isFromWishlist) {
      images.value = [widget.wishlistData?.vehicleId?.modelCoverImage ?? ''];
      widget.wishlistData?.vehicleId?.modelMultiImages?.forEach((element) {
        images.add(element?.img ?? '');
      });
    } else {
      images.value = [widget.viewAllData?.modelCoverImage ?? ''];
      widget.viewAllData?.modelMultiImages?.forEach((element) {
        images.add(element?.img ?? '');
      });
    }
    super.initState();
  }

  Widget buildRow(String title, String? value, {bool isPrice = false}) {
    if (value == null || value.isEmpty || value == "NULL" || value == "null") {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        singleContainerRow(
          title: title,
          subTitle: isPrice ? '₹ $value' : value,
        ),
        heightBox(height: 13),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          if (widget.isFromWishlist) {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  widget.wishlistData?.vehicleId?.modelName?.modelName ??
                      'Not Available', // "Vehicle Name",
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
                // actions: [
                //   Padding(
                //     padding: const EdgeInsets.only(right: 18.0),
                //     child: Row(
                //       children: [
                //         Image.asset(
                //           Assets.imagesBlueNotification,
                //           height: 20,
                //           width: 20,
                //           // width: 20,
                //         ),
                //       ],
                //     ),
                //   )
                // ],
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StreamBuilder(
                        stream: pageViewIndex.stream,
                        builder: (context, snapshot) {
                          return Stack(
                            children: [
                              Container(
                                height: 250,
                                decoration: BoxDecoration(
                                    color: AppColors.colorF5F5F5,
                                    borderRadius: BorderRadius.circular(15)),
                              ),
                              SizedBox(
                                height: 250,
                                child: PageView.builder(
                                  itemCount: images.length,
                                  onPageChanged: (index) {
                                    pageViewIndex.value = index;
                                  },
                                  itemBuilder: (context, index) {
                                    return getNetworkImage(
                                        url: images[index],
                                        fit: BoxFit
                                            .fill) /*Image.network(images[index])*/;
                                  },
                                ),
                              ),
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 5,
                                child: Center(
                                  child: SizedBox(
                                    height: 8,
                                    child: ListView.builder(
                                      itemCount: images.length,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          height: 8,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1.5),
                                          width: 8,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color: pageViewIndex.value == index
                                                ? AppColors.primaryColor
                                                : const Color(0xffD9D9D9),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                    heightBox(height: 15),
                    Text(
                        widget.wishlistData?.vehicleId?.brandId?.brandName ??
                            " Not Available",
                        style: black14w500()),
                    heightBox(height: 5),
                    Row(
                      children: [
                        Text(
                            "${widget.wishlistData?.vehicleId?.modelName?.modelName ?? 'Not Available'} -",
                            style: primary16w600()),
                        Text(
                            "  ₹ ${widget.wishlistData?.vehicleId?.modelPrice ?? 'Not Available'}",
                            style: black14w500()
                                .copyWith(color: AppColors.colorEC6F25)),
                      ],
                    ),
                    heightBox(height: 5),
                    Row(
                      children: [
                        Image.asset(
                          Assets.iconsLocation,
                          scale: 6,
                        ),
                        widthBox(width: 5),
                        Text("${widget.wishlistData?.vehicleId?.modelLocation}",
                            style: black14w500()),
                      ],
                    ),
                    heightBox(height: 15),
                    // SingleChildScrollView(
                    //   scrollDirection: Axis.horizontal,
                    //   child: Row(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       // keySpecificationContainer(),
                    //       // widthBox(),
                    //       // keyFeatureContainer(),
                    //       generalDetaileContainer(
                    //         insurance: widget.wishlistData?.vehicleId?.insurance == true ? "Valid" : "Not Valid",
                    //         kmsDriven: "${widget.wishlistData?.vehicleId?.kmsDriven ?? ""}",
                    //         loadingCapacity: widget.wishlistData?.vehicleId?.loadingCapacity ?? '',
                    //         modelName: widget.wishlistData?.vehicleId?.modelName?.modelName ?? '',
                    //         modelYear: "${widget.wishlistData?.vehicleId?.modelYear ?? ""}",
                    //         tyreCondition: widget.wishlistData?.vehicleId?.tyreCondition ?? '',
                    //       ),
                    //       widthBox(),
                    //       otherDetaileContainer(
                    //           bodyType: widget.wishlistData?.vehicleId?.bodyType ?? '',
                    //           fitness: widget.wishlistData?.vehicleId?.fitness == true ? "Valid" : 'Not Valid',
                    //           fuelType: widget.wishlistData?.vehicleId?.fuelType ?? '',
                    //           location: widget.wishlistData?.vehicleId?.modelLocation ?? '',
                    //           mileage: widget.wishlistData?.vehicleId?.mileage.toString() ?? ''),
                    //     ],
                    //   ),
                    // ),
                    Scrollbar(
                      thickness: 5,
                      scrollbarOrientation: ScrollbarOrientation.bottom,
                      trackVisibility: true,
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(bottom: 10),
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // keySpecificationContainer(),
                            // widthBox(),
                            // keyFeatureContainer(),
                            generalDetaileContainer(
                              insurance:
                                  widget.wishlistData?.vehicleId?.insurance ==
                                          true
                                      ? "Valid"
                                      : "Not Valid",
                              kmsDriven:
                                  "${widget.wishlistData?.vehicleId?.kmsDriven ?? ""}",
                              loadingCapacity: widget.wishlistData?.vehicleId
                                      ?.loadingCapacity ??
                                  '',
                              modelName: widget.wishlistData?.vehicleId
                                      ?.modelName?.modelName ??
                                  '',
                              modelYear:
                                  "${widget.wishlistData?.vehicleId?.modelYear ?? ""}",
                              tyreCondition: widget
                                      .wishlistData?.vehicleId?.tyreCondition ??
                                  '',
                            ),
                            widthBox(),
                            otherDetaileContainer(
                                bodyType:
                                    widget.wishlistData?.vehicleId?.bodyType ??
                                        '',
                                fitness:
                                    widget.wishlistData?.vehicleId?.fitness ==
                                            true
                                        ? "Valid"
                                        : 'Not Valid',
                                fuelType:
                                    widget.wishlistData?.vehicleId?.fuelType ??
                                        '',
                                location: widget.wishlistData?.vehicleId
                                        ?.modelLocation ??
                                    '',
                                mileage: widget.wishlistData?.vehicleId?.mileage
                                        .toString() ??
                                    ''),
                          ],
                        ),
                      ),
                    ),
                    heightBox(height: 12),
                    Text(
                      "Description",
                      style: black12w600(),
                    ),
                    heightBox(height: 6),
                    Text(
                      widget.wishlistData?.vehicleId?.description ??
                          'Not Available',
                      style: black12w400(),
                    ),
                    heightBox(height: 18),
                  ],
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0)
                    .copyWith(bottom: 10),
                child: InkWell(
                  onTap: () {
                    kCommonController.addVehicalInquiryApiCall(
                        id: widget.wishlistData?.Id ?? '',
                        callBack: () {
                          Get.to(() => const InquiriesScreen(
                                isFromUsedVehicle: true,
                              ));
                        });
                  },
                  child: gradientRoundedContainer(
                      title: AppTexts.inquireNow,
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      rounded: 15,
                      style: white16w500(),
                      width: double.infinity),
                ),
              ),
            );
          } else {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  widget.viewAllData?.brand ??
                      'Not Available', // "Vehicle Name",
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
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StreamBuilder(
                        stream: pageViewIndex.stream,
                        builder: (context, snapshot) {
                          return Stack(
                            children: [
                              Container(
                                height: 250,
                                decoration: BoxDecoration(
                                    color: AppColors.colorF5F5F5,
                                    borderRadius: BorderRadius.circular(15)),
                              ),
                              SizedBox(
                                height: 250,
                                width: double.infinity,
                                child: PageView.builder(
                                  itemCount: images.length,
                                  onPageChanged: (index) {
                                    pageViewIndex.value = index;
                                  },
                                  itemBuilder: (context, index) {
                                    return getNetworkImage(
                                        url: images[index],
                                        fit: BoxFit
                                            .fill) /*Image.network(images[index])*/;
                                  },
                                ),
                              ),
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 5,
                                child: Center(
                                  child: SizedBox(
                                    height: 8,
                                    child: ListView.builder(
                                      itemCount: images.length,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          height: 8,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1.5),
                                          width: 8,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color: pageViewIndex.value == index
                                                ? AppColors.primaryColor
                                                : const Color(0xffD9D9D9),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                    heightBox(height: 15),
                    // Text(widget.viewAllData?.brandName ?? " Not Available",
                    //     style: black14w500()),
                    // heightBox(height: 5),
                    Row(
                      children: [
                        Text(
                            "${widget.viewAllData?.brandName ?? 'Not Available'} -",
                            style: primary16w600()),
                        Text(
                            "  ₹ ${widget.viewAllData?.sellingPrice ?? 'Not Available'}",
                            style: black14w500().copyWith(
                                color: AppColors.colorEC6F25, fontSize: 15)),
                      ],
                    ),
                    heightBox(height: 5),
                    Row(
                      children: [
                        Image.asset(
                          Assets.iconsLocation,
                          scale: 6,
                        ),
                        widthBox(width: 5),
                        Text(widget.viewAllData?.location ?? " Not Available",
                            style: black14w500()),
                      ],
                    ),
                    heightBox(height: 15),
                    // singleFullWidthContainer(
                    //   insurance: widget.viewAllData?.insurance == true
                    //       ? "Valid"
                    //       : "Not Valid",
                    //   kmsDriven: "${widget.viewAllData?.kmsDriven ?? "N/A"}",
                    //   loadingCapacity:
                    //       widget.viewAllData?.loadingCapacity ?? 'N/A',
                    //   modelName:
                    //       widget.viewAllData?.modelName?.modelName ?? 'N/A',
                    //   modelYear: "${widget.viewAllData?.modelYear ?? "N/A"}",
                    //   tyreCondition: widget.viewAllData?.tyreCondition ?? 'N/A',
                    // ),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                          top: 11, left: 7, right: 14, bottom: 16),
                      decoration: BoxDecoration(
                        color: AppColors.colorF5F5F5,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${AppTexts.generalDetaile}:",
                            style: black12w500()
                                .copyWith(color: AppColors.color7B6F72),
                          ),
                          heightBox(height: 13),
                          buildRow(
                              AppTexts.modelName, widget.viewAllData!.brand),
                          buildRow(AppTexts.mileage,
                              widget.viewAllData!.mileage.toString()),
                          buildRow(AppTexts.loadingCapacity,
                              widget.viewAllData!.loadingCapacity),
                          buildRow(AppTexts.sellingPrice,
                              widget.viewAllData!.sellingPrice.toString(),
                              isPrice: true),
                          buildRow(AppTexts.modelPrice,
                              widget.viewAllData!.modelPrice.toString(),
                              isPrice: true),
                          buildRow(AppTexts.axleConfiguration,
                              widget.viewAllData!.axleConfiguration),
                          buildRow(AppTexts.torque, widget.viewAllData!.torque),
                          buildRow(AppTexts.modelPricemin,
                              widget.viewAllData!.modelPricemin.toString()),
                          buildRow(AppTexts.gvw, widget.viewAllData!.gvw),
                          buildRow(AppTexts.selectFuelType,
                              widget.viewAllData!.fuelType),
                          buildRow(AppTexts.power, widget.viewAllData!.power),
                          buildRow(
                              AppTexts.payload, widget.viewAllData!.payload),
                          buildRow(
                            AppTexts.loadBodyOptions,
                            widget.viewAllData!.loadBodyOptions,
                          ),
                          buildRow(AppTexts.cargoBodyWidth,
                              widget.viewAllData!.cargoBodyWidth),
                          buildRow(AppTexts.cargoBodyLength,
                              widget.viewAllData!.cargoBodyLength),
                          buildRow(AppTexts.bodyLength,
                              widget.viewAllData!.bodyLength),
                          buildRow(AppTexts.transmission,
                              widget.viewAllData!.transMission),
                          buildRow(
                              AppTexts.gearbox, widget.viewAllData!.gearbox),
                        ],
                      ),
                    ),

                    widthBox(),
                    heightBox(height: 12),
                    Text(
                      "Description",
                      style: black12w600(),
                    ),
                    heightBox(height: 6),
                    Text(
                      widget.viewAllData?.description ?? 'Not Available',
                      style: black12w400(),
                    ),
                    heightBox(height: 18),
                  ],
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0)
                    .copyWith(bottom: 10),
                child: InkWell(
                  onTap: () {
                    kCommonController.addVehicalInquiryApiCall(
                        id: widget.viewAllData?.Id ?? '',
                        callBack: () {
                          Get.to(() => InquiriesScreen(
                                isFromUsedVehicle:
                                    widget.viewAllData!.category == "used",
                              ));
                        });
                  },
                  child: gradientRoundedContainer(
                      title: AppTexts.inquireNow,
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      rounded: 15,
                      style: white16w500(),
                      width: double.infinity),
                ),
              ),
            );
          }
        });
  }

  Widget otherDetaileContainer({
    required String location,
    required String fuelType,
    required String mileage,
    required String bodyType,
    required String fitness,
  }) {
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
            subTitle: location ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.fuelType,
            subTitle: fuelType ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.mileage,
            subTitle: mileage ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.bodyType,
            subTitle: bodyType ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.fitness,
            subTitle: fitness ?? 'Not Available',
          ),
        ],
      ),
    );
  }

  Widget singleFullWidthContainer({
    required String modelYear,
    required String modelName,
    required String kmsDriven,
    required String insurance,
    required String tyreCondition,
    required String loadingCapacity,
  }) {
    return Container(
      width: double.infinity,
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
          singleContainerRow(
            title: AppTexts.yearOfManufacturing,
            subTitle: modelYear ?? 0,
          ),
          heightBox(height: 13),
          singleContainerRow(
            title: AppTexts.modelName,
            subTitle: modelName ?? 'Not Available',
          ),
          heightBox(height: 13),
          singleContainerRow(
            title: AppTexts.kmsDriven,
            subTitle: kmsDriven ?? 'Not Available',
          ),
          heightBox(height: 13),
          singleContainerRow(
            title: AppTexts.insurance,
            subTitle: insurance ?? 'Not Available',
          ),
          heightBox(height: 13),
          singleContainerRow(
            title: AppTexts.tyreHealth,
            subTitle: tyreCondition ?? 'Not Available',
          ),
          heightBox(height: 13),
          singleContainerRow(
            title: AppTexts.loadingCapacity,
            subTitle: loadingCapacity ?? 'Not Available',
          ),
        ],
      ),
    );
  }

  Widget generalDetaileContainer({
    required String modelYear,
    required String modelName,
    required String kmsDriven,
    required String insurance,
    required String tyreCondition,
    required String loadingCapacity,
  }) {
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
            subTitle: modelYear ?? 0,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.modelName,
            subTitle: modelName ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.kmsDriven,
            subTitle: kmsDriven ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.insurance,
            subTitle: insurance ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.tyreHealth,
            subTitle: tyreCondition ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.loadingCapacity,
            subTitle: loadingCapacity ?? 'Not Available',
          ),
        ],
      ),
    );
  }

  specificationRow({String? title, subTitle}) {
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

  singleContainerRow({String? title, subTitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$title :",
          style: black12w400().copyWith(fontSize: 14.5),
        ),
        Text(
          "$subTitle",
          style: black14w500().copyWith(fontSize: 14.5),
        ),
      ],
    );
  }
}

class MyListUsedVehicleScreen extends StatefulWidget {
  final AllVehicalDataModelData? data;

  const MyListUsedVehicleScreen({
    super.key,
    this.data,
  });

  @override
  State<MyListUsedVehicleScreen> createState() =>
      _MyListUsedVehicleScreenState();
}

class _MyListUsedVehicleScreenState extends State<MyListUsedVehicleScreen> {
  RxInt pageViewIndex = 0.obs;

  RxList<String> images = <String>[].obs;

  @override
  void initState() {
    images.value = [widget.data?.modelCoverImage ?? ''];
    widget.data?.modelMultiImages?.forEach((element) {
      images.add(element?.img ?? '');
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                widget.data?.modelName?.modelName ??
                    'Not Available', // "Vehicle Name",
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
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StreamBuilder(
                      stream: pageViewIndex.stream,
                      builder: (context, snapshot) {
                        return Stack(
                          children: [
                            Container(
                              height: 250,
                              decoration: BoxDecoration(
                                  color: AppColors.colorF5F5F5,
                                  borderRadius: BorderRadius.circular(15)),
                            ),
                            SizedBox(
                              height: 250,
                              width: double.infinity,
                              child: PageView.builder(
                                itemCount: images.length,
                                onPageChanged: (index) {
                                  pageViewIndex.value = index;
                                },
                                itemBuilder: (context, index) {
                                  return getNetworkImage(
                                      url: images[index], fit: BoxFit.fill);
                                },
                              ),
                            ),
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 5,
                              child: Center(
                                child: SizedBox(
                                  height: 8,
                                  child: ListView.builder(
                                    itemCount: images.length,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        height: 8,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 1.5),
                                        width: 8,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          color: pageViewIndex.value == index
                                              ? AppColors.primaryColor
                                              : const Color(0xffD9D9D9),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                  heightBox(height: 15),
                  Row(
                    children: [
                      Text(
                          "${widget.data?.modelName?.modelName ?? 'Not Available'} -",
                          style: primary16w600()),
                      Text("  ₹ ${widget.data?.modelPrice ?? 'Not Available'}",
                          style: black14w500()
                              .copyWith(color: AppColors.colorEC6F25)),
                    ],
                  ),
                  heightBox(height: 5),
                  Row(
                    children: [
                      Image.asset(
                        Assets.iconsLocation,
                        scale: 6,
                      ),
                      widthBox(width: 5),
                      Text(widget.data?.modelLocation ?? '',
                          style: black14w500()),
                    ],
                  ),
                  heightBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        // keySpecificationContainer(),
                        // widthBox(),
                        // keyFeatureContainer(),
                        generalDetaileContainer(
                          insurance: widget.data?.insurance == true
                              ? "Valid"
                              : "Not Valid",
                          kmsDriven: "${widget.data?.kmsDriven ?? ""}",
                          loadingCapacity: widget.data?.loadingCapacity ?? '',
                          modelName: widget.data?.modelName?.modelName ?? '',
                          modelYear: "${widget.data?.modelYear ?? ""}",
                          tyreCondition: widget.data?.tyreCondition ?? '',
                        ),
                        widthBox(),
                        // otherDetaileContainer(bodyType: widget.viewAllData?.bodyType ?? '',fitness: widget.viewAllData?.fitness ?? '',fuelType: widget.viewAllData?.fuelType ?? '',location: widget.viewAllData?.location ?? '',mileage: widget.viewAllData?.mileage ?? ''),
                      ],
                    ),
                  ),
                  heightBox(height: 12),
                  Text(
                    "Description",
                    style: black12w600(),
                  ),
                  heightBox(height: 6),
                  Text(
                    widget.data?.description ?? 'Not Available',
                    style: black12w400(),
                  ),
                  heightBox(height: 18),
                ],
              ),
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0)
                  .copyWith(bottom: 10),
              child: InkWell(
                onTap: () {
                  kCommonController.addVehicalInquiryApiCall(
                      id: widget.data?.Id ?? '',
                      callBack: () {
                        Get.to(() => const InquiriesScreen(
                              isFromUsedVehicle: true,
                            ));
                      });
                },
                child: gradientRoundedContainer(
                    title: AppTexts.inquireNow,
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    rounded: 15,
                    style: white16w500(),
                    width: double.infinity),
              ),
            ),
          );
        });
  }

  Widget otherDetaileContainer({
    required String location,
    required String fuelType,
    required String mileage,
    required String bodyType,
    required String fitness,
  }) {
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
            subTitle: location ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.fuelType,
            subTitle: fuelType ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.mileage,
            subTitle: mileage ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.bodyType,
            subTitle: bodyType ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.fitness,
            subTitle: fitness ?? 'Not Available',
          ),
        ],
      ),
    );
  }

  Widget generalDetaileContainer({
    required String modelYear,
    required String modelName,
    required String kmsDriven,
    required String insurance,
    required String tyreCondition,
    required String loadingCapacity,
  }) {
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
            subTitle: modelYear ?? 0,
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.modelName,
            subTitle: modelName ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.kmsDriven,
            subTitle: kmsDriven ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.insurance,
            subTitle: insurance ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.tyreHealth,
            subTitle: tyreCondition ?? 'Not Available',
          ),
          heightBox(height: 13),
          specificationRow(
            title: AppTexts.loadingCapacity,
            subTitle: loadingCapacity ?? 'Not Available',
          ),
        ],
      ),
    );
  }

  specificationRow({String? title, subTitle}) {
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
