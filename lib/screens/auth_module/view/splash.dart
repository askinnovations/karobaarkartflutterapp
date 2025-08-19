import 'dart:async';

import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/auth_module/view/login.dart';

import '../../../utils/utils.dart';
import '../../main_screen/views/main_screen.dart';
import 'walk_though_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer(const Duration(seconds: 2), () {
    //   Navigator.of(context).pushReplacement(
    //     MaterialPageRoute(builder: (context) => LoginPage()),
    //   );
    // });
    Future.delayed(const Duration(seconds: 2), () {
      if (getIsIntro() == true) {
        getIsEnglish() ? kHomeController.isEnglish.value = true : kHomeController.isEnglish.value = false;
        if (getIsLogin()) {
          Get.offAll(() => const MainScreen());
        } else {
          Get.offAll(() => const LoginScreen());
        }
      } else {
        Get.offAll(() => const WalkThoughScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          Assets.imagesLogo,
          scale: 2,
        ),
      ),
    );
  }
}
