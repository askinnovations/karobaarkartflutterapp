import 'package:get/get.dart';
import 'package:karobarkart/screens/new_used_module/view/new_vehicle_detaile.dart';
import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import '../../new_used_module/view/used_vehicle_detail.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  void initState() {
    kCommonController.getAllWishlistVehicalApiCall(showLoader: false);
    super.initState();
  }

  RxBool isUsed = false.obs;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: isUsed.stream,
              builder: (context, snapshot) {
                return StreamBuilder(
                    stream: kCommonController.allNewWishlistVehicleList.stream,
                    builder: (context, snapshot) {
                      return StreamBuilder(
                          stream: kCommonController.allUsedWishlistVehicleList.stream,
                          builder: (context, snapshot) {
                            return Scaffold(
                              appBar: actionAppBar(title: AppTexts.wishList, showBackButton: false, leadingWidth: 20),
                              body: Column(
                                children: [
                                  newUsedSelectionSection(bool: isUsed),
                                  heightBox(),
                                  isUsed.value && kCommonController.allUsedWishlistVehicleList.isEmpty
                                      ? SizedBox(
                                          height: Get.width,
                                          width: Get.width,
                                          child: Center(
                                            child: Text(
                                              AppTexts.noDataFound,
                                              style: black16w400(),
                                            ),
                                          ),
                                        )
                                      : isUsed.value == false && kCommonController.allNewWishlistVehicleList.isEmpty
                                          ? SizedBox(
                                              height: Get.width,
                                              width: Get.width,
                                              child: Center(
                                                child: Text(
                                                  AppTexts.noDataFound,
                                                  style: black16w400(),
                                                ),
                                              ))
                                          : Expanded(
                                              child: GridView.builder(
                                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount: 2,
                                                  mainAxisSpacing: 8.0,
                                                  childAspectRatio: 1 / 1.32,
                                                  crossAxisSpacing: 8.0,
                                                ),
                                                shrinkWrap: true,
                                                physics: const BouncingScrollPhysics(),
                                                padding: const EdgeInsets.all(8.0).copyWith(bottom: 100, left: 15, right: 15),
                                                itemCount: isUsed.value ? kCommonController.allUsedWishlistVehicleList.length : kCommonController.allNewWishlistVehicleList.length,
                                                itemBuilder: (context, index) {
                                                  final element =
                                                      isUsed.value ? kCommonController.allUsedWishlistVehicleList[index] : kCommonController.allNewWishlistVehicleList[index];
                                                  return InkWell(
                                                    onTap: () {
                                                      Get.to(() =>
                                                          // isUsed.value == false ? NewVehicleDetaileScreen(data: element) :
                                                          UsedVehicleScreen(
                                                            wishlistData: element,
                                                            isFromWishlist: true,
                                                          ));
                                                    },
                                                    child: gridViewContainer(
                                                      context,
                                                      showFillHeart: true,
                                                      brand: "${element.vehicleId?.brandId?.brandName ?? ''}",
                                                      onTap: () {
                                                        kCommonController.removeWishlistVehicalApiCall(
                                                            id: element.Id ?? '',
                                                            callBack: () {
                                                              isUsed.value
                                                                  ? kCommonController.allUsedWishlistVehicleList.removeAt(index)
                                                                  : kCommonController.allNewWishlistVehicleList.removeAt(index);
                                                            });
                                                      },
                                                      vehicalImage: element.vehicleId?.modelCoverImage,
                                                      price: element.vehicleId?.modelPrice ?? 0,
                                                      vehicalName: element.vehicleId?.modelName?.modelName ?? '',
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                ],
                              ),
                            );
                          });
                    });
              });
        });
  }
}
