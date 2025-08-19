import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:karobarkart/screens/profile_module/model/bidding_history_model.dart';

import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import '../../auction_module/model/one_auction_model.dart';

class BiddingDetailScreen extends StatefulWidget {
  final OneAuctionModel data;
  const BiddingDetailScreen({super.key, required this.data});

  @override
  State<BiddingDetailScreen> createState() => _BiddingDetailScreenState();
}

class _BiddingDetailScreenState extends State<BiddingDetailScreen> {
  RxInt pageViewIndex = 0.obs;

  RxList<String> images = <String>[].obs;

  @override
  void initState() {
    images.value = [widget.data.data?.vehicleId?.modelCoverImage ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png'];
    widget.data.data?.vehicleId?.modelMultiImages?.forEach((element) {
      images.add(element?.img ?? 'https://finance.wb.gov.in/writereaddata/no-image_mos.png');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: images.stream,
              builder: (context, snapshot) {
                return Scaffold(
                  appBar: AppBar(
                    title: Text(
                      AppTexts.auctionHistory,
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
                                    decoration: BoxDecoration(color: AppColors.colorF5F5F5, borderRadius: BorderRadius.circular(15)),
                                  ),
                                  SizedBox(
                                    height: 250,
                                    child: PageView.builder(
                                      itemCount: images.length,
                                      onPageChanged: (index) {
                                        pageViewIndex.value = index;
                                      },
                                      itemBuilder: (context, index) {
                                        return Image.network(images[index]);
                                        // getNetworkImage(url: "https://kamalmotors.co.in/wp-content/uploads/2022/06/Ace-HT-Comp-e1656495622609.webp");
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
                                              margin: const EdgeInsets.symmetric(horizontal: 1.5),
                                              width: 8,
                                              decoration: BoxDecoration(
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
                        Text(widget.data.data?.vehicleId?.modelName?.modelName ?? '', style: primary16w600()),
                        Row(
                          children: [
                            Text("Base Bidding -", style: black16w600()),
                            Text("  ₹ ${widget.data.data?.startingBid ?? 0}", style: black14w500().copyWith(color: AppColors.colorEC6F25)),
                          ],
                        ),
                        heightBox(height: 15),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(color: AppColors.colorF5F5F5, borderRadius: BorderRadius.circular(15)),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            children: [
                              Text(
                                AppTexts.highestAuctionBid,
                                style: black12w500().copyWith(fontSize: 13, color: AppColors.color7B6F72),
                              ),
                              heightBox(height: 6),
                              Container(
                                width: 200,
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: AppColors.white),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      Assets.iconsRupee,
                                      scale: 3,
                                    ),
                                    Text(
                                      " ${formatNumber(widget.data.data?.currentBid ?? 0)}",
                                      style: black14w600().copyWith(color: AppColors.colorEC6F25, fontSize: 17),
                                    ),
                                  ],
                                ),
                              ),
                              heightBox(height: 8),
                              Text(
                                "${AppTexts.estimatePrice} : ₹ ${formatNumber(widget.data.data?.vehicleId?.modelPrice ?? 0)}",
                                style: black12w500().copyWith(fontSize: 13, color: AppColors.color7B6F72),
                              ),
                            ],
                          ),
                        ),
                        heightBox(height: 12),
                        ListView.builder(
                          itemCount: widget.data.data?.sortedBids?.length ?? 0,
                          shrinkWrap: true,
                          primary: false,
                          itemBuilder: (context, index) {
                            final element = widget.data.data?.sortedBids?[index];
                            return Column(
                              children: [
                                index == 0
                                    ? const SizedBox()
                                    : const Divider(
                                        thickness: 1,
                                        height: 1,
                                        color: Color(0xffADA4A5),
                                      ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 10, right: 10, top: 12, bottom: 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          getNetworkImage(
                                            url: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6Hb5xzFZJCTW4cMqmPwsgfw-gILUV7QevvQ&s",
                                            height: 30,
                                            width: 30,
                                            borderRadius: 100,
                                          ),
                                          widthBox(width: 5),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "${transformString(element?.bidderId?.userName ?? '')}",
                                                style: black12w500(),
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Image.asset(
                                                    Assets.iconsLocation,
                                                    scale: 6,
                                                  ),
                                                  Text(
                                                    "  ${element?.bidderId?.address ?? ''} |  ",
                                                    style: black12w500().copyWith(fontSize: 10, color: AppColors.color7B6F72),
                                                  ),
                                                  Image.asset(
                                                    Assets.iconsTime,
                                                    scale: 4,
                                                  ),

                                                  /// todo vivek abhi say something about timing
                                                  Text(
                                                    "  17:55 Hrs",
                                                    style: black12w500().copyWith(fontSize: 10, color: AppColors.color7B6F72),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            Assets.iconsRupee,
                                            scale: 4,
                                            color: Colors.black,
                                          ),
                                          Text(
                                            " ${formatNumber(element?.currentBidAmount ?? 0)}",
                                            style: black12w600(),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                            //   ListTile(
                            //   leading: getNetworkImage(
                            //     url: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6Hb5xzFZJCTW4cMqmPwsgfw-gILUV7QevvQ&s",
                            //     height: 30,
                            //     width: 30,
                            //     borderRadius: 100,
                            //   ),
                            //   title: Text("Le***e Al****der",style: black12w500(),),
                            //   subtitle: Row(
                            //     mainAxisAlignment: MainAxisAlignment.start,
                            //     children: [
                            //       Image.asset(Assets.iconsLocation,scale: 6,),
                            //       Text("  Uttar Pradesh |  ",style: black12w500().copyWith(fontSize: 10,color: AppColors.color7B6F72),),
                            //       Image.asset(Assets.iconsTime,scale: 4,),
                            //       Text("  17:55 Hrs",style: black12w500().copyWith(fontSize: 10,color: AppColors.color7B6F72),),
                            //     ],
                            //   ),
                            //   trailing: Row(
                            //     children: [
                            //       Image.asset(Assets.iconsRupee,scale: 4,color: Colors.black,)
                            //     ],
                            //   ),
                            // );
                          },
                        ),
                        heightBox(),
                      ],
                    ),
                  ),
                );
              });
        });
  }
}
