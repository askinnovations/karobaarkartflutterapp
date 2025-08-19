import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:karobarkart/screens/sell_module/views/sell_screen_two.dart';
import '../../../utils/utils.dart';

class SellScreen extends StatefulWidget {
  const SellScreen({super.key});

  @override
  State<SellScreen> createState() => _SellScreenState();
}

class _SellScreenState extends State<SellScreen> {
  List companyLogo = [
    "https://1000logos.net/wp-content/uploads/2020/11/Ashok-Leyland-Logo.png",
    "https://listcarbrands.com/wp-content/uploads/2017/10/Tata-Motors-Logo-1988.png",
    "https://listcarbrands.com/wp-content/uploads/2017/11/Mahindra-Logo-2000.png",
    "https://upload.wikimedia.org/wikipedia/commons/c/c7/Ford-Motor-Company-Logo.png",
    "https://1000logos.net/wp-content/uploads/2020/11/Ashok-Leyland-Logo.png",
    "https://listcarbrands.com/wp-content/uploads/2017/10/Tata-Motors-Logo-1988.png",
    "https://listcarbrands.com/wp-content/uploads/2017/11/Mahindra-Logo-2000.png",
    "https://upload.wikimedia.org/wikipedia/commons/c/c7/Ford-Motor-Company-Logo.png"
  ];

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: kSellController.allVehicleBrandList.stream,
              builder: (context, snapshot) {
                return Scaffold(
                  appBar: AppBar(
                    title: Text(
                      AppTexts.sellYourVehicle,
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
                      children: [
                        heightBox(),
                        ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          child: LinearProgressIndicator(
                            value: 0.33,
                            minHeight: 7,
                            borderRadius: BorderRadius.circular(10),
                            backgroundColor: AppColors.appGreyColor,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.colorEC6F25.withOpacity(0.7)),
                            // valueColor: const AlwaysStoppedAnimation<Color>(Color(0xffFF9D00)),
                          ),
                        ),
                        // heightBox(height: 23),
                        // commonTextField(
                        //   prefixWidget: Image.asset(
                        //     Assets.iconsTrucIcon,
                        //     scale: 2.5,
                        //   ),
                        //   controller: searchController,
                        //   hint: AppTexts.selectYourBrand,
                        // ),
                        heightBox(height: 20),
                        gridView(),
                        heightBox(height: 100),
                      ],
                    ),
                  ),
                );
              });
        });
  }

  gridView() {
    return SizedBox(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8.0,
          childAspectRatio: 1 / 0.8,
          crossAxisSpacing: 8.0,
        ),
        itemCount: kSellController.allVehicleBrandList.length,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        primary: false,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              kSellController.clearSellVehicalData();
              kSellController.selectedBrandId.value = kSellController.allVehicleBrandList[index].Id ?? '';
              kSellController.getAllVehicalNameByBrandApiCall(
                  id:  kSellController.selectedBrandId.value ?? '',
                  callBack: () {
                    Get.to(() => const SellScreenTwo());
                  });
            },
            child: Container(
              decoration: BoxDecoration(color: const Color(0xffF5F5F5), borderRadius: BorderRadius.circular(15)),
              child: getNetworkImage(url: kSellController.allVehicleBrandList[index].brandLogo ?? "", fit: BoxFit.contain),
            ),
          );
        },
      ),
    );
  }
}
