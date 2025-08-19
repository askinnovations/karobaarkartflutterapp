import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/utils.dart';
import '../../main_screen/views/main_screen.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,

        builder: (context, snapshot) {
        return WillPopScope(
          onWillPop: ()async{
            kAuthController.currentIndex.value = 4;
            Get.offAll(() => const MainScreen());
            return false;
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: Text(
                AppTexts.support,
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
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      leading: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(color: AppColors.colorEC6F25.withOpacity(0.3), borderRadius: BorderRadius.circular(100)),
                        child: const Icon(
                          Icons.email,
                          color: AppColors.colorEC6F25,
                        ),
                      ),
                      title: Text(
                        AppTexts.emailUs,
                        style: black16w600(),
                      ),
                      tileColor: AppColors.colorF5F5F5,
                      contentPadding: const EdgeInsets.symmetric(vertical: 5,horizontal: 16),
                      onTap: () async {
                        var url = Uri.parse("mailto:testcode@gmail.com");
                        if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                        } else {
                        throw 'Could not launch $url';
                        }
                      },
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: AppColors.colorEC6F25),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      leading: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(color: AppColors.colorEC6F25.withOpacity(0.3), borderRadius: BorderRadius.circular(100)),
                        child: const Icon(
                          Icons.call,
                          color: AppColors.colorEC6F25,
                        ),
                      ),
                      title: Text(
                        AppTexts.contactUs,
                        style: black16w600(),
                      ),
                      tileColor: AppColors.colorF5F5F5,
                      contentPadding: const EdgeInsets.symmetric(vertical: 5,horizontal: 16),
                      onTap: () {
                        launch("tel://987645310");

                      },
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: AppColors.colorEC6F25),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      leading: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(color: AppColors.colorEC6F25.withOpacity(0.3), borderRadius: BorderRadius.circular(100)),
                        child: Image.asset(Assets.iconsWhatsapp,scale: 25,color: AppColors.colorEC6F25,),
                      ),
                      title: Text(
                        AppTexts.whatsAppUs,
                        style: black16w600(),
                      ),
                      tileColor: AppColors.colorF5F5F5,
                      contentPadding: const EdgeInsets.symmetric(vertical: 5,horizontal: 16),
                      onTap: () {
                        String url =
                            "https://wa.me/+923045873730/?text=Hello";
                        launch(url);
                      },
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: AppColors.colorEC6F25),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}
