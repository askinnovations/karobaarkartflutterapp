import 'package:get/get.dart';
import 'package:karobarkart/screens/auction_module/auction_controller.dart';
import 'package:karobarkart/screens/auction_module/auction_controller.dart';
import 'package:karobarkart/screens/auction_module/auction_controller.dart';
import 'package:karobarkart/screens/auction_module/auction_controller.dart';
import 'package:karobarkart/screens/auction_module/auction_controller.dart';
import 'package:karobarkart/screens/auth_module/auth_controller.dart';
import 'package:karobarkart/screens/profile_module/profile_controller.dart';
import '../screens/common_module/common_controller.dart';
import '../screens/home_module/home_controller.dart';
import '../screens/sell_module/sell_controller.dart';

class AppBinding extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.put<HomeController>(HomeController(), permanent: true);
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<SellController>(SellController(), permanent: true);
    Get.put<CommonController>(CommonController(), permanent: true);
    Get.put<ProfileController>(ProfileController(), permanent: true);
    Get.put<AuctionController>(AuctionController(), permanent: true);
  }
}

HomeController kHomeController = Get.put(HomeController());
AuthController kAuthController = Get.put(AuthController());
SellController kSellController = Get.put(SellController());
CommonController kCommonController = Get.put(CommonController());
ProfileController kProfileController = Get.put(ProfileController());
AuctionController kAuctionController = Get.put(AuctionController());
