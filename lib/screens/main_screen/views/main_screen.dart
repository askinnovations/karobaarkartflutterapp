import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:karobarkart/screens/auth_module/model/login_and_otp_model.dart';
import 'package:karobarkart/screens/common_module/views/wishlist.dart';
import 'package:karobarkart/screens/home_module/view/home.dart';
import 'package:karobarkart/screens/profile_module/view/profile.dart';
import 'package:karobarkart/utils/socket_service.dart';

import '../../../generated/assets.dart';
import '../../../main.dart';
import '../../../utils/utils.dart';
import '../../auction_module/view/auction_screen.dart';
import '../../sell_module/views/sell_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Widget> _children = [
    const HomeScreen(),
    const WishlistScreen(),
    const AuctionScreen(),
    const SellScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      if (result == ConnectivityResult.none) {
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
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setIsLogin(isLogin: true);
      kAuctionController.getAllAuctionVehicalInquiryApiCall(showLoader: false);
      kAuthController.userData.value = OTPModelData.fromJson(getPreference.read(PrefConstants.userDetails));
    });
    super.initState();
  }

  bool canPop = false;

  @override
  Widget build(BuildContext context) {
    showLog("JWT token From API Side ===> ${getPreference.read(PrefConstants.loginToken) ?? ""}");
    showLog(
        "demo JWT token ===> eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJfaWQiOiI2NjM4OWQ4MTFhNTc2NjFmZjYxOGM5ODMiLCJ1c2VyTmFtZSI6InZpdmVrIHZhZ2hhc2l5YSIsInBob25lTnVtYmVyIjoiOTg3OTQ3MTU3MSIsImVtYWlsIjoidml2ZWtAeW9wbWFpbC5jb20iLCJ1c2VyVHlwZSI6InVzZXIiLCJpYXQiOjE3MTUzNDM1NTMsImV4cCI6MTcxNzkzNTU1M30.RStEoCjFi2DnwkNFHEo57Qa4xqOCQ4qFZ-LdeXw1e7E");
    showLog("User Id From API Side ===> ${kAuthController.userData.value.Id}");
    return StreamBuilder(
        stream: kAuthController.currentIndex.stream,
        builder: (context, snapshot) {
          // kAuctionController.getAllAuctionVehicalInquiryApiCall(showLoader: false);
          return StreamBuilder(
              stream: kHomeController.isEnglish.stream,
              builder: (context, snapshot) {
                return PopScope(
                  canPop: canPop,
                  onPopInvoked: (val) async {
                    Fluttertoast.showToast(
                        msg: AppTexts.pressBackAgain,
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        timeInSecForIosWeb: 1,
                        webShowClose: true,
                        backgroundColor: Colors.black.withOpacity(0.8),
                        textColor: Colors.white,
                        fontSize: 14.0);
                    canPop = !canPop;
                    Timer(const Duration(seconds: 2), () {
                      canPop = false;
                      setState(() {});
                    });
                    setState(() {});
                  },
                  child: Scaffold(
                    body: _children[kAuthController.currentIndex.value],
                    floatingActionButton: SizedBox(
                      height: 70,
                      width: 70,
                      child: FloatingActionButton(
                        onPressed: () {
                          kAuthController.currentIndex.value = 2;
                          kAuctionController.getAllAuctionVehicalInquiryApiCall(showLoader: false);
                        },
                        tooltip: 'Increment',
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.brown), borderRadius: BorderRadius.circular(100)),
                        child: Image.asset(
                          Assets.iconsFloating,
                          scale: 3.5,
                        ),
                      ),
                    ),
                    extendBody: true,
                    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
                    bottomNavigationBar: BottomAppBar(
                      height: 95,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      shadowColor: Colors.white,
                      surfaceTintColor: Colors.white,
                      color: Colors.white,
                      shape: const CircularNotchedRectangle(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          mainCommonColumn(title: AppTexts.home, imageName: Assets.imagesHomeIcon, index: 0),
                          mainCommonColumn(title: AppTexts.WISHLIST, imageName: Assets.iconsBookmarkIcon, index: 1),
                          widthBox(width: 10),
                          mainCommonColumn(title: AppTexts.sell, imageName: Assets.iconsSellIcon, index: 3),
                          mainCommonColumn(title: AppTexts.profile, imageName: Assets.iconsProfileIcon, index: 4),
                        ],
                      ),
                    ),
                  ),
                );
              });
        });
  }

  mainCommonColumn({
    required String imageName,
    required String title,
    required int index,
    double? scale,
  }) {
    return InkWell(
      onTap: () {
        kAuthController.currentIndex.value = index;
        if (index == 0) {
          kAuctionController.getAllAuctionVehicalInquiryApiCall(showLoader: false);
          kHomeController.getAllUsedVehicalApiCall(showLoader: false);
          kHomeController.getAllNewVehicalApiCall(showLoader: false);
        }
        canPop = false;
        setState(() {});
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          heightBox(height: 2.5),
          SizedBox(
            height: 53,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Image.asset(
                    imageName,
                    height: 30,
                  ),
                ),
                commonText(
                  " $title",
                  style: black10w700(isArabic: isArabic(title)).copyWith(color: kAuthController.currentIndex.value == index ? AppColors.colorEC6F25 : AppColors.primaryColor),
                ),
              ],
            ),
          ),
          heightBox(height: 15),
        ],
      ),
    );
  }
}
