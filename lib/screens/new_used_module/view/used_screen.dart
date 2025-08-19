import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import 'new_screen.dart';
import 'used_vehicle_detail.dart';

class UsedScreen extends StatefulWidget {
  const UsedScreen({
    super.key,
  });

  @override
  State<UsedScreen> createState() => _UsedScreenState();
}

class _UsedScreenState extends State<UsedScreen> {
  RxBool selectedBudget = true.obs;
  RxString valueOne = "Item 1".obs;
  int selectedIndex3 = 0;

  final List<String> filterList = [
    'All',
    'Filter 1',
    'Filter 2',
    'Filter 3',
  ];

  RxList<CheckBoxListTileModel> allFilterList = <CheckBoxListTileModel>[].obs;
  RxList<CheckBoxListTileModel> selectedFilterList =
      <CheckBoxListTileModel>[].obs;
  RxBool isPetrol = false.obs;
  RxString selectedValue = "Below ₹2,00,000".obs;
  RxString loadingCapacity = "1000".obs;
  RxString seatingCapacity = "2".obs;
  RxString loadingCapacityTitle = "Below 1000".obs;

  RxList<String> filterOne = <String>[
    "High To Low",
    "Low To High",
  ].obs;

  var items = [
    'Item 1',
    'Item 2',
    'Item 3',
    'Item 4',
    'Item 5',
  ];

  RxBool cleanShower = false.obs;
  RxBool cleanDishes = false.obs;
  RxBool wipeDownCounter = false.obs;
  RxBool sweepFloor = false.obs;
  RxBool takeOutTrash = false.obs;

  ScrollController scrollController = ScrollController();

  pagination() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 1000) {
      if (kHomeController.getAllUsedVehicalCallNextPageApi.value &&
          (kHomeController.getAllUsedVehicalLoading.value == false)) {
        kHomeController.getAllUsedVehicalCurrentPage.value++;
        kHomeController.getAllUsedVehicalApiCall();
      }
    }
  }

  @override
  void initState() {
    allFilterList.addAll([
      CheckBoxListTileModel(title: "Make bed", isCheck: cleanShower.value),
      CheckBoxListTileModel(title: "Vacuum floor", isCheck: cleanDishes.value),
      CheckBoxListTileModel(
          title: "Dust furniture", isCheck: wipeDownCounter.value),
      CheckBoxListTileModel(title: "Empty trash", isCheck: sweepFloor.value),
      CheckBoxListTileModel(
          title: "Turn off lights", isCheck: takeOutTrash.value),
    ]);

    scrollController.addListener(pagination);
    super.initState();
  }

  RxBool idFilterApply = false.obs;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: kHomeController.allUsedVehicleList.stream,
              builder: (context, snapshot) {
                return StreamBuilder(
                    stream: kHomeController.allPriceRangeUsedVehicleList.stream,
                    builder: (context, snapshot) {
                      return StreamBuilder(
                          stream: idFilterApply.stream,
                          builder: (context, snapshot) {
                            return Scaffold(
                              backgroundColor: Colors.white,
                              appBar: AppBar(
                                backgroundColor: Colors.white,
                                title: Text(
                                  AppTexts.searchUsedVehicle,
                                  style: primary14w600(),
                                ),
                                leading: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () {
                                      Get.back();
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
                                actions: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 18.0),
                                    child: InkWell(
                                      onTap: () {
                                        openBottomSheet1();
                                      },
                                      child: const Icon(
                                        Icons.filter_list_outlined,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              body: idFilterApply.value
                                  ? kHomeController
                                          .allPriceRangeUsedVehicleList.isEmpty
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
                                          itemCount: kHomeController
                                                  .allPriceRangeUsedVehicleList
                                                  .length ??
                                              0,
                                          padding: const EdgeInsets.all(8.0)
                                              .copyWith(
                                                  bottom: 25,
                                                  left: 20,
                                                  right: 20,
                                                  top: 15),
                                          shrinkWrap: true,
                                          controller: scrollController,
                                          physics:
                                              const BouncingScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            RxList<String> images =
                                                <String>[].obs;

                                            images.value = [
                                              kHomeController
                                                      .allPriceRangeUsedVehicleList[
                                                          index]
                                                      .modelCoverImage ??
                                                  ''
                                            ];
                                            kHomeController
                                                .allPriceRangeUsedVehicleList[
                                                    index]
                                                .modelMultiImages
                                                ?.forEach((element) {
                                              images.add(element?.img ?? '');
                                            });
                                            final element = kHomeController
                                                    .allPriceRangeUsedVehicleList[
                                                index];
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 10),
                                              child: InkWell(
                                                  onTap: () {
                                                    Get.to(() =>
                                                        UsedVehicleScreen(
                                                          isFromWishlist: false,
                                                          viewAllData: element,
                                                        ));
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          AppColors.colorF5F5F5,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 12.0,
                                                                  left: 12,
                                                                  right: 12),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    element.modelName
                                                                            ?.modelName ??
                                                                        '',
                                                                    style:
                                                                        primary16w600(),
                                                                  ),
                                                                  Text(
                                                                    element.brandId
                                                                            ?.brandName ??
                                                                        'N/A',
                                                                    style: black14w400()
                                                                        .copyWith(
                                                                            color:
                                                                                AppColors.colorC4C4C4),
                                                                  ),
                                                                ],
                                                              ),
                                                              // Image.asset(
                                                              //   Assets.imagesHeartgrey,
                                                              //   scale: 2.2,
                                                              // )
                                                            ],
                                                          ),
                                                        ),
                                                        heightBox(height: 10),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 12.0),
                                                          child: Row(
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  infoRow(
                                                                      title:
                                                                          "${element.modelYear ?? 'N/A'}",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsUpcoming,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale: 4),
                                                                  heightBox(
                                                                      height:
                                                                          8),
                                                                  infoRow(
                                                                      title:
                                                                          "${element.loadingCapacity}",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsLoadingCapacity,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale:
                                                                          25),
                                                                  heightBox(
                                                                      height:
                                                                          8),
                                                                  infoRow(
                                                                      title:
                                                                          "${element.kmsDriven} Kms",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsTrucIcon,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale: 3),
                                                                  heightBox(
                                                                      height:
                                                                          8),
                                                                  infoRow(
                                                                      title:
                                                                          "${element.fuelType}",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsFuel,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale:
                                                                          25),
                                                                  // infoRow(
                                                                  //     title: "8.5",
                                                                  //     iconWidget: const Icon(
                                                                  //       CupertinoIcons.star,
                                                                  //       color: AppColors.color7B6F72,
                                                                  //       size: 16,
                                                                  //     ),
                                                                  //     imageName: Assets.iconsUpcoming,
                                                                  //     color: AppColors.color7B6F72,
                                                                  //     scale: 4,
                                                                  //     textColor: AppColors.greenColor),
                                                                ],
                                                              ),
                                                              widthBox(
                                                                  width: 10),
                                                              Expanded(
                                                                child: SizedBox(
                                                                  height: 120,
                                                                  child: ListView
                                                                      .builder(
                                                                    itemCount:
                                                                        images
                                                                            .length,
                                                                    shrinkWrap:
                                                                        true,
                                                                    primary:
                                                                        false,
                                                                    scrollDirection:
                                                                        Axis.horizontal,
                                                                    itemBuilder:
                                                                        (context,
                                                                            index) {
                                                                      return Container(
                                                                        height:
                                                                            120,
                                                                        width:
                                                                            160,
                                                                        margin: const EdgeInsets
                                                                            .only(
                                                                            right:
                                                                                15),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              AppColors.white,
                                                                          borderRadius:
                                                                              BorderRadius.circular(15),
                                                                          // image: DecorationImage(image: NetworkImage(images[index])),
                                                                        ),
                                                                        child:
                                                                            getNetworkImage(
                                                                          url: images[
                                                                              index],
                                                                          fit: BoxFit
                                                                              .fill,
                                                                        ),
                                                                        // CommonNetworkImg(
                                                                        //   imgUrl: images[index],
                                                                        //   fit: BoxFit.fill,
                                                                        // ),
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
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 12.0,
                                                                  left: 12,
                                                                  right: 12),
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                "${AppTexts.price} :  ",
                                                                style: black12w400()
                                                                    .copyWith(
                                                                        color: AppColors
                                                                            .color7B6F72),
                                                              ),
                                                              Image.asset(
                                                                Assets
                                                                    .iconsRupee,
                                                                scale: 4,
                                                              ),
                                                              Text(
                                                                " ${element.modelPrice ?? ''}",
                                                                style: black14w500()
                                                                    .copyWith(
                                                                        color: AppColors
                                                                            .colorEC6F25),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  )),
                                            );
                                          },
                                        )
                                  : kHomeController.allUsedVehicleList.isEmpty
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
                                          itemCount: kHomeController
                                                  .allUsedVehicleList.length ??
                                              0,
                                          padding: const EdgeInsets.all(8.0)
                                              .copyWith(
                                                  bottom: 25,
                                                  left: 20,
                                                  right: 20,
                                                  top: 15),
                                          shrinkWrap: true,
                                          controller: scrollController,
                                          physics:
                                              const BouncingScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            RxList<String> images =
                                                <String>[].obs;

                                            images.value = [
                                              kHomeController
                                                      .allUsedVehicleList[index]
                                                      .modelCoverImage ??
                                                  'N/A'
                                            ];
                                            kHomeController
                                                .allUsedVehicleList[index]
                                                .modelMultiImages
                                                ?.forEach((element) {
                                              images.add(element?.img ?? '');
                                            });
                                            final element = kHomeController
                                                .allUsedVehicleList[index];
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 10),
                                              child: InkWell(
                                                  onTap: () {
                                                    Get.to(() =>
                                                        UsedVehicleScreen(
                                                          isFromWishlist: false,
                                                          viewAllData: element,
                                                        ));
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          AppColors.colorF5F5F5,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 12.0,
                                                                  left: 12,
                                                                  right: 12),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    element.modelName
                                                                            ?.modelName ??
                                                                        'N/A',
                                                                    style:
                                                                        primary16w600(),
                                                                  ),
                                                                  Text(
                                                                    element.brandId
                                                                            ?.brandName ??
                                                                        'N/A',
                                                                    style: black14w400()
                                                                        .copyWith(
                                                                            color:
                                                                                AppColors.colorC4C4C4),
                                                                  ),
                                                                ],
                                                              ),
                                                              // Image.asset(
                                                              //   Assets.imagesHeartgrey,
                                                              //   scale: 2.2,
                                                              // )
                                                            ],
                                                          ),
                                                        ),
                                                        heightBox(height: 10),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 12.0),
                                                          child: Row(
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  infoRow(
                                                                      title:
                                                                          "${element.modelYear ?? ''}",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsUpcoming,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale: 4),
                                                                  heightBox(
                                                                      height:
                                                                          8),
                                                                  infoRow(
                                                                      title:
                                                                          "${element.loadingCapacity}",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsLoadingCapacity,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale:
                                                                          25),
                                                                  heightBox(
                                                                      height:
                                                                          8),
                                                                  infoRow(
                                                                      title:
                                                                          "${element.kmsDriven} Kms",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsTrucIcon,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale: 3),
                                                                  heightBox(
                                                                      height:
                                                                          8),
                                                                  infoRow(
                                                                      title:
                                                                          "${element.fuelType}",
                                                                      imageName:
                                                                          Assets
                                                                              .iconsFuel,
                                                                      color: AppColors
                                                                          .color7B6F72,
                                                                      scale:
                                                                          25),
                                                                  // infoRow(
                                                                  //     title: "8.5",
                                                                  //     iconWidget: const Icon(
                                                                  //       CupertinoIcons.star,
                                                                  //       color: AppColors.color7B6F72,
                                                                  //       size: 16,
                                                                  //     ),
                                                                  //     imageName: Assets.iconsUpcoming,
                                                                  //     color: AppColors.color7B6F72,
                                                                  //     scale: 4,
                                                                  //     textColor: AppColors.greenColor),
                                                                ],
                                                              ),
                                                              widthBox(
                                                                  width: 10),
                                                              Expanded(
                                                                child: SizedBox(
                                                                  height: 120,
                                                                  child: ListView
                                                                      .builder(
                                                                    itemCount:
                                                                        images
                                                                            .length,
                                                                    shrinkWrap:
                                                                        true,
                                                                    primary:
                                                                        false,
                                                                    scrollDirection:
                                                                        Axis.horizontal,
                                                                    itemBuilder:
                                                                        (context,
                                                                            index) {
                                                                      return Container(
                                                                        height:
                                                                            120,
                                                                        width:
                                                                            160,
                                                                        margin: const EdgeInsets
                                                                            .only(
                                                                            right:
                                                                                15),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              AppColors.white,
                                                                          borderRadius:
                                                                              BorderRadius.circular(15),
                                                                          // image: DecorationImage(image: NetworkImage(images[index])),
                                                                        ),
                                                                        child:
                                                                            getNetworkImage(
                                                                          url: images[
                                                                              index],
                                                                          fit: BoxFit
                                                                              .fill,
                                                                        ),
                                                                        // CommonNetworkImg(
                                                                        //   imgUrl: images[index],
                                                                        //   fit: BoxFit.fill,
                                                                        // ),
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
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 12.0,
                                                                  left: 12,
                                                                  right: 12),
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                "${AppTexts.price} :  ",
                                                                style: black12w400()
                                                                    .copyWith(
                                                                        color: AppColors
                                                                            .color7B6F72),
                                                              ),
                                                              Image.asset(
                                                                Assets
                                                                    .iconsRupee,
                                                                scale: 4,
                                                              ),
                                                              Text(
                                                                " ${element.modelPrice ?? ''}",
                                                                style: black14w500()
                                                                    .copyWith(
                                                                        color: AppColors
                                                                            .colorEC6F25),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  )),
                                            );
                                          },
                                        ),
                            );
                          });
                    });
              });
        });
  }

  openBottomSheet1() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparentColor,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, sets) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            ),
            height: MediaQuery.of(context).size.height * 0.5,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                heightBox(),
                Container(
                  height: 4,
                  width: 100,
                  decoration: BoxDecoration(
                      color: AppColors.colorC4C4C4,
                      borderRadius: BorderRadius.circular(100)),
                ),
                heightBox(height: 15),
                SizedBox(
                  height: 35,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filterList.length,
                      padding: const EdgeInsets.only(left: 10),
                      itemBuilder: (BuildContext context, int index) {
                        return GestureDetector(
                          onTap: () {
                            sets(() {
                              selectedIndex3 = index;
                            });
                          },
                          child: gradientContainer(
                            condition: selectedIndex3 == index,
                            child: Center(
                              child: Text(
                                filterList[index],
                                style: black12w500().copyWith(
                                    color: selectedIndex3 == index
                                        ? Colors.white
                                        : AppColors.black),
                              ),
                            ),
                          ),
                        );
                      }),
                ),
                heightBox(),
                selectedIndex3 == 0
                    ? SizedBox(
                        height: Get.height * 0.2,
                        child: ListView.builder(
                          itemCount: filterOne.length,
                          primary: false,
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          itemBuilder: (context, index) {
                            final element = filterOne[index];
                            return Padding(
                              padding:
                                  EdgeInsets.only(top: index == 0 ? 8.0 : 0),
                              child: InkWell(
                                onTap: () {
                                  if (index == 0) {
                                    kHomeController.getPriceRangeVehicalApiCall(
                                        category: "used",
                                        sort: "high",
                                        callBack: () {
                                          Get.back();
                                          idFilterApply.value = true;
                                        });
                                  } else {
                                    kHomeController.getPriceRangeVehicalApiCall(
                                        category: "used",
                                        sort: "low",
                                        callBack: () {
                                          Get.back();
                                          idFilterApply.value = true;
                                        });
                                  }
                                },
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4.0),
                                    child: ListTile(
                                      title: Text(
                                        element,
                                        style: black16w400(),
                                      ),
                                      trailing: Icon(index == 1
                                          ? CupertinoIcons.sort_up
                                          : CupertinoIcons.sort_down),
                                      // trailing: Icon(CupertinoIcons.sort_up),
                                    )),
                              ),
                            );
                          },
                        ),
                      )
                    : selectedIndex3 == 1
                        ? Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  sets(() {
                                    isPetrol.value = true;
                                  });
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      isPetrol.value
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                      color: isPetrol.value
                                          ? const Color(0xffEC6F25)
                                          : AppColors.black,
                                    ),
                                    Text(
                                      "  ${"Petrol"}",
                                      style: black16w400(),
                                    ),
                                  ],
                                ),
                              ),
                              heightBox(),
                              InkWell(
                                onTap: () {
                                  sets(() {
                                    isPetrol.value = false;
                                  });
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      !isPetrol.value
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                      color: !isPetrol.value
                                          ? const Color(0xffEC6F25)
                                          : AppColors.black,
                                    ),
                                    Text(
                                      "  ${"Diesel"}",
                                      style: black16w400(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        : selectedIndex3 == 2
                            ? Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "1000";
                                        loadingCapacityTitle.value =
                                            "Below 1000";
                                      });
                                    },
                                    child: commonRow(
                                        condition:
                                            loadingCapacity.value == "1000",
                                        title: "Below 1000"),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "2000";
                                        loadingCapacityTitle.value =
                                            "Below 2000";
                                      });
                                    },
                                    child: commonRow(
                                        condition:
                                            loadingCapacity.value == "2000",
                                        title: "Below 2000"),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "5000";
                                        loadingCapacityTitle.value =
                                            "Below 5000";
                                      });
                                    },
                                    child: commonRow(
                                        condition:
                                            loadingCapacity.value == "5000",
                                        title: "Below 5000"),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "7000";
                                        loadingCapacityTitle.value =
                                            "Below 7000";
                                      });
                                    },
                                    child: commonRow(
                                        condition:
                                            loadingCapacity.value == "7000",
                                        title: "Below 7000"),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "2";
                                      });
                                    },
                                    child: commonRow(
                                        condition: seatingCapacity.value == "2",
                                        title: "2"),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "4";
                                      });
                                    },
                                    child: commonRow(
                                        condition: seatingCapacity.value == "4",
                                        title: "4"),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "5";
                                      });
                                    },
                                    child: commonRow(
                                        condition: seatingCapacity.value == "5",
                                        title: "5"),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "7";
                                      });
                                    },
                                    child: commonRow(
                                        condition: seatingCapacity.value == "7",
                                        title: "7"),
                                  ),
                                  heightBox(),
                                ],
                              ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    kHomeController.dependentFilterApiCall(
                        fuelType: isPetrol.value ? "petrol" : "diesel",
                        loadingCapacity: loadingCapacity.value,
                        seatingCapacity: seatingCapacity.value,
                        category: 'used',
                        callBack: () {
                          Get.back();
                          // Get.back();
                          idFilterApply.value = true;
                        });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: gradientRoundedContainer(
                        title: AppTexts.apply,
                        width: double.infinity,
                        style: white16w500(),
                        rounded: 15,
                        padding: const EdgeInsets.symmetric(vertical: 10)),
                  ),
                ),
                InkWell(
                  onTap: () {
                    idFilterApply.value = false;
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: gradientRoundedContainer(
                        title: AppTexts.clear,
                        width: double.infinity,
                        style: white16w500(),
                        rounded: 15,
                        padding: const EdgeInsets.symmetric(vertical: 10)),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  commonRow({
    required bool condition,
    required String title,
  }) {
    return Row(
      children: [
        Icon(
          condition ? Icons.check_box : Icons.check_box_outline_blank,
          color: condition ? const Color(0xffEC6F25) : AppColors.black,
        ),
        Text(
          "  ${title}",
          style: black16w400(),
        ),
      ],
    );
  }
// openBottomSheet1() {
//   showModalBottomSheet(
//     context: context,
//     backgroundColor: AppColors.transparentColor,
//     clipBehavior: Clip.antiAliasWithSaveLayer,
//     isScrollControlled: true,
//     builder: (BuildContext context) {
//       return StatefulBuilder(builder: (context, sets) {
//         return Container(
//           padding: const EdgeInsets.symmetric(horizontal: 13),
//           decoration: const BoxDecoration(
//             color: AppColors.white,
//             borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
//           ),
//           height: MediaQuery.of(context).size.height * 0.65,
//           width: double.infinity,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             // crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               heightBox(),
//               Container(
//                 height: 4,
//                 width: 100,
//                 decoration: BoxDecoration(color: AppColors.colorC4C4C4, borderRadius: BorderRadius.circular(100)),
//               ),
//               heightBox(height: 15),
//               SizedBox(
//                 height: 35,
//                 child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: filterList.length,
//                     padding: const EdgeInsets.only(left: 10),
//                     itemBuilder: (BuildContext context, int index) {
//                       return GestureDetector(
//                         onTap: () {
//                           sets(() {
//                             selectedIndex3 = index;
//                           });
//                         },
//                         child: gradientContainer(
//                           condition: selectedIndex3 == index,
//                           child: Center(
//                             child: Text(
//                               filterList[index],
//                               style: black12w500().copyWith(color: selectedIndex3 == index ? Colors.white : AppColors.black),
//                             ),
//                           ),
//                         ),
//                       );
//                     }),
//               ),
//               heightBox(),
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: allFilterList.length,
//                   primary: false,
//                   shrinkWrap: true,
//                   padding: const EdgeInsets.symmetric(horizontal: 12),
//                   itemBuilder: (context, index) {
//                     final element = allFilterList[index];
//                     bool isSelected = selectedFilterList.map((element) => element.title ?? "").toList().contains(element.title);
//                     return Padding(
//                       padding: EdgeInsets.only(top: index == 0 ? 8.0 : 0),
//                       child: InkWell(
//                         onTap: () {
//                           sets(() {
//                             if (isSelected) {
//                               selectedFilterList.remove(element);
//                             } else {
//                               selectedFilterList.add(element);
//                             }
//                           });
//                         },
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 4.0),
//                           child: Row(
//                             children: [
//                               Icon(
//                                 isSelected ? Icons.check_box : Icons.check_box_outline_blank,
//                                 color: isSelected ? const Color(0xffEC6F25) : AppColors.black,
//                               ),
//                               Text(
//                                 "  ${element.title}",
//                                 style: black16w400(),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               heightBox(),
//               // const Spacer(),
//               gradientRoundedContainer(title: AppTexts.apply, width: double.infinity, style: white16w500(), rounded: 15, padding: const EdgeInsets.symmetric(vertical: 10)),
//             ],
//           ),
//         );
//       });
//     },
//   );
// }
}
