import 'package:get/get.dart';
import 'package:karobarkart/screens/sell_module/models/all_wishlist_data_model.dart';

import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import '../../profile_module/view/inquiries_screen.dart';

class NewVehicleDetaileScreen extends StatefulWidget {
  final AllWishlistDataModelData data;
  const NewVehicleDetaileScreen({super.key, required this.data});

  @override
  State<NewVehicleDetaileScreen> createState() => _NewVehicleDetaileScreenState();
}

class _NewVehicleDetaileScreenState extends State<NewVehicleDetaileScreen> {
  RxInt pageViewIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                "Vehicle Name",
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
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 18.0),
                  child: Row(
                    children: [
                      Image.asset(
                        Assets.imagesBlueNotification,
                        height: 20,
                        width: 20,
                        // width: 20,
                      ),
                    ],
                  ),
                )
              ],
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
                                itemCount: 3,
                                onPageChanged: (index) {
                                  pageViewIndex.value = index;
                                },
                                itemBuilder: (context, index) {
                                  return getNetworkImage(url: "https://kamalmotors.co.in/wp-content/uploads/2022/06/Ace-HT-Comp-e1656495622609.webp");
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
                                    itemCount: 3,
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
                  Row(
                    children: [
                      Text("${AppTexts.tataAce} -", style: primary16w600()),
                      Text("  ₹ 5,00,000", style: black14w500().copyWith(color: AppColors.colorEC6F25)),
                    ],
                  ),
                  heightBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        keySpecificationContainer(),
                        widthBox(),
                        keyFeatureContainer(),
                      ],
                    ),
                  ),
                  heightBox(height: 15),
                  Text(
                    "• The Tata Punch has 1 Petrol Engine and 1 CNG Engine on offer. The Petrol engine is 1199 cc while the CNG engine is 1199 cc . It is available with Manual & Automatic transmission.Depending upon the variant and fuel type the Punch has a mileage of 18.8 kmpl to 26.99 km/kg & Ground clearance of Punch is 187 mm. The Punch is a 5 seater 3 cylinder car and has length of 3827 mm, width of 1742 mm and a wheelbase of 2445 mm.",
                    style: black12w400(),
                  ),
                  heightBox(height: 15),
                  Container(
                    padding: const EdgeInsets.only(top: 11, left: 14, right: 14, bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.colorF5F5F5,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${AppTexts.details} :",
                              style: black14w500().copyWith(color: AppColors.color7B6F72),
                            ),
                            Text(
                              AppTexts.viewAll,
                              style: black14w500().copyWith(color: AppColors.colorEC6F25),
                            ),
                          ],
                        ),
                        heightBox(height: 5),
                        ListView.builder(
                          itemCount: 4,
                          shrinkWrap: true,
                          primary: false,
                          itemBuilder: (context, index) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "•",
                                  style: TextStyle(color: AppColors.black, fontSize: 18),
                                ),
                                widthBox(width: 5),
                                const Expanded(
                                  child: Text(
                                    "Tata’s micro SUV can seat up to 5 passengers.",
                                    style: TextStyle(color: AppColors.black),
                                  ),
                                ),
                              ],
                            );
                          },
                        )
                      ],
                    ),
                  ),
                  heightBox(height: 18),
                ],
              ),
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: InkWell(
                  onTap: () {
                    Get.to(() => const InquiriesScreen(
                          isFromUsedVehicle: false,
                        ));
                  },
                  child: gradientRoundedContainer(
                      title: AppTexts.inquireNow, padding: const EdgeInsets.symmetric(vertical: 7), rounded: 15, style: white16w500(), width: double.infinity)),
            ),
          );
        });
  }

  Widget keyFeatureContainer() {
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
            "${AppTexts.features}:",
            style: black12w500().copyWith(color: AppColors.color7B6F72),
          ),
          heightBox(height: 15),
          checkRow(title: "Power Steering"),
          heightBox(height: 13),
          checkRow(title: "Alloy Wheels"),
          heightBox(height: 13),
          checkRow(title: "Air Conditioner"),
          heightBox(height: 13),
          checkRow(title: "Fog Lights - Front"),
        ],
      ),
    );
  }

  Widget keySpecificationContainer() {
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
            "${AppTexts.keySpecifications}:",
            style: black12w500().copyWith(color: AppColors.color7B6F72),
          ),
          heightBox(height: 15),
          imageRow(imageName: Assets.iconsEngine, title: AppTexts.engine, subTitle: "1199 cc", scale: 35),
          heightBox(height: 13),
          imageRow(imageName: Assets.iconsSpeedometer, title: AppTexts.mileage, subTitle: "18.8 - 20.09 kmpl", scale: 35),
          heightBox(height: 13),
          imageRow(imageName: Assets.iconsTransmission, title: AppTexts.transmission, subTitle: "Manual / Automatic", scale: 35),
          heightBox(height: 13),
          imageRow(imageName: Assets.iconsSpeed, title: AppTexts.topSpeed, subTitle: "150 kmph", scale: 35),
        ],
      ),
    );
  }

  imageRow({required String imageName, required String title, required String subTitle, double? scale}) {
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
          style: black14w500().copyWith(fontSize: 11.5),
        ),
      ],
    );
  }

  checkRow({required String title}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(
          Icons.check,
          color: AppColors.greenColor,
          size: 18,
        ),
        Text(
          "  $title",
          style: black12w400().copyWith(fontSize: 11.5),
        ),
      ],
    );
  }
}
