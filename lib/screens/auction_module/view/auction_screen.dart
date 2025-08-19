import 'dart:async';

import 'package:flutter_countdown_timer/current_remaining_time.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';
import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/utils/socket_service.dart';

import '../../../utils/utils.dart';
import 'auction_detail_screen.dart';
import 'live_action_detail_screen.dart';

class AuctionScreen extends StatefulWidget {
  const AuctionScreen({super.key});

  @override
  State<AuctionScreen> createState() => _AuctionScreenState();
}

class _AuctionScreenState extends State<AuctionScreen> {
  static var countdownDuration1 = const Duration(minutes: 10);
  Duration duration1 = const Duration();
  Timer? timer1;
  bool countDown1 = true;
  Map<String, Duration> timerMap = {};

/*int mints1;
    int secs1;

    mints1 = int.parse("00");
    secs1 = int.parse("00");
    countdownDuration1 = Duration(minutes: mints1, seconds: secs1);
    startTimer1();
    reset1();*/

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                AppTexts.auction,
                style: primary14w600(),
              ),
              automaticallyImplyLeading: false,
              // actions: [
              //   Padding(
              //     padding: const EdgeInsets.only(right: 18.0),
              //     child: Row(
              //       children: [
              //         // const Icon(
              //         //   CupertinoIcons.search,
              //         //   color: Colors.black,
              //         // ),
              //         // widthBox(width: 15),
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
            body: StreamBuilder(
                stream: kAuctionController.isLive.stream,
                builder: (context, snapshot) {
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              kAuctionController.isLive.value = true;
                              kAuctionController.getAllAuctionVehicalInquiryApiCall(showLoader: false);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: kAuctionController.isLive.value == true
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
                                    Assets.iconsLive,
                                    scale: 3.5,
                                    color: kAuctionController.isLive.value == true ? Colors.white : AppColors.black,
                                  ),
                                  widthBox(width: 3.5),
                                  Text(
                                    ' ${AppTexts.live}',
                                    style: black14w500().copyWith(color: kAuctionController.isLive.value == true ? Colors.white : AppColors.black),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          widthBox(width: 20),
                          InkWell(
                            onTap: () {
                              kAuctionController.isLive.value = false;
                              kAuctionController.getAllAuctionVehicalInquiryApiCall(showLoader: false);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: kAuctionController.isLive.value == false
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
                                    Assets.iconsUpcoming,
                                    scale: 3.5,
                                    color: kAuctionController.isLive.value == false ? Colors.white : AppColors.black,
                                  ),
                                  widthBox(width: 3.5),
                                  Text(
                                    '  ${AppTexts.upcoming}',
                                    style: black14w500().copyWith(color: kAuctionController.isLive.value == false ? Colors.white : AppColors.black),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      heightBox(height: 20),
                      Expanded(
                        child: StreamBuilder(
                            stream: kAuctionController.isLive.value ? kAuctionController.allLiveActionVehicleList.stream : kAuctionController.allUpcomingActionVehicleList.stream,
                            builder: (context, snapshot) {
                              return (kAuctionController.isLive.value && kAuctionController.allLiveActionVehicleList.isEmpty)
                                  ? Center(
                                      child: Text(
                                        AppTexts.noLiveAuctionFound,
                                        style: black14w500().copyWith(color: AppColors.black),
                                      ),
                                    )
                                  : (!kAuctionController.isLive.value && kAuctionController.allUpcomingActionVehicleList.isEmpty)
                                      ? Center(
                                          child: Text(
                                            AppTexts.noUpcomingAuctionFound,
                                            style: black14w500().copyWith(color: AppColors.black),
                                          ),
                                        )
                                      : ListView.builder(
                                          itemCount: kAuctionController.isLive.value
                                              ? kAuctionController.allLiveActionVehicleList.length
                                              : kAuctionController.allUpcomingActionVehicleList.length,
                                          padding: const EdgeInsets.only(left: 25, right: 25),
                                          shrinkWrap: true,
                                          physics: const BouncingScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            final element = kAuctionController.isLive.value
                                                ? kAuctionController.allLiveActionVehicleList[index]
                                                : kAuctionController.allUpcomingActionVehicleList[index];
                                            String timediff = timeDifferentInFormat(
                                                    kAuctionController.isLive.value ? element.endTime ?? "${DateTime.now()}" : element.startTime ?? "${DateTime.now()}")
                                                .replaceAll("-", "");
                                            RxList<String> images = <String>[].obs;
                                            images.value = [element.vehicleId?.modelCoverImage ?? ''];
                                            element.vehicleId?.modelMultiImages?.forEach((element) {
                                              images.add(element?.img ?? '');
                                            });
                                            timerMap[element.Id!] = Duration(
                                                hours: int.parse(timediff.split(":").first),
                                                minutes: int.parse(timediff.split(":")[1]),
                                                seconds: int.parse(timediff.split(":").last));
                                            // int second = timerMap[element.Id]!.inSeconds % 60;
                                            // print("Secondssssssssss ========= > ${timerMap[element.Id]!.inSeconds}");
                                            // print("Secondssssssssss ========= > $second");
                                            // String twoDigits(int n) => n.toString().padLeft(2, '0');
                                            // countdownDuration1 = Duration(minutes: int.parse(source), seconds: secs1);
                                            // final minutes = twoDigits(duration1.inMinutes.remainder(60));
                                            // final seconds = twoDigits(duration1.inSeconds.remainder(60));
                                            return Padding(
                                              padding: const EdgeInsets.only(bottom: 10),
                                              child: InkWell(
                                                  onTap: () {
                                                    print(element.Id);
                                                    kAuctionController.getOneAuctionVehicalInquiryApiCall(
                                                      id: element.Id ?? '',
                                                      showLoader: true,
                                                      callBack: () {
                                                        SocketService.getInstance()
                                                            .sendDataToSocket(event: "joinRoom", data: "${kAuctionController.oneActionVehicleModel.value.data?.Id}");
                                                        timediff = timeDifferentInFormat(kAuctionController.isLive.value
                                                                ? kAuctionController.oneActionVehicleModel.value.data?.endTime ?? "${DateTime.now()}"
                                                                : kAuctionController.oneActionVehicleModel.value.data?.startTime ?? "${DateTime.now()}")
                                                            .replaceAll("-", "");
                                                        Get.to(() => kAuctionController.isLive.value ? LiveAuctionDetailScreen(data: element) : AuctionDetailScreen(data: element));
                                                      },
                                                    );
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
                                                                    element.vehicleId?.modelName?.modelName ?? "",
                                                                    style: primary16w600(),
                                                                  ),
                                                                  Text(
                                                                    element.vehicleId?.brandId?.brandName ?? "",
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
                                                              Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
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
                                                                    scale: 25,
                                                                  ),
                                                                  heightBox(height: 8),
                                                                  infoRow(
                                                                    title: "${formatNumber(element.vehicleId?.kmsDriven ?? 0)} Kms",
                                                                    imageName: Assets.iconsTrucIcon,
                                                                    color: AppColors.color7B6F72,
                                                                    scale: 3,
                                                                  ),
                                                                  heightBox(height: 8),
                                                                  infoRow(
                                                                    title: "${element.vehicleId?.fuelType}",
                                                                    imageName: Assets.iconsFuel,
                                                                    color: AppColors.color7B6F72,
                                                                    scale: 25,
                                                                  ),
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
                                                                          // image: DecorationImage(
                                                                          //   image: NetworkImage(images[index]),
                                                                          // ),
                                                                        ),
                                                                        child: getNetworkImage(url: images[index], fit: BoxFit.fill),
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
                                                                    (kAuctionController.isLive.value ?? false) ? AppTexts.currentBiddingPrice : AppTexts.biddingStartPrice,
                                                                    // AppTexts.biddingStartPrice,
                                                                    style: black12w400().copyWith(color: AppColors.color7B6F72),
                                                                  ),
                                                                  Row(
                                                                    children: [
                                                                      Image.asset(
                                                                        Assets.iconsRupee,
                                                                        scale: 4,
                                                                      ),
                                                                      Text(
                                                                        " ${formatNumber(element.startingBid ?? 0)}",
                                                                        style: black14w500().copyWith(color: AppColors.colorEC6F25),
                                                                      ),
                                                                      // Text(
                                                                      //   " ${(kAuctionController.isLive.value ?? false) ? formatNumber(element.startingBid ?? 0) : formatNumber(element.startingBid ?? 0)}",
                                                                      //   style: black14w500().copyWith(color: AppColors.colorEC6F25),
                                                                      // ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                              Column(
                                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                                children: [
                                                                  Text(
                                                                    "${AppTexts.auction} ${(kAuctionController.isLive.value ?? false) ? AppTexts.ending : AppTexts.starting} ${AppTexts.iin}:",
                                                                    style: black12w400().copyWith(color: AppColors.color7B6F72),
                                                                  ),
                                                                  Row(
                                                                    children: [
                                                                      Image.asset(
                                                                        Assets.iconsTime,
                                                                        scale: 3,
                                                                      ),
                                                                      const SizedBox(
                                                                        width: 3,
                                                                      ),
                                                                      CountdownTimer(
                                                                        endTime: DateTime.now().millisecondsSinceEpoch + (timerMap[element.Id]!.inSeconds * 1000),
                                                                        textStyle: black14w600().copyWith(color: AppColors.colorE90E00),
                                                                        widgetBuilder: (_, CurrentRemainingTime? time) {
                                                                          if (time == null) {
                                                                            return Text(
                                                                              '00:00:00',
                                                                              style: black14w500().copyWith(color: AppColors.colorE90E00),
                                                                            );
                                                                          }
                                                                          return Text(
                                                                            '${time.hours == null ? '00' : time.hours.toString().padLeft(2, '0')}:'
                                                                            '${time.min == null ? '00' : time.min.toString().padLeft(2, '0')}:'
                                                                            '${time.sec == null ? '00' : time.sec.toString().padLeft(2, '0')}',
                                                                            style: black14w500().copyWith(color: AppColors.colorE90E00),
                                                                          );
                                                                        },
                                                                      ),
                                                                      /* Text(
                                                                        // " $timediff",
                                                                        '${timerMap[element.Id]!.inHours.toString().padLeft(2, '0')}:'
                                                                        '${(timerMap[element.Id]!.inMinutes.remainder(60)).toString().padLeft(2, '0')}:'
                                                                        '${(timerMap[element.Id]!.inSeconds.remainder(60)).toString().padLeft(2, '0')}',
                                                                        style: black14w500().copyWith(color: AppColors.colorE90E00),
                                                                      ),*/
                                                                      // buildTimeCard(time: minutes, header: 'MINUTES'),
                                                                      // const Text(
                                                                      //   " : ",
                                                                      //   style: TextStyle(color: AppColors.colorE90E00),
                                                                      // ),
                                                                      // buildTimeCard(time: seconds, header: 'SECONDS'),
                                                                    ],
                                                                  ),
                                                                ],
                                                              )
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
                      heightBox(height: 100)
                    ],
                  );
                }),
          );
        });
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
      }
    });
  }
}
