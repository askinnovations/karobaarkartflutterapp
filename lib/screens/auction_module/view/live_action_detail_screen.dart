import 'dart:async';
import 'dart:convert';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfwebcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';
import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/main.dart';
import 'package:karobarkart/services/api_service_call.dart';
import 'package:karobarkart/utils/socket_service.dart';
import 'package:http/http.dart' as http;

import '../../../utils/utils.dart';
import '../model/auction_model.dart';
import 'live_auction_screen.dart';

class LiveAuctionDetailScreen extends StatefulWidget {
  final AuctionModelData? data;

  const LiveAuctionDetailScreen({super.key, required this.data});

  @override
  State<LiveAuctionDetailScreen> createState() =>
      _LiveAuctionDetailScreenState();
}

class _LiveAuctionDetailScreenState extends State<LiveAuctionDetailScreen> {
  RxInt pageViewIndex = 0.obs;
  static var countdownDuration1 = const Duration(minutes: 10);
  Duration duration1 = const Duration();
  Timer? timer1;
  bool countDown1 = true;
  List<String> amountList = [
    "500",
    "1000",
    "2000",
    "5000",
  ];
  RxList<String> images = <String>[].obs;

  @override
  void initState() {
    fetchDataCount();
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      if (result == ConnectivityResult.none) {
        Navigator.pop(context);
        showDialog(
          context: context,
          barrierDismissible:
              true, // Allows the dialog to be dismissed by tapping outside
          builder: (BuildContext context) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Icon(Icons.wifi_off,
                        color: AppColors.redColor, size: 60),
                    const SizedBox(height: 20),
                    Text(
                      AppTexts.connectionLost,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 24),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      AppTexts.youLostInternet,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        );
        /* showDialog(
          context: context,
          builder: (context) => Center(
            child: Container(
              height: MediaQuery.of(context).size.height * 0.15,
              width: MediaQuery.of(context).size.width * 0.9,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: AppColors.primaryBlue),
              child: Center(
                  child: Padding(
                padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05),
                child: Text(
                  AppTexts.youLostInternet,
                  style: const TextStyle(
                    color: AppColors.textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.none,
                  ),
                ),
              )),
            ),
          ),
        );*/
      } else {
        print("Callled === > ");
        SocketService.getInstance().socketConnect();
        // SocketService.getInstance().sendDataToSocket(event: "joinRoom", data: "${kAuctionController.oneActionVehicleModel.value.data?.Id}");
        // SocketService.getInstance().socketEventListener("newHighestBid", callBack: () {});
        // SocketService.getInstance().socketEventListener("bidError", callBack: () {});
        // SocketService.getInstance().socketConnect();
        /*   kAuctionController.getOneAuctionVehicalInquiryApiCall(
          id: widget.data!.Id! ?? "",
        );
        SocketService.getInstance().sendDataToSocket(event: "joinRoom", data: "${kAuctionController.oneActionVehicleModel.value.data?.Id}");
        SocketService.getInstance().socketEventListener("newHighestBid", callBack: () {});
        timeDifferentInFormat(kAuctionController.oneActionVehicleModel.value.data?.endTime ?? "${DateTime.now()}").replaceAll("-", "");
        SocketService.getInstance().socketEventListener("bidError", callBack: () {});
        kAuctionController.getOneAuctionVehicalInquiryApiCall(
          id: widget.data!.Id! ?? "",
        );*/
      }
    });
    SocketService.getInstance()
        .socketEventListener("newHighestBid", callBack: () {});
    SocketService.getInstance()
        .socketEventListener("bidError", callBack: () {});

    if (widget.data?.auctionStatus == "ongoing") {
      kAuctionController.initialAmount.value = kAuctionController
              .oneActionVehicleModel.value.data?.currentBid ??
          kAuctionController.oneActionVehicleModel.value.data?.startingBid ??
          0;
      showLog(
          "kAuctionController.initialAmount ====> ${kAuctionController.initialAmount.value}");
      showLog(
          "kAuctionController.initialAmount ====> ${kAuctionController.oneActionVehicleModel.value.data?.currentBid}");
      images.value = [
        kAuctionController
                .oneActionVehicleModel.value.data?.vehicleId?.modelCoverImage ??
            ''
      ];
      kAuctionController
          .oneActionVehicleModel.value.data?.vehicleId?.modelMultiImages
          ?.forEach((element) {
        images.add(element?.img ?? '');
      });
    } else {
      images.value = [
        kAuctionController
                .oneActionVehicleModel.value.data?.vehicleId?.modelCoverImage ??
            ''
      ];
      kAuctionController
          .oneActionVehicleModel.value.data?.vehicleId?.modelMultiImages
          ?.forEach((element) {
        images.add(element?.img ?? '');
      });
    }
    countdownDuration1 = Duration(
        hours: kAuctionController.hour.value.abs(),
        minutes: kAuctionController.min.value.abs(),
        seconds: kAuctionController.sec.value.abs());
    startTimer1();
    reset1();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: kAuctionController.oneActionVehicleModel.stream,
              builder: (context, snapshot) {
                return StreamBuilder(
                    stream: kAuctionController.showAnimation.stream,
                    builder: (context, snapshot) {
                      return StreamBuilder(
                          stream: kAuctionController.initialAmount.stream,
                          builder: (context, snapshot) {
                            return Scaffold(
                              appBar: AppBar(
                                title: Text(
                                  AppTexts.auction,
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
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 25),
                                child: StreamBuilder(
                                    stream: kAuctionController.hour.stream,
                                    builder: (context, snapshot) {
                                      return StreamBuilder(
                                          stream: kAuctionController.min.stream,
                                          builder: (context, snapshot) {
                                            return StreamBuilder(
                                                stream: kAuctionController
                                                    .sec.stream,
                                                builder: (context, snapshot) {
                                                  return Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Text(
                                                                  "${kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelYear ?? ''}",
                                                                  style:
                                                                      primary16w600()),
                                                              const Text(
                                                                  "  |  ",
                                                                  style: TextStyle(
                                                                      color: AppColors
                                                                          .colorC4C4C4)),
                                                              Text(
                                                                  kAuctionController
                                                                          .oneActionVehicleModel
                                                                          .value
                                                                          .data
                                                                          ?.vehicleId
                                                                          ?.modelName
                                                                          ?.modelName ??
                                                                      '',
                                                                  style:
                                                                      primary16w600()),
                                                            ],
                                                          ),
                                                          if (widget.data
                                                                  ?.auctionStatus ==
                                                              "ongoing")
                                                            Row(
                                                              children: [
                                                                // Image.asset(Assets.iconsEyeIcon, scale: 4),
                                                                // Text("  456", style: black12w400().copyWith(color: const Color(0xffADA4A5))),
                                                                // const Text("  |  ", style: TextStyle(color: AppColors.colorC4C4C4)),
                                                                Image.asset(
                                                                    Assets
                                                                        .iconsLive,
                                                                    color: AppColors
                                                                        .redColor,
                                                                    scale: 4),
                                                                Text(
                                                                    " ${AppTexts.live}",
                                                                    style: black14w500()
                                                                        .copyWith(
                                                                            color:
                                                                                AppColors.colorE90E00)),
                                                              ],
                                                            ),
                                                        ],
                                                      ),
                                                      // Text("Model Number", style: black14w500().copyWith(color: const Color(0xffC4C4C4))),
                                                      heightBox(height: 15),
                                                      StreamBuilder(
                                                          stream: pageViewIndex
                                                              .stream,
                                                          builder: (context,
                                                              snapshot) {
                                                            return Stack(
                                                              children: [
                                                                Container(
                                                                  height: 250,
                                                                  decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .colorF5F5F5,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              15)),
                                                                ),
                                                                SizedBox(
                                                                  height: 250,
                                                                  child: PageView
                                                                      .builder(
                                                                    itemCount:
                                                                        images
                                                                            .length,
                                                                    onPageChanged:
                                                                        (index) {
                                                                      pageViewIndex
                                                                              .value =
                                                                          index;
                                                                    },
                                                                    itemBuilder:
                                                                        (context,
                                                                            index) {
                                                                      return getNetworkImage(
                                                                          url: images[
                                                                              index],
                                                                          fit: BoxFit
                                                                              .fill) /* Image.network(images[index])*/;
                                                                    },
                                                                  ),
                                                                ),
                                                                Positioned(
                                                                  left: 0,
                                                                  right: 0,
                                                                  bottom: 5,
                                                                  child: Center(
                                                                    child:
                                                                        SizedBox(
                                                                      height: 8,
                                                                      child: ListView
                                                                          .builder(
                                                                        itemCount:
                                                                            images.length,
                                                                        shrinkWrap:
                                                                            true,
                                                                        scrollDirection:
                                                                            Axis.horizontal,
                                                                        itemBuilder:
                                                                            (context,
                                                                                index) {
                                                                          return Container(
                                                                            height:
                                                                                8,
                                                                            margin:
                                                                                const EdgeInsets.symmetric(horizontal: 1.5),
                                                                            width:
                                                                                8,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(100),
                                                                              color: pageViewIndex.value == index ? AppColors.primaryColor : const Color(0xffD9D9D9),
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
                                                      if (widget.data
                                                              ?.auctionStatus ==
                                                          "ongoing")
                                                        Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 13,
                                                                  left: 14,
                                                                  right: 11,
                                                                  bottom: 11),
                                                          decoration: BoxDecoration(
                                                              color: const Color(
                                                                  0xffF5F5F5),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          15)),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  Text(
                                                                      "${AppTexts.highestAuctionBid}  ",
                                                                      style: black12w500().copyWith(
                                                                          color:
                                                                              AppColors.color7B6F72)),
                                                                  Image.asset(
                                                                      Assets
                                                                          .iconsRupee,
                                                                      scale: 4),
                                                                  kAuctionController
                                                                          .showAnimation
                                                                          .value
                                                                      ? AnimatedTextKit(
                                                                          totalRepeatCount:
                                                                              1,
                                                                          animatedTexts: [
                                                                            FadeAnimatedText(
                                                                              '  ${formatNumber(kAuctionController.oneActionVehicleModel.value.data?.currentBid ?? 0)}',
                                                                              textStyle: black14w600().copyWith(color: AppColors.colorEC6F25),
                                                                            ),
                                                                          ],
                                                                        )
                                                                      : Text(
                                                                          " ${formatNumber(kAuctionController.oneActionVehicleModel.value.data?.currentBid ?? 0)}",
                                                                          style:
                                                                              black14w600().copyWith(color: AppColors.colorEC6F25)),
                                                                ],
                                                              ),
                                                              heightBox(
                                                                  height: 8),
                                                              Row(
                                                                children: [
                                                                  getNetworkImage(
                                                                      url: kAuctionController
                                                                              .oneActionVehicleModel
                                                                              .value
                                                                              .data
                                                                              ?.highestBidder
                                                                              ?.image ??
                                                                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR57boEvDknnZdaHNWWkujnA9Y1nkRIeqLGEg3XiDDfSamMR1WEsMIgWgECYPMF9gIRYuw&usqp=CAU",
                                                                      borderRadius:
                                                                          100,
                                                                      height:
                                                                          35,
                                                                      width:
                                                                          35),
                                                                  Text(
                                                                      "  ${kAuctionController.oneActionVehicleModel.value.data?.highestBidder?.userName ?? ''}",
                                                                      style:
                                                                          black12w500()),
                                                                  Text(" |   ",
                                                                      style: black12w500().copyWith(
                                                                          color:
                                                                              AppColors.colorC4C4C4)),
                                                                  Image.asset(
                                                                    Assets
                                                                        .iconsLocation,
                                                                    scale: 4.5,
                                                                  ),
                                                                  Text(
                                                                      "  ${kAuctionController.oneActionVehicleModel.value.data?.highestBidder?.address ?? ''}",
                                                                      style: black12w500().copyWith(
                                                                          color:
                                                                              AppColors.colorC4C4C4)),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      heightBox(height: 15),
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 14,
                                                                left: 14,
                                                                bottom: 11,
                                                                right: 14),
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              AppColors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors.grey
                                                                  .withOpacity(
                                                                      0.5),
                                                              spreadRadius: 5,
                                                              blurRadius: 7,
                                                              offset:
                                                                  const Offset(
                                                                      2, 5),
                                                            ),
                                                          ],
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            Text(
                                                              widget.data?.auctionStatus ==
                                                                      "ongoing"
                                                                  ? AppTexts
                                                                      .auctionEnds
                                                                  : AppTexts
                                                                      .auctionStart,
                                                              style:
                                                                  black12w600(),
                                                            ),
                                                            heightBox(
                                                                height: 8),
                                                            buildTime1(),
                                                            heightBox(
                                                                height: 5),
                                                            /*SizedBox(
                                                          width: 150,
                                                          child: Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                            children: [
                                                              Text("HH",style: black12w400(),),
                                                              Text("MM",style: black12w400(),),
                                                              Text("SS",style: black12w400(),),

                                                            ],
                                                          ),
                                                        )*/
                                                          ],
                                                        ),
                                                      ),
                                                      heightBox(height: 15),
                                                      vehicleDetailsContainer(),
                                                      heightBox(height: 15),
                                                      if (widget.data
                                                              ?.auctionStatus ==
                                                          "ongoing")
                                                        auctionDetailsContainer()
                                                      else
                                                        vehicleExtraDetailsContainer(),
                                                      heightBox(height: 18),
                                                      if (kAuctionController
                                                              .oneActionVehicleModel
                                                              .value
                                                              .data
                                                              ?.vehicleId
                                                              ?.description
                                                              ?.isNotEmpty ??
                                                          false)
                                                        Text(
                                                          kAuctionController
                                                                  .oneActionVehicleModel
                                                                  .value
                                                                  .data
                                                                  ?.vehicleId
                                                                  ?.description ??
                                                              '',
                                                          style: black12w400(),
                                                        ),
                                                      heightBox(height: 18),
                                                      if (widget.data
                                                              ?.auctionStatus ==
                                                          "ongoing")
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            InkWell(
                                                              onTap: () {
                                                                print(
                                                                    "current bid : <><><><><><>${kAuctionController.oneActionVehicleModel.value.data?.currentBid}");
                                                                openBottomSheet();
                                                              },
                                                              child: Container(
                                                                width:
                                                                    Get.width *
                                                                        0.37,
                                                                height: 35,
                                                                decoration:
                                                                    ShapeDecoration(
                                                                  gradient:
                                                                      const LinearGradient(
                                                                    begin: Alignment(
                                                                        -0.99,
                                                                        0.13),
                                                                    end: Alignment(
                                                                        0.99,
                                                                        -0.13),
                                                                    colors: [
                                                                      Color(
                                                                          0xFFFFC09B),
                                                                      Color(
                                                                          0xFFEC6F25)
                                                                    ],
                                                                  ),
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            100),
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child: Text(
                                                                    AppTexts
                                                                        .placeYourBid,
                                                                    style:
                                                                        white14w500(),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            InkWell(
                                                              onTap: () {
                                                                Get.to(
                                                                  () =>
                                                                      LiveAuctionScreen(
                                                                    data: kAuctionController
                                                                        .oneActionVehicleModel
                                                                        .value
                                                                        .data,
                                                                  ),
                                                                );
                                                              },
                                                              child: Container(
                                                                width:
                                                                    Get.width *
                                                                        0.43,
                                                                height: 35,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: AppColors
                                                                      .colorF5F5F5,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              100),
                                                                ),
                                                                child: Center(
                                                                  child: Text(
                                                                    AppTexts
                                                                        .watchLiveAuction,
                                                                    style:
                                                                        black14w500(),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      const SizedBox(
                                                        height: 20,
                                                      ),
                                                    ],
                                                  );
                                                });
                                          });
                                    }),
                              ),
                            );
                          });
                    });
              });
        });
  }

  popUp() {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      surfaceTintColor: Colors.transparent,
      backgroundColor: AppColors.white,
      title: Image.asset(
        Assets.iconsRightIcon,
        scale: 4,
      ),
    );
  }

  Widget vehicleDetailsContainer() {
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
            "${AppTexts.vehicleDetails}:",
            style: black12w500().copyWith(color: AppColors.color7B6F72),
          ),
          heightBox(height: 15),
          Row(
            children: [
              const Icon(
                CupertinoIcons.star,
                size: 14,
                color: AppColors.color7B6F72,
              ),
              Text(
                "  ${AppTexts.qualityScore}:  ",
                style: black12w400(),
              ),
              Text(
                "8.5",
                style: black14w400().copyWith(color: AppColors.greenColor),
              ),
              Text(
                " / 10 ",
                style: black14w400(),
              ),
            ],
          ),
          heightBox(height: 13),
          imageRow(
              imageName: Assets.iconsLocation,
              title: AppTexts.location,
              subTitle: kAuctionController.oneActionVehicleModel.value.data
                      ?.vehicleId?.modelLocation ??
                  '',
              scale: 5),
          heightBox(height: 13),
          imageRow(
              imageName: Assets.iconsTrucIcon,
              title: AppTexts.kmsDriven,
              subTitle:
                  "${formatNumber(kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.kmsDriven ?? 0)} Kms",
              scale: 3),
        ],
      ),
    );
  }

  Widget auctionDetailsContainer() {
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
            "${AppTexts.auctionDetails}:",
            style: black12w500().copyWith(color: AppColors.color7B6F72),
          ),
          heightBox(height: 15),
          simpleRow(
              title: AppTexts.openingBid,
              subTitle: formatNumber(kAuctionController
                      .oneActionVehicleModel.value.data?.startingBid ??
                  0)),
          heightBox(height: 13),
          simpleRow(
              title: AppTexts.estimatePrice,
              subTitle: formatNumber(kAuctionController.oneActionVehicleModel
                      .value.data?.vehicleId?.modelPrice ??
                  0)),
          heightBox(height: 13),
          simpleRow(
              title: AppTexts.bidsPlaced,
              subTitle:
                  "${kAuctionController.oneActionVehicleModel.value.data?.totalBids ?? 0}"),
        ],
      ),
    );
  }

  Widget vehicleExtraDetailsContainer() {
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
            "${AppTexts.vehicleExtraDetails}:",
            style: black12w500().copyWith(color: AppColors.color7B6F72),
          ),
          heightBox(height: 15),
          simpleRow(
              title: AppTexts.mileage,
              subTitle:
                  "${kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.mileage ?? 0}"),
          heightBox(height: 13),
          simpleRow(
              title: AppTexts.fuelType,
              subTitle:
                  "${kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.fuelType ?? 0}"),
          heightBox(height: 13),
          simpleRow(
              title: AppTexts.tyreHealth,
              subTitle:
                  "${kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.tyreCondition ?? 0}"),
          heightBox(height: 13),
          simpleRow(
              title: AppTexts.loadingCapacity,
              subTitle:
                  "${kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.loadingCapacity ?? 0}"),
        ],
      ),
    );
  }

  imageRow(
      {required String imageName,
      required String title,
      required String subTitle,
      double? scale}) {
    return Row(
      children: [
        Image.asset(
          imageName,
          scale: scale,
        ),
        Text(
          "   $title: ",
          style: black12w400().copyWith(fontSize: 11.5),
        ),
        Text(
          " $subTitle ",
          style: black14w400().copyWith(fontSize: 11.5),
        ),
      ],
    );
  }

  simpleRow({
    required String title,
    required String subTitle,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$title:  ",
          style: black12w400().copyWith(fontSize: 11.5),
        ),
        Text(
          subTitle,
          style: black14w400().copyWith(fontSize: 11.5),
        ),
      ],
    );
  }

  void reset1() {
    if (countDown1) {
      setState(() => duration1 = countdownDuration1);
    } else {
      setState(() => duration1 = const Duration());
    }
  }

  void startTimer1() {
    timer1 = Timer.periodic(const Duration(seconds: 1), (_) => addTime1());
  }

  void addTime1() {
    const addSeconds = 1;
    setState(() {
      final seconds = duration1.inSeconds - addSeconds;
      if (seconds < 0) {
        timer1?.cancel();
      } else {
        duration1 = Duration(seconds: seconds);
        kAuctionController.hour.value = duration1.inHours;
        kAuctionController.min.value = duration1.inMinutes % 60;
        kAuctionController.sec.value = duration1.inSeconds % 60;
      }
    });
  }

  Widget buildTime1() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    // print("Hours ::::: ${twoDigits(duration1.inHours)}");
    // print("Minutes ::::: ${twoDigits(duration1.inMinutes.remainder(60))}");
    // print("Second ::::: ${twoDigits(duration1.inSeconds.remainder(60))}");
    final hours = twoDigits(duration1.inHours);
    final minutes = twoDigits(duration1.inMinutes.remainder(60));
    final seconds = twoDigits(duration1.inSeconds.remainder(60));
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Column(
        children: [
          buildTimeCard(time: hours, header: 'HOURS'),
          heightBox(height: 4),
          Text(
            "HH",
            style: black12w400(),
          ),
        ],
      ),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 18.0),
            child: Text(
              " : ",
              style: TextStyle(color: AppColors.colorE90E00),
            ),
          ),
        ],
      ),
      Column(
        children: [
          buildTimeCard(time: minutes, header: 'MINUTES'),
          heightBox(height: 4),
          Text(
            "MM",
            style: black12w400(),
          ),
        ],
      ),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 18.0),
            child: Text(
              " : ",
              style: TextStyle(color: AppColors.colorE90E00),
            ),
          ),
        ],
      ),
      Column(
        children: [
          buildTimeCard(time: seconds, header: 'SECONDS'),
          heightBox(height: 4),
          Text(
            "SS",
            style: black12w400(),
          ),
        ],
      ),
    ]);
  }

  Future<void> handlePlaceBid(BuildContext context) async {
    print(
        "This is the id and payment status ${kAuthController.userData.value.Id} ${kAuthController.userData.value.isPaid}");

    var headers = await getHeaders();
    var requestBody = {
      "user_id": kAuthController.userData.value.Id,
    };

    try {
      final response = await sendRequest(
        url: 'https://api.karobaarkart.com/auction/auctions-entry-Payment',
        method: 'GET',
        headers: headers,
        body: requestBody,
      );

      if (response != null && response.statusCode == 200) {
        final data = jsonDecode(await response.stream.bytesToString());
        print("Response data: $data");

        final orderId = data['data']['order_id'];
        final sessionId = data['data']['payment_session_id'];

        await initiatePayment(orderId, sessionId, headers, context);
      } else {
        print('Failed with reason: ${response?.reasonPhrase}');
      }
    } catch (e) {
      print("Error during API call: $e");
    }
  }

  Future<Map<String, String>> getHeaders() async {
    return {
      'Content-Type': 'application/json',
      'Authorization':
          "Bearer ${getPreference.read(PrefConstants.loginToken) ?? ""}",
    };
  }

  Future<http.StreamedResponse?> sendRequest({
    required String url,
    required String method,
    required Map<String, String> headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      var request = http.Request(method, Uri.parse(url));
      if (body != null) {
        request.body = json.encode(body);
      }
      request.headers.addAll(headers);
      return await request.send();
    } catch (e) {
      print("Error sending request: $e");
      return null;
    }
  }

  Future<void> initiatePayment(
    String orderId,
    String sessionId,
    Map<String, String> headers,
    BuildContext context,
  ) async {
    var session = CFSessionBuilder()
        .setEnvironment(
            CFEnvironment.SANDBOX) // Use CFEnvironment.PRODUCTION for live
        .setOrderId(orderId)
        .setPaymentSessionId(sessionId)
        .build();

    var cfWebCheckout =
        CFWebCheckoutPaymentBuilder().setSession(session).build();
    var cfPaymentGateway = CFPaymentGatewayService();

    cfPaymentGateway.setCallback(
      (successfulOrderId) async {
        await verifyPayment(successfulOrderId, headers);

        // Navigator.pop(context);

        //   openBottomSheet1();
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Token bought successfully!', // Message text
              style: TextStyle(
                  color: Colors.white), // Customize the text style if needed
            ),
            backgroundColor: Colors.green, // Set a success background color
            behavior:
                SnackBarBehavior.floating, // Make it float above the bottom
            duration: Duration(
                seconds: 3), // Control how long the SnackBar is displayed
            action: SnackBarAction(
              label: 'Undo', // Optional action
              textColor: Colors.white,
              onPressed: () {
                // Handle undo action if applicable
                print('Undo action triggered');
              },
            ),
          ),
        );
        // await showSuccessDialog(context);
      },
      (error, failedOrderId) {
        print(
            "Payment failed: ${error.getMessage()}, Order ID: $failedOrderId");
      },
    );

    cfPaymentGateway.doPayment(cfWebCheckout);
  }

  Future<void> verifyPayment(
      String orderId, Map<String, String> headers) async {
    try {
      final response = await sendRequest(
        url:
            'https://api.karobaarkart.com/auction/auctions-entry-Payment-verify?order_id=$orderId',
        method: 'POST',
        headers: headers,
      );

      if (response != null && response.statusCode == 200) {
        final data = jsonDecode(await response.stream.bytesToString());
        print('Payment verification successful: $data');
      } else {
        print('Failed to verify payment: ${response?.reasonPhrase}');
      }
    } catch (e) {
      print("Error during payment verification: $e");
    }
  }

  // Future<void> showSuccessDialog(BuildContext context) async {
  //   await showDialog(
  //     context: context,
  //     builder: (context) {
  //       return Center(
  //         child: Container(
  //           width: 200.0,
  //           height: 120.0,
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(15),
  //             color: Colors.white,
  //           ),
  //           child: Column(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             crossAxisAlignment: CrossAxisAlignment.center,
  //             children: [
  //               Image.asset(
  //                 Assets.iconsRightIcon,
  //                 scale: 4,
  //               ),
  //               Text(
  //                 AppTexts.bidPlaced,
  //                 style: black15w500(),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  void fetchData() async {
    final url = Uri.parse(
      'https://api.karobaarkart.com/auction/auctions_orderuseuser?auctionId=${kAuctionController.oneActionVehicleModel.value.data?.Id ?? ''}&user_id=${kAuthController.userData.value.Id}',
    );

    final headers = {
      'Authorization':
          'Bearer ${getPreference.read(PrefConstants.loginToken) ?? ""}',
      'Content-Type': 'application/json',
    };

    final response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      print('Response: ${response.body}');
      kAuctionController.placeABidAuctionVehicalInquiryApiCall(
        id: kAuctionController.oneActionVehicleModel.value.data?.Id ?? '',
        params: {
          "currentBid": kAuctionController.initialAmount.value,
        },
      );

      // Show success dialog after placing a bid
      await Future.delayed(const Duration(seconds: 3), () {
        return showDialog(
          context: context,
          builder: (context) {
            return Center(
              child: Container(
                width: 200.0,
                height: 120.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/icons/right_icon.png',
                      scale: 4,
                    ),
                    Text(
                      'Bid Placed Successfully!',
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      });
    } else {
      openBottomSheet1();

      print('Error: ${response.statusCode}');
      print('Reason: ${response.reasonPhrase}');
    }
  }

  Future<void> checkApiResponseAndPerformAction(BuildContext context) async {
    // Your token from preferences
    final token =
        "Bearer ${getPreference.read(PrefConstants.loginToken) ?? ""}";

    // Authorization headers for API request
    var headers = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJfaWQiOiI2NzQ5NTZmNmQ4ZDhiNDlkMGVhNjQ1MmIiLCJ1c2VyTmFtZSI6InRmZyIsInBob25lTnVtYmVyIjoiODk0NTc4ODU2OCIsImVtYWlsIjoidGdoaEBoai5jb20iLCJ1c2VyVHlwZSI6InVzZXIiLCJpc1BhaWQiOmZhbHNlLCJmY21fdG9rZW4iOiJmc2VCWGdGVFFweXdONUV1aEtXQW9QOkFQQTkxYkVCY3A5dnMwNlFDYXJ0bWlMTTZrWERFMUEzem9XQlBpWUt0bmtQVmgySnFQc1FrVDlxTWhmZktGdnZDZktETVF4XzJuWXk5RE9HazJTVXU4aExMTUhVWHg3VFJWX1pXanVUU0JvellnaDl2WVRxX0V3IiwiaXNBcHByb3ZlZCI6dHJ1ZSwiaWF0IjoxNzMyODU5NjQyLCJleHAiOjE3MzU0NTE2NDJ9.0FCL-eZG9hZjW2fb93RLqC9tzbM58kyXtGeqQiFdcpQ',
    };

    // Request URL
    var request = http.Request(
      'GET',
      Uri.parse(
          'http://api.karobaarkart.com/auction/auctions-orderUseUser?auctionId=6747ff26ea5f491f623713e2&user_id=674956f6d8d8b49d0ea6452b'),
    );
    print('Token: ${headers['Authorization']}');

    // Adding headers to the request
    request.headers.addAll(headers);

    try {
      // Sending the request
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        // If the request is successful, parse the response body
        String responseBody = await response.stream.bytesToString();
        var jsonResponse = jsonDecode(responseBody);

        // Check the success key in the response
        if (jsonResponse['success'] == true) {
          // Execute action for successful response
          kAuctionController.placeABidAuctionVehicalInquiryApiCall(
            id: kAuctionController.oneActionVehicleModel.value.data?.Id ?? '',
            params: {
              "currentBid": kAuctionController.initialAmount.value,
            },
          );

          // Show success dialog after placing a bid
          await Future.delayed(const Duration(seconds: 3), () {
            return showDialog(
              context: context,
              builder: (context) {
                return Center(
                  child: Container(
                    width: 200.0,
                    height: 120.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/right_icon.png',
                          scale: 4,
                        ),
                        Text(
                          'Bid Placed Successfully!',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          });
        } else {
          // If success is false, execute the else condition
          openBottomSheet1();
        }
      } else {
        // If status code is not 200, print the error message
        String responseBody = await response.stream.bytesToString();
        print('Error: ${response.reasonPhrase}, Response Body: $responseBody');
        print('Error: ${response.reasonPhrase}');
      }
    } catch (e) {
      // Handle any error during the API call
      print('Error occurred: $e');
    }
  }

  openBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparentColor,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StreamBuilder(
            stream: kAuctionController.oneActionVehicleModel.stream,
            builder: (context, snapshot) {
              return StatefulBuilder(
                builder: (context, sets) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 25),
                    padding: const EdgeInsets.symmetric(horizontal: 13),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16)),
                    ),
                    height: MediaQuery.of(context).size.height * 0.55,
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppTexts.placeYourBid,
                              style: black14w500(),
                            ),
                            // Row(
                            //   children: [
                            //     Image.asset(
                            //       Assets.iconsTime,
                            //       scale: 3,
                            //     ),
                            //     Text(
                            //       "  ${AppTexts.timeLeft}:",
                            //       style: black14w500().copyWith(color: AppColors.color7B6F72, fontSize: 12),
                            //     ),
                            //     Text(
                            //       " 14: 19: 50",
                            //       style: black14w500().copyWith(color: AppColors.colorE90E00, fontSize: 12),
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                        heightBox(height: 25),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                  color: AppColors.color7B6F72, width: 1.5)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    AppTexts.startingPrice,
                                    style: black12w400()
                                        .copyWith(color: AppColors.color7B6F72),
                                  ),
                                  heightBox(),
                                  Row(
                                    children: [
                                      Image.asset(
                                        Assets.iconsRupee,
                                        scale: 3,
                                        color: Colors.black,
                                      ),
                                      Text(
                                        " ${formatNumber(kAuctionController.oneActionVehicleModel.value.data?.startingBid ?? 0)}",
                                        style: black14w600(),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 50,
                                width: 2,
                                child: VerticalDivider(
                                  color: AppColors.colorC4C4C4,
                                ),
                              ),
                              Column(
                                children: [
                                  Text(
                                    AppTexts.latestBid,
                                    style: black12w400()
                                        .copyWith(color: AppColors.color7B6F72),
                                  ),
                                  heightBox(),
                                  Row(
                                    children: [
                                      Image.asset(
                                        Assets.iconsRupee,
                                        scale: 3,
                                      ),
                                      Text(
                                        " ${formatNumber(kAuctionController.oneActionVehicleModel.value.data?.currentBid ?? kAuctionController.oneActionVehicleModel.value.data?.startingBid ?? 0)}",
                                        style: black14w600().copyWith(
                                            color: AppColors.colorEC6F25),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        heightBox(height: 25),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                if ((kAuctionController.oneActionVehicleModel
                                            .value.data?.currentBid ??
                                        kAuctionController.oneActionVehicleModel
                                            .value.data?.startingBid ??
                                        0) <
                                    kAuctionController.initialAmount.value) {
                                  kAuctionController.initialAmount.value =
                                      kAuctionController.initialAmount.value -
                                          500;
                                } else {
                                  showSnackBar(
                                      title: "Failed",
                                      message:
                                          "You Are Not Able Choice Bidding Price Less than Highest Bidding Price.");
                                }
                              },
                              child: Container(
                                height: 35,
                                width: 40,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border:
                                        Border.all(color: AppColors.redColor)),
                                child: const Icon(
                                  Icons.remove,
                                  color: AppColors.redColor,
                                ),
                              ),
                            ),
                            StreamBuilder(
                                stream: kAuctionController.initialAmount.stream,
                                builder: (context, snapshot) {
                                  print(kAuctionController.initialAmount);

                                  return Row(
                                    children: [
                                      Image.asset(
                                        Assets.iconsRupee,
                                        scale: 3,
                                        color: AppColors.black,
                                      ),
                                      Text(
                                        " ${formatNumber(kAuctionController.initialAmount.value)}",
                                        // " ${formatNumber(kAuctionController.oneActionVehicleModel.value.data?.currentBid ?? kAuctionController.oneActionVehicleModel.value.data?.startingBid ?? 0)}",
                                        style: black18w600(),
                                      ),
                                    ],
                                  );
                                }),
                            InkWell(
                              onTap: () {
                                kAuctionController.initialAmount.value =
                                    kAuctionController.initialAmount.value +
                                        500;
                              },
                              child: Container(
                                height: 35,
                                width: 40,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                        color: AppColors.greenColor)),
                                child: const Icon(
                                  Icons.add,
                                  color: AppColors.greenColor,
                                ),
                              ),
                            )
                          ],
                        ),
                        heightBox(height: 15),
                        SizedBox(
                          height: 32,
                          child: ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: amountList.length,
                            itemBuilder: (context, index) {
                              return Container(
                                margin: const EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                      color: AppColors.color7B6F72, width: 1),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 15),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: InkWell(
                                    onTap: () {
                                      kAuctionController.initialAmount.value =
                                          kAuctionController
                                                  .initialAmount.value +
                                              int.parse(amountList[index]);
                                      sets(() {});
                                      // showLog("controller ===> ${bidController.text}");
                                    },
                                    child: Text(
                                      "+ ${amountList[index]}",
                                      style: black14w400().copyWith(
                                          color: AppColors.color7B6F72),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        heightBox(height: 20),
                        InkWell(
                          onTap: () async {
                            Get.back();
                            if ((kAuctionController.initialAmount.value) >
                                (kAuctionController.oneActionVehicleModel.value
                                        .data!.currentBid ??
                                    kAuctionController.oneActionVehicleModel
                                        .value.data!.startingBid ??
                                    0)) {
                              if (kAuthController.userData.value.isPaid ==
                                  true) {
                                kAuctionController
                                    .placeABidAuctionVehicalInquiryApiCall(
                                        id: kAuctionController
                                                .oneActionVehicleModel
                                                .value
                                                .data
                                                ?.Id ??
                                            '',
                                        params: {
                                      "currentBid": kAuctionController
                                          .initialAmount.value,
                                    });
                                Future.delayed(const Duration(seconds: 3), () {
                                  return showDialog(
                                    context: context,
                                    builder: (context) {
                                      return Center(
                                        child: Container(
                                          width: 200.0,
                                          height: 120.0,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                Assets.iconsRightIcon,
                                                scale: 4,
                                              ),
                                              Text(
                                                AppTexts.bidPlaced,
                                                style: black15w500(),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                });
                              } else {
                                fetchData();

                                //await checkApiResponseAndPerformAction(context);
                                //fetchData();
                              }
                            } else {
                              showSnackBar(
                                  title: ApiConfig.error,
                                  message:
                                      "bid must be highest than the current highest bid");
                            }
                          },
                          child: gradientRoundedContainer(
                              title: AppTexts.placeYourBid,
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                              ),
                              height: 38,
                              width: double.infinity,
                              style: white14w500()),
                        ),
                        heightBox(),
                        InkWell(
                          onTap: () {
                            //  fetchData();
                            Get.to(() => LiveAuctionScreen(
                                  data: kAuctionController
                                      .oneActionVehicleModel.value.data,
                                ));
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                            ),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: AppColors.colorF5F5F5,
                            ),
                            child: Center(
                              child: Text(
                                AppTexts.watchLiveAuction,
                                style: black14w500(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            });
      },
    );
  }

  Future<int> fetchDataCount() async {
    const url = 'https://api.karobaarkart.com/auction/user-all-Order';
    final token =
        "Bearer ${getPreference.read(PrefConstants.loginToken) ?? ""}";

    final headers = {'Authorization': token};
    final response = await http.get(
        Uri.parse('$url?user_id=${kAuthController.userData.value.Id}'),
        headers: headers);
    print("user id - ${kAuthController.userData.value.Id}");

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (jsonData['success'] == true && jsonData['data'] is List) {
        return jsonData['data'].length;
      }
    }
    return 0; // Return 0 in case of failure
  }

  var useAuctionOrderId;
  openBottomSheet1() async {
    if (!mounted) return;

    // Show a loading indicator while fetching data
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    // Fetch the token count
    final count = await fetchDataCount();
    if (!mounted) return;

    // Close the loading indicator
    Navigator.pop(context);

    // Show the modal bottom sheet with the fetched count
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparentColor,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      isScrollControlled: true,
      builder: (BuildContext context) {
        // Creating a stateful widget to update the token count on UI after payment
        return StatefulBuilder(
          builder: (context, setState) {
            // Maintain a variable to update the count in the bottom sheet after payment
            int currentCount = count;

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              padding: const EdgeInsets.symmetric(horizontal: 13),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              height: MediaQuery.of(context).size.height * 0.4,
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Container(
                    height: 4,
                    width: 100,
                    decoration: BoxDecoration(
                      color: AppColors.colorC4C4C4,
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Image.asset(
                    Assets.imagesSubtract,
                    scale: 5, // Reduced size
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Token",
                        style: primary16w500(),
                      ),
                      Text(
                        "$currentCount", // Dynamically replace the count here
                        style: black16w500().copyWith(
                          color: AppColors.colorEC6F25,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: () async {
                      // Show a loading indicator while processing
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                      );

                      try {
                        // Fetch the data count and get the first `useauctionorder_id`
                        final count = await fetchDataCount();
                        if (count > 0) {
                          const url =
                              'https://api.karobaarkart.com/auction/user-all-Order';
                          final token =
                              "Bearer ${getPreference.read(PrefConstants.loginToken) ?? ""}";
                          final headers = {'Authorization': token};

                          // Fetch the first auction order
                          final response = await http.get(
                            Uri.parse(
                                '$url?user_id=${kAuthController.userData.value.Id}'),
                            headers: headers,
                          );

                          if (response.statusCode == 200) {
                            final jsonData = jsonDecode(response.body);
                            if (jsonData['success'] == true &&
                                jsonData['data'] is List) {
                              useAuctionOrderId =
                                  jsonData['data'][0]['useauctionorder_id'];

                              // Use the first `useauctionorder_id` in the second API
                              const updateUrl =
                                  'https://api.karobaarkart.com/auction/auctions-order-Use-Update-status';
                              final updateUri = Uri.parse(
                                  '$updateUrl?auctionId=${kAuctionController.oneActionVehicleModel.value.data?.Id}&user_id=${kAuthController.userData.value.Id}&order_id=$useAuctionOrderId');

                              final updateResponse = await http.post(
                                updateUri,
                                headers: headers,
                              );

                              Navigator.pop(
                                  context); // Close the loading dialog

                              if (updateResponse.statusCode == 201) {
                                final updateJson =
                                    jsonDecode(updateResponse.body);
                                if (updateJson['success'] == true) {
                                  print("token used successfully");
                                  kAuctionController
                                      .placeABidAuctionVehicalInquiryApiCall(
                                          id: kAuctionController
                                                  .oneActionVehicleModel
                                                  .value
                                                  .data
                                                  ?.Id ??
                                              '',
                                          params: {
                                        "currentBid": kAuctionController
                                            .initialAmount.value,
                                      });
                                  Future.delayed(const Duration(seconds: 3),
                                      () {
                                    return showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Center(
                                          child: Container(
                                            width: 200.0,
                                            height: 120.0,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              color: Colors.white,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  Assets.iconsRightIcon,
                                                  scale: 4,
                                                ),
                                                Text(
                                                  AppTexts.bidPlaced,
                                                  style: black15w500(),
                                                )
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  });
                                  Navigator.pop(context);

                                  //   openBottomSheet1();
                                  //   Get.back();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Token Used successfully!', // Message text
                                        style: TextStyle(
                                            color: Colors
                                                .white), // Customize the text style if needed
                                      ),
                                      backgroundColor: Colors
                                          .green, // Set a success background color
                                      behavior: SnackBarBehavior
                                          .floating, // Make it float above the bottom
                                      duration: Duration(
                                          seconds:
                                              3), // Control how long the SnackBar is displayed
                                    ),
                                  );
                                } else {
                                  throw Exception(updateJson['message'] ??
                                      'Failed to update status.');
                                }
                              } else {
                                throw Exception(
                                    'Failed to update token status.');
                              }
                            } else {
                              throw Exception('Invalid response');
                            }
                          } else {
                            throw Exception('Failed to fetch orders.');
                          }
                        } else {
                          Navigator.pop(context); // Close the loading dialog
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('No tokens available to use.')),
                          );
                        }
                      } catch (e) {
                        Navigator.pop(context); // Close the loading dialog
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error: ${e.toString()}')),
                        );
                      }
                    },
                    child: gradientRoundedContainer(
                      title: "Use Token",
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      height: 38,
                      width: double.infinity,
                      style: white14w500(),
                    ),
                  ),
                  const SizedBox(height: 15),
                  InkWell(
                    onTap: () async {
                      // Handle Buy Token functionality
                      await handlePlaceBid(context); // Existing functionality
                    },
                    child: gradientRoundedContainer(
                      title: "Buy Token",
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      height: 38,
                      width: double.infinity,
                      style: white14w500(),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
