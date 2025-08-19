import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/profile_module/view/bidding_detail_screen.dart';

import '../../../utils/utils.dart';
import '../../main_screen/views/main_screen.dart';

class BiddingScreen extends StatefulWidget {
  const BiddingScreen({super.key});

  @override
  State<BiddingScreen> createState() => _BiddingScreenState();
}

class _BiddingScreenState extends State<BiddingScreen> {
  @override
  void initState() {
    kProfileController.bidHistoryApiCall(callBack: () {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: kProfileController.bidHistoryList.stream,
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
                        AppTexts.bidding,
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
                    body: ListView.builder(
                      itemCount: kProfileController.bidHistoryList.length,
                      shrinkWrap: true,
                      primary: false,
                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16).copyWith(top: 5),
                      itemBuilder: (context, index) {
                        final element = kProfileController.bidHistoryList[index];
                        // RxList<String> images = <String>[].obs;
                        // images.value = [element.auctionId?.vehicleId?.modelCoverImage ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png'];
                        // element.auctionId?.vehicleId?.modelMultiImages?.forEach((element) {
                        //   images.add(element?.img ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png');
                        // });
                        return InkWell(
                          onTap: () {
                            kAuctionController.getOneAuctionVehicalInquiryApiCall(
                                id: element.auctionId?.Id ?? "",
                                callBack: () {
                                  Get.to(() => BiddingDetailScreen(
                                        data: kAuctionController.oneActionVehicleModel.value,
                                      ));
                                });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: AppColors.colorF5F5F5,
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        getNetworkImage(url: element.auctionId?.vehicleId?.modelCoverImage ?? '', width: 100, height: 100, borderRadius: 10),
                                        widthBox(width: 10),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            heightBox(),
                                            Text(
                                              /// todo vivek add below data API currently side pending
                                              "",
                                              // "${element.auctionId?.vehicleId?.modelCoverImage}",
                                              style: primary16w500(),
                                            ),
                                            heightBox(height: 5),
                                            Text(
                                              element.auctionId?.vehicleId?.brandId?.brandName ?? '',
                                              style: primary14w400(),
                                            ),
                                            heightBox(height: 5),
                                            Row(
                                              children: [
                                                Text(
                                                  "${AppTexts.bidPrice} :",
                                                  style: black14w400(),
                                                ),
                                                Text(
                                                  " ₹ ${formatNumber(element.currentBidAmount ?? 0)}",
                                                  style: black14w600().copyWith(color: AppColors.colorEC6F25),
                                                ),
                                              ],
                                            ),
                                            // Text(
                                            //   "${AppTexts.totalBids} : 512",
                                            //   style: primary14w400(),
                                            // ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    // const Padding(
                                    //   padding: EdgeInsets.only(top: 8.0),
                                    //   child: Icon(
                                    //     Icons.close,
                                    //     color: AppColors.colorEC6F25,
                                    //   ),
                                    // ),
                                  ],
                                ),
                                heightBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          Assets.iconsUpcoming,
                                          scale: 3.5,
                                          color: AppColors.color7B6F72,
                                        ),
                                        Text(
                                          "   ${element.auctionId?.vehicleId?.modelYear ?? ""}",
                                          style: black14w400(),
                                        ),
                                      ],
                                    ),
                                    heightBox(height: 5),
                                    Row(
                                      children: [
                                        Image.asset(
                                          Assets.iconsLocation,
                                          scale: 4.5,
                                          color: AppColors.color7B6F72,
                                        ),
                                        Text(
                                          "   ${element.auctionId?.vehicleId?.modelLocation ?? ""}",
                                          style: black14w400(),
                                        ),
                                      ],
                                    ),
                                    heightBox(height: 5),
                                    Row(
                                      children: [
                                        Image.asset(
                                          Assets.iconsTrucIcon,
                                          scale: 2.5,
                                          color: AppColors.color7B6F72,
                                        ),
                                        Text(
                                          "  ${formatNumber(element.auctionId?.vehicleId?.kmsDriven ?? 0)} kms",
                                          style: black14w400(),
                                        ),
                                      ],
                                    ),
                                    heightBox(height: 5),
                                  ],
                                ),
                                heightBox(),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              });
        });
  }
}
