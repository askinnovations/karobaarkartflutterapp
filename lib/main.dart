import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:karobarkart/screens/auth_module/view/splash.dart';
import 'package:karobarkart/utils/firebase_messaging_service.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'app_binding/app_binding.dart';

final GetStorage getPreference = GetStorage();

Future pref() async {
  await GetStorage.init();
}

void main() async {
  await pref();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
        apiKey: "AIzaSyDZMx1Y_ZBE-oEjXEAaek48Hm5kcsrk-Oo", appId: "1:862674861180:android:6d64fc8f22f6dd01bb1df9", messagingSenderId: "862674861180", projectId: "karobarkat"),
  );
  // await FirebaseNotificationService.requestPermissions();
  await FirebaseNotificationService.initializeService();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      theme: ThemeData(
        appBarTheme: const AppBarTheme(scrolledUnderElevation: 0),
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: MaterialStateProperty.all(const Color(0xffEA6F00)),
          trackColor: MaterialStateProperty.all(Colors.grey),
        ),
      ),
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: child!,
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
          const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
      ),
      home: const SplashScreen(),
    );
  }
}
// rupee ₹
/*plugins {
  // ...

  // Add the dependency for the Google services Gradle plugin
  id 'com.google.gms.google-services' version '4.4.2' apply false

}*/
