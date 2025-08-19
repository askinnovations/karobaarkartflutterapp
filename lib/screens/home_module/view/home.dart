import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/home_module/view/view_all_screen.dart';
import 'package:karobarkart/screens/main_screen/views/main_screen.dart';
import 'package:karobarkart/utils/utils.dart';
import '../../../utils/socket_service.dart';
import '../../auction_module/view/auction_detail_screen.dart';
import '../../auction_module/view/live_action_detail_screen.dart';
import '../../common_module/views/notification_screen.dart';
import '../../new_used_module/view/new_screen.dart';
import '../../new_used_module/view/used_screen.dart';
import '../../new_used_module/view/used_vehicle_detail.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  RxInt selectedIndex = 0.obs;
  RxInt selectedIndex2 = 2.obs;
  RxInt selectedIndex3 = 0.obs;
  RxInt selectedIndex4 = 0.obs;
  bool isLiked = false;
  RxBool isUsed = false.obs;
  RxBool newVehicalFilterApply = false.obs;
  RxBool usedVehicalFilterApply = false.obs;
  List<bool> likedStatusList = List.generate(12, (index) => false);

  TextEditingController searchController = SearchController();

  turnOnSocket() {
    SocketService.getInstance().socketConnect();
  }

  final List<String> items3 = [
    'All',
    'Eicher',
    'Ashok Leyland',
    'other Vhiecle',
  ];

  @override
  void initState() {
    turnOnSocket();

    kSellController.getAllVehicalBrandApiCall(
        callBack: () {
          kHomeController.getAllNewVehicalApiCall(
              callBack: () {
                kHomeController.getAllUsedVehicalApiCall(showLoader: false);
              },
              showLoader: false);
        },
        showLoader: false);
    kAuctionController.getAllAuctionVehicalInquiryApiCall(showLoader: false);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: isUsed.stream,
              builder: (context, snapshot) {
                return StreamBuilder(
                    stream: newVehicalFilterApply.stream,
                    builder: (context, snapshot) {
                      return StreamBuilder(
                          stream: selectedIndex3.stream,
                          builder: (context, snapshot) {
                            return StreamBuilder(
                                stream: usedVehicalFilterApply.stream,
                                builder: (context, snapshot) {
                                  return StreamBuilder(
                                      stream: selectedIndex4.stream,
                                      builder: (context, snapshot) {
                                        return StreamBuilder(
                                            stream:
                                                kAuthController.userData.stream,
                                            builder: (context, snapshot) {
                                              return StreamBuilder(
                                                  stream: kAuctionController
                                                      .allLiveActionVehicleList
                                                      .stream,
                                                  builder: (context, snapshot) {
                                                    return Scaffold(
                                                      backgroundColor:
                                                          Colors.white,
                                                      body:
                                                          SingleChildScrollView(
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            stackAppBars(
                                                                userName: kAuthController
                                                                        .userData
                                                                        .value
                                                                        .userName ??
                                                                    ''),
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      InkWell(
                                                                    onTap: () {
                                                                      Get.to(() =>
                                                                          const NewVehicleScreen());
                                                                      kHomeController.getAllNewVehicalApiCall(
                                                                          showLoader:
                                                                              false);
                                                                    },
                                                                    child: homeCommonGradientWithImage(
                                                                        imagePath:
                                                                            Assets
                                                                                .imagesNewTruck,
                                                                        name: AppTexts
                                                                            .newCars),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      InkWell(
                                                                    onTap: () {
                                                                      Get.to(() =>
                                                                          const UsedScreen());
                                                                      kHomeController.getAllUsedVehicalApiCall(
                                                                          showLoader:
                                                                              false);
                                                                    },
                                                                    child: homeCommonGradientWithImage(
                                                                        imagePath:
                                                                            Assets
                                                                                .imagesUserTruck,
                                                                        name: AppTexts
                                                                            .usedCars),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      InkWell(
                                                                    onTap: () {
                                                                      kAuthController
                                                                          .currentIndex
                                                                          .value = 3;
                                                                      Get.offAll(
                                                                          () =>
                                                                              const MainScreen());
                                                                    },
                                                                    child: homeCommonGradientWithImage(
                                                                        imagePath:
                                                                            Assets
                                                                                .imagesUserTruck,
                                                                        name: AppTexts
                                                                            .sellCar),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            heightBox(
                                                                height: 24),
                                                            Container(
                                                              margin:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 20,
                                                                      right:
                                                                          20),
                                                              decoration: BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              10)),
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: Image.asset(
                                                                  'assets/images/car.png'),
                                                            ),
                                                            heightBox(
                                                                height: 32),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 20),
                                                              child: InkWell(
                                                                onTap: () {},
                                                                child: Text(
                                                                  AppTexts
                                                                      .mostSearchedVehicle,
                                                                  style: black16w600()
                                                                      .copyWith(
                                                                          fontSize:
                                                                              17),
                                                                ),
                                                              ),
                                                            ),
                                                            heightBox(
                                                                height: 15),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 20),
                                                              child: Text(
                                                                AppTexts
                                                                    .auctionLive,
                                                                style:
                                                                    black16w500(),
                                                              ),
                                                            ),
                                                            heightBox(
                                                                height: 24),
                                                            SizedBox(
                                                              height: kAuctionController
                                                                      .allLiveActionVehicleList
                                                                      .isEmpty
                                                                  ? 40
                                                                  : 200,
                                                              child: kAuctionController
                                                                      .allLiveActionVehicleList
                                                                      .isEmpty
                                                                  ? Center(
                                                                      child:
                                                                          Text(
                                                                        AppTexts
                                                                            .noLiveAuctionFound,
                                                                        style: black14w500().copyWith(
                                                                            color:
                                                                                AppColors.black),
                                                                      ),
                                                                    )
                                                                  : Row(
                                                                      children: [
                                                                        Expanded(
                                                                          child:
                                                                              ListView.builder(
                                                                            scrollDirection:
                                                                                Axis.horizontal,
                                                                            shrinkWrap:
                                                                                true,
                                                                            padding:
                                                                                const EdgeInsets.only(left: 10),
                                                                            itemCount:
                                                                                kAuctionController.allLiveActionVehicleList.length ?? 0,
                                                                            itemBuilder:
                                                                                (BuildContext context, int index) {
                                                                              final element = kAuctionController.allLiveActionVehicleList[index];
                                                                              return InkWell(
                                                                                onTap: () {
                                                                                  kAuctionController.getOneAuctionVehicalInquiryApiCall(
                                                                                    id: element.Id ?? '',
                                                                                    showLoader: true,
                                                                                    callBack: () {
                                                                                      SocketService.getInstance().sendDataToSocket(event: "joinRoom", data: "${kAuctionController.oneActionVehicleModel.value.data?.Id}");
                                                                                      timeDifferentInFormat(kAuctionController.oneActionVehicleModel.value.data?.endTime ?? "${DateTime.now()}").replaceAll("-", "");
                                                                                      Get.to(() => LiveAuctionDetailScreen(data: element));
                                                                                    },
                                                                                  );
                                                                                },
                                                                                child: horizontalListContainer(
                                                                                  isFromLive: true,
                                                                                  networkImageUrl: element.vehicleId?.modelCoverImage ?? "",
                                                                                  vehicalName: element.vehicleId?.modelName?.modelName ?? '',
                                                                                  desc: element.vehicleId?.description ?? '',
                                                                                  rate: "4",
                                                                                ),
                                                                              );
                                                                            },
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                            ),
                                                            heightBox(
                                                                height: 32),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 20),
                                                              child: Text(
                                                                AppTexts
                                                                    .upcomingAuction,
                                                                style:
                                                                    black16w500(),
                                                              ),
                                                            ),
                                                            heightBox(
                                                                height: 24),
                                                            SizedBox(
                                                              height: kAuctionController
                                                                      .allUpcomingActionVehicleList
                                                                      .isEmpty
                                                                  ? 40
                                                                  : 200,
                                                              child: kAuctionController
                                                                      .allUpcomingActionVehicleList
                                                                      .isEmpty
                                                                  ? Center(
                                                                      child:
                                                                          Text(
                                                                        AppTexts
                                                                            .noUpcomingAuctionFound,
                                                                        style: black14w500().copyWith(
                                                                            color:
                                                                                AppColors.black),
                                                                      ),
                                                                    )
                                                                  : Row(
                                                                      children: [
                                                                        Expanded(
                                                                          child:
                                                                              ListView.builder(
                                                                            scrollDirection:
                                                                                Axis.horizontal,
                                                                            shrinkWrap:
                                                                                true,
                                                                            padding:
                                                                                const EdgeInsets.only(left: 10),
                                                                            itemCount:
                                                                                kAuctionController.allUpcomingActionVehicleList.length ?? 0,
                                                                            itemBuilder:
                                                                                (BuildContext context, int index) {
                                                                              final element = kAuctionController.allUpcomingActionVehicleList[index];
                                                                              return InkWell(
                                                                                onTap: () {
                                                                                  kAuctionController.getOneAuctionVehicalInquiryApiCall(
                                                                                    id: element.Id ?? '',
                                                                                    showLoader: true,
                                                                                    callBack: () {
                                                                                      timeDifferentInFormat(kAuctionController.oneActionVehicleModel.value.data?.startTime ?? "${DateTime.now()}").replaceAll("-", "");
                                                                                      Get.to(() => AuctionDetailScreen(data: element));
                                                                                    },
                                                                                  );
                                                                                },
                                                                                child: horizontalListContainer(
                                                                                  isFromLive: false,
                                                                                  networkImageUrl: element.vehicleId?.modelCoverImage ?? "",
                                                                                  vehicalName: element.vehicleId?.modelName?.modelName ?? '',
                                                                                  desc: element.vehicleId?.description ?? '',
                                                                                  rate: "4",
                                                                                ),
                                                                              );
                                                                            },
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                            ),
                                                            heightBox(
                                                                height: 32),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 20,
                                                                      right:
                                                                          20),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Text(
                                                                    AppTexts
                                                                        .popularBrands,
                                                                    style: black16w600().copyWith(
                                                                        fontSize:
                                                                            17),
                                                                  ),
                                                                  InkWell(
                                                                    onTap: () {
                                                                      Get.to(() =>
                                                                          const ViewAllScreen());
                                                                    },
                                                                    child: Text(
                                                                      AppTexts
                                                                          .seeAll,
                                                                      style: primary14w500().copyWith(
                                                                          fontSize:
                                                                              14),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            heightBox(
                                                                height: 20),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left:
                                                                          20.0),
                                                              child: Text(
                                                                AppTexts
                                                                    .newVehicle,
                                                                style: black16w500()
                                                                    .copyWith(
                                                                        fontSize:
                                                                            15),
                                                              ),
                                                            ),
                                                            heightBox(
                                                                height: 20),
                                                            SizedBox(
                                                              height: 30,
                                                              child:
                                                                  StreamBuilder(
                                                                      stream: kSellController
                                                                          .allVehicleBrandNameList
                                                                          .stream,
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        return ListView.builder(
                                                                            scrollDirection: Axis.horizontal,
                                                                            itemCount: kSellController.allVehicleBrandNameList.length ?? 0,
                                                                            padding: const EdgeInsets.only(left: 10),
                                                                            itemBuilder: (BuildContext context, int index) {
                                                                              return GestureDetector(
                                                                                onTap: () {
                                                                                  selectedIndex3.value = index;
                                                                                  selectedIndex3.value == 0 ? newVehicalFilterApply.value = false : newVehicalFilterApply.value = true;
                                                                                  if (newVehicalFilterApply.value) {
                                                                                    kHomeController.allSelectedNewVehicleList.clear();
                                                                                    for (var element in kHomeController.allNewVehicleList) {
                                                                                      if (element.brandId?.brandName == kSellController.allVehicleBrandNameList[index]) {
                                                                                        kHomeController.allSelectedNewVehicleList.add(element);
                                                                                      }
                                                                                    }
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
                                                            heightBox(
                                                                height: 20),
                                                            StreamBuilder(
                                                                stream: kHomeController
                                                                    .allNewVehicleList
                                                                    .stream,
                                                                builder: (context,
                                                                    snapshot) {
                                                                  return StreamBuilder(
                                                                      stream: kHomeController
                                                                          .allSelectedNewVehicleList
                                                                          .stream,
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        return ((newVehicalFilterApply.value == true && kHomeController.allSelectedNewVehicleList.isNotEmpty) ||
                                                                                (newVehicalFilterApply.value == false && kHomeController.allNewVehicleList.isNotEmpty))
                                                                            ? GridView.builder(
                                                                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                                                  crossAxisCount: 2,
                                                                                  mainAxisSpacing: 8.0,
                                                                                  childAspectRatio: 1 / 1.32,
                                                                                  crossAxisSpacing: 8.0,
                                                                                ),
                                                                                shrinkWrap: true,
                                                                                physics: const BouncingScrollPhysics(),
                                                                                padding: const EdgeInsets.all(8.0).copyWith(left: 25, right: 25),
                                                                                itemCount: newVehicalFilterApply.value ? kHomeController.allSelectedNewVehicleList.length ?? 0 : kHomeController.allNewVehicleList.length ?? 0,
                                                                                itemBuilder: (context, index) {
                                                                                  final element = newVehicalFilterApply.value ? kHomeController.allSelectedNewVehicleList[index] : kHomeController.allNewVehicleList[index];
                                                                                  return InkWell(
                                                                                    onTap: () {
                                                                                      Get.to(() => UsedVehicleScreen(isFromWishlist: false, viewAllData: element));
                                                                                    },
                                                                                    child: gridViewContainer(
                                                                                      brand: element.brandId?.brandName ?? '',
                                                                                      onTap: () {
                                                                                        if (element.wishlist ?? false) {
                                                                                          kCommonController.removeWishlistVehicalApiCall(
                                                                                              id: element.Id ?? '',
                                                                                              callBack: () {
                                                                                                setState(() {
                                                                                                  element.wishlist = false;
                                                                                                });
                                                                                              });
                                                                                        } else {
                                                                                          kCommonController.addWishlistVehicalApiCall(
                                                                                              id: element.Id ?? '',
                                                                                              callBack: () {
                                                                                                setState(() {
                                                                                                  element.wishlist = true;
                                                                                                });
                                                                                              });
                                                                                        }
                                                                                      },
                                                                                      showFillHeart: element.wishlist ?? false,
                                                                                      context,
                                                                                      vehicalImage: element.modelCoverImage,
                                                                                      price: element.modelPrice ?? 0,
                                                                                      vehicalName: element.modelName?.modelName ?? '',
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              )
                                                                            : SizedBox(
                                                                                height: 200,
                                                                                width: double.infinity,
                                                                                child: Center(
                                                                                  child: Text(
                                                                                    AppTexts.noDataFound,
                                                                                    style: black16w500(),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                      });
                                                                }),
                                                            heightBox(
                                                                height: 20),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left:
                                                                          20.0),
                                                              child: Text(
                                                                AppTexts
                                                                    .usedVehicle,
                                                                style: black16w500()
                                                                    .copyWith(
                                                                        fontSize:
                                                                            15),
                                                              ),
                                                            ),
                                                            heightBox(
                                                                height: 20),
                                                            SizedBox(
                                                              height: 30,
                                                              child:
                                                                  StreamBuilder(
                                                                      stream: kSellController
                                                                          .allVehicleBrandNameList
                                                                          .stream,
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        return ListView.builder(
                                                                            scrollDirection: Axis.horizontal,
                                                                            itemCount: kSellController.allVehicleBrandNameList.length ?? 0,
                                                                            padding: const EdgeInsets.only(left: 10),
                                                                            itemBuilder: (BuildContext context, int index) {
                                                                              return GestureDetector(
                                                                                onTap: () {
                                                                                  selectedIndex4.value = index;
                                                                                  selectedIndex4.value == 0 ? usedVehicalFilterApply.value = false : usedVehicalFilterApply.value = true;
                                                                                  if (usedVehicalFilterApply.value) {
                                                                                    kHomeController.allSelectedUsedVehicleList.clear();
                                                                                    for (var element in kHomeController.allUsedVehicleList) {
                                                                                      if (element.brandId?.brandName == kSellController.allVehicleBrandNameList[index]) {
                                                                                        kHomeController.allSelectedUsedVehicleList.add(element);
                                                                                      }
                                                                                    }
                                                                                  }
                                                                                },
                                                                                child: gradientContainer(
                                                                                  condition: selectedIndex4.value == index,
                                                                                  child: Center(
                                                                                    child: Text(
                                                                                      kSellController.allVehicleBrandNameList[index],
                                                                                      style: black12w500().copyWith(color: selectedIndex4.value == index ? Colors.white : AppColors.black),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            });
                                                                      }),
                                                            ),
                                                            heightBox(
                                                                height: 20),
                                                            StreamBuilder(
                                                                stream: kHomeController
                                                                    .allUsedVehicleList
                                                                    .stream,
                                                                builder: (context,
                                                                    snapshot) {
                                                                  return StreamBuilder(
                                                                      stream: kHomeController
                                                                          .allSelectedUsedVehicleList
                                                                          .stream,
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        return ((usedVehicalFilterApply.value == true && kHomeController.allSelectedUsedVehicleList.isNotEmpty) ||
                                                                                (usedVehicalFilterApply.value == false && kHomeController.allUsedVehicleList.isNotEmpty))
                                                                            ? GridView.builder(
                                                                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                                                  crossAxisCount: 2,
                                                                                  mainAxisSpacing: 8.0,
                                                                                  childAspectRatio: 1 / 1.32,
                                                                                  crossAxisSpacing: 8.0,
                                                                                ),
                                                                                shrinkWrap: true,
                                                                                physics: const BouncingScrollPhysics(),
                                                                                padding: const EdgeInsets.all(8.0).copyWith(left: 25, right: 25),
                                                                                itemCount: usedVehicalFilterApply.value ? kHomeController.allSelectedUsedVehicleList.length ?? 0 : kHomeController.allUsedVehicleList.length ?? 0,
                                                                                itemBuilder: (context, index) {
                                                                                  final element = usedVehicalFilterApply.value ? kHomeController.allSelectedUsedVehicleList[index] : kHomeController.allUsedVehicleList[index];
                                                                                  showLog("booleanbooleanbooleanbooleanbooleanboolean ====> ${element.wishlist}");
                                                                                  return InkWell(
                                                                                    onTap: () {
                                                                                      Get.to(() => UsedVehicleScreen(isFromWishlist: false, viewAllData: element));
                                                                                    },
                                                                                    child: gridViewContainer(
                                                                                      brand: element.brandId?.brandName ?? '',
                                                                                      onTap: () {
                                                                                        if (element.wishlist ?? false) {
                                                                                          kCommonController.removeWishlistVehicalApiCall(
                                                                                              id: element.Id ?? '',
                                                                                              callBack: () {
                                                                                                setState(() {
                                                                                                  element.wishlist = false;
                                                                                                });
                                                                                              });
                                                                                        } else {
                                                                                          kCommonController.addWishlistVehicalApiCall(
                                                                                              id: element.Id ?? '',
                                                                                              callBack: () {
                                                                                                setState(() {
                                                                                                  element.wishlist = true;
                                                                                                });
                                                                                              });
                                                                                        }
                                                                                      },
                                                                                      showFillHeart: element.wishlist ?? false,
                                                                                      context,
                                                                                      vehicalImage: element.modelCoverImage,
                                                                                      price: element.modelPrice ?? 0,
                                                                                      vehicalName: element.modelName?.modelName ?? '',
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              )
                                                                            : SizedBox(
                                                                                height: 200,
                                                                                width: double.infinity,
                                                                                child: Center(
                                                                                  child: Text(
                                                                                    AppTexts.noDataFound,
                                                                                    style: black16w500(),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                      });
                                                                }),
                                                            heightBox(
                                                                height: 100),
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  });
                                            });
                                      });
                                });
                          });
                    });
              });
        });
  }

  /*

  if (vehicalFilterApply.value)
                                      if (isUsed.value && kHomeController.allSelectedUsedVehicleList.isEmpty)
                                        SizedBox(
                                          height: 100,
                                          width: double.infinity,
                                          child: Center(
                                            child: Text(
                                              "No Data Found",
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
                                              "No Data Found",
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
                                              "No Data Found",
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
                                              "No Data Found",
                                              style: black14w400(),
                                            ),
                                          ),
                                        ),

   */

  stackAppBars({required String userName, Function()? onTap}) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 103,
          margin: const EdgeInsets.only(bottom: 20),
          decoration: const ShapeDecoration(
            gradient: LinearGradient(
              begin: Alignment(
                0.80,
                -0.11,
              ),
              end: Alignment(-0.99, 0.11),
              colors: [
                Color(0xFFEC6F25),
                Color(0xFFFFC09B),
              ],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(6),
              ),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x4712154C),
                blurRadius: 22,
                offset: Offset(0, 4),
                spreadRadius: 0,
              )
            ],
          ),
          child: Container(
            margin: const EdgeInsets.only(left: 25, right: 25, bottom: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${AppTexts.welcomeBack},',
                        style: black12w400(),
                      ),
                      Text(
                        userName,
                        style: primary20w700(),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 25.0),
                  child: InkWell(
                    onTap: () {
                      Get.to(() => const NotificationScreen());
                    },
                    child: InkWell(
                      onTap: onTap,
                      child: Image.asset(
                        Assets.imagesNotification,
                        height: 20,
                        width: 20,
                        // width: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Positioned(
        //     top: 120,
        //     left: 0,
        //     right: 0,
        //     child: Padding(
        //       padding: const EdgeInsets.symmetric(horizontal: 20.0),
        //       child: Container(
        //         height: 49,
        //         decoration: ShapeDecoration(
        //           color: Colors.white,
        //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        //           shadows: const [
        //             BoxShadow(
        //               color: Color(0x0C000000),
        //               blurRadius: 4,
        //               offset: Offset(0, 4),
        //               spreadRadius: 0,
        //             )
        //           ],
        //         ),
        //         child: GetTextField(
        //             hintText: AppTexts.search,
        //             hintStyle: black12w400().copyWith(color: AppColors.color7B6F72),
        //             filledColor: AppColors.white,
        //             textEditingController: searchController,
        //             contentPadding: const EdgeInsets.all(10),
        //             preFixIcon: const Icon(
        //               CupertinoIcons.search,
        //               color: AppColors.color7B6F72,
        //               size: 23,
        //             ),
        //             textStyle: black14w400(),
        //             outlineInputBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: Colors.white))),
        //       ),
        //     )),
      ],
    );
  }
}

Widget homeCommonGradientWithImage(
    {required String imagePath, required String name}) {
  return Container(
    height: 35,
    margin: const EdgeInsets.symmetric(horizontal: 10),
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 3,
            blurRadius: 7,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ]),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /* Image.asset(
          imagePath,
          scale: 3.5,
          color:  AppColors.color7B6F72,
        ),
        widthBox(width: 3.5),*/
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: black12w600().copyWith(color: AppColors.black),
        ),
      ],
    ),
  );
}

class ButtonModel {
  String? name;
  String? image;

  ButtonModel({required this.name, required this.image});
}
