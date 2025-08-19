import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/auth_module/view/login.dart';
import 'package:karobarkart/screens/main_screen/views/main_screen.dart';
import 'package:karobarkart/screens/profile_module/view/bidding_screen.dart';
import 'package:karobarkart/screens/profile_module/view/change_language_screen.dart';
import 'package:karobarkart/screens/profile_module/view/tokenscreen.dart';
import '../../../utils/utils.dart';
import 'edit_profile_screen.dart';
import 'inquiries_screen.dart';
import 'my_listing.dart';
import 'support_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                AppTexts.profile,
                style: primary16w600(),
              ),
              automaticallyImplyLeading: false,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  const SizedBox(height: 26),
                  Text("${kAuthController.userData.value.userName}",
                      style: black18w600()),
                  const SizedBox(height: 3),
                  Text(kAuthController.userData.value.phoneNumber ?? '',
                      style: black14w500().copyWith(color: Colors.grey)),
                  const SizedBox(height: 32),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: const Icon(
                        Icons.account_circle_rounded,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.profile,
                      style: black16w600(),
                    ),
                    onTap: () {
                      kAuthController.getUserAllDataApiCall(callBack: () {
                        // print(
                        //     "user id is ${kAuthController.userData.value.Id}");
                        Get.to(() => const EdiProfileScreen());
                      });
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      padding: const EdgeInsets.only(top: 3),
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: const Icon(
                        // Icons.checklist_outlined,
                        CupertinoIcons.square_list_fill,
                        // size: 20,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.myListing,
                      style: black16w600(),
                    ),
                    onTap: () {
                      Get.to(() => const MyListingScreen());
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: const Icon(
                        Icons.bookmark,
                        // size: 18,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.wishList,
                      style: black16w600(),
                    ),
                    onTap: () {
                      kAuthController.currentIndex.value = 1;
                      Get.offAll(() => const MainScreen());
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 2),
                        child: Image.asset(
                          Assets.iconsBidding,
                          scale: 60,
                          color: AppColors.colorEC6F25,
                        ),
                      ),
                    ),
                    title: Text(
                      AppTexts.bidding,
                      style: black16w600(),
                    ),
                    onTap: () {
                      Get.to(() => const BiddingScreen());
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: Image.asset(
                        Assets.iconsQuestion,
                        scale: 30,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.inquiries,
                      style: black16w600(),
                    ),
                    onTap: () {
                      Get.to(() => const InquiriesScreen(
                            isFromProfile: true,
                            isFromUsedVehicle: false,
                          ));
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: const Icon(
                        Icons.bookmark,
                        // size: 18,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.token,
                      style: black16w600(),
                    ),
                    onTap: () {
                      kAuthController.currentIndex.value = 1;
                      Get.offAll(() =>
                          const TokenDashboardScreen(isFromProfile: true));
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: const Icon(
                        Icons.change_circle_outlined,
                        // size: 18,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.changeLanguage,
                      style: black16w600(),
                    ),
                    onTap: () {
                      Get.to(() => const ChangeLanguageScreen());
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: const Icon(
                        Icons.support,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.support,
                      style: black16w600(),
                    ),
                    onTap: () {
                      Get.to(() => const SupportScreen());
                    },
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  ListTile(
                    onTap: () {
                      showGeneralDialog(
                        context: context,
                        pageBuilder: (ctx, a1, a2) {
                          return Container();
                        },
                        transitionBuilder: (ctx, a1, a2, child) {
                          var curve = Curves.easeInOut.transform(a1.value);
                          return Transform.scale(
                            scale: curve,
                            child: popUp(
                              context,
                            ),
                          );
                        },
                        transitionDuration: const Duration(milliseconds: 300),
                      );
                    },
                    leading: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.colorEC6F25.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100)),
                      child: const Icon(
                        Icons.logout_outlined,
                        size: 20,
                        color: AppColors.colorEC6F25,
                      ),
                    ),
                    title: Text(
                      AppTexts.logout,
                      style: black16w600(),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 18, color: AppColors.colorEC6F25),
                  ),
                  heightBox(height: 100),
                ],
              ),
            ),
          );
        });
  }

  Widget popUp(
    BuildContext context,
  ) {
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        surfaceTintColor: Colors.transparent,
        backgroundColor: AppColors.white,
        scrollable: true,
        title: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                AppTexts.areYouSure,
                style: black20w700().copyWith(color: AppColors.primaryColor),
              ),
            ),
          ],
        ),
        content: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              AppTexts.forLogoutYourAccount,
              style: black16w500(),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0).copyWith(top: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GetButton(
                    ontap: () {
                      Navigator.pop(context);
                    },
                    width: 100,
                    backGroundColor: AppColors.colorF5F5F5,
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        AppTexts.cancel,
                        style: black16w700(),
                      ),
                    )),
                InkWell(
                  onTap: () {
                    setIsLogin(isLogin: false);
                    Get.offAll(() => const LoginScreen());
                  },
                  child: gradientRoundedContainer(
                    title: AppTexts.logout,
                    style: white16w700(),
                    width: 100,
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                    rounded: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
