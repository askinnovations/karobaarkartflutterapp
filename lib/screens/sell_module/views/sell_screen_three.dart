import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:karobarkart/screens/sell_module/views/pick_image_screen.dart';
import '../../../generated/assets.dart';
import '../../../utils/utils.dart';

class SellScreenThree extends StatefulWidget {
  const SellScreenThree({super.key});

  @override
  State<SellScreenThree> createState() => _SellScreenThreeState();
}

class _SellScreenThreeState extends State<SellScreenThree> {
  final formKey = GlobalKey<FormState>();
  String? currentCity;
  String? currentState;
  bool isLoading = false; // State to manage the loader

  @override
  void initState() {
    super.initState();
    _fetchCurrentLocation();
  }

  Future<void> _fetchCurrentLocation() async {
    setState(() {
      isLoading = true; // Show the loader
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        //  Utils.showSnackBar("Location services are disabled.");
        showManualSnackbar(context, "Location services are disabled.");

        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          //  Utils.showSnackBar("Location permission denied.");
          showManualSnackbar(context, "Location permission denied.");

          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        showManualSnackbar(context,
            "Location permission is permanently denied. Enable it in settings.");

        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        setState(() {
          currentCity = placemarks[0].locality;
          currentState = placemarks[0].administrativeArea;
          kSellController.vehicalLocation.text = "$currentCity, $currentState";
        });
      }
    } catch (e) {
      showSnackBar(
          title: ApiConfig.error, message: "Failed to fetch location: $e");
      print("Failed to fetch location: $e");
    } finally {
      setState(() {
        isLoading = false; // Hide the loader
      });
    }
  }

  void showManualSnackbar(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.black,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      duration: const Duration(
          seconds: 3), // Duration for how long the snackbar stays
    );

    // Display the snackbar
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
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
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    heightBox(),
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      child: LinearProgressIndicator(
                        value: 1,
                        minHeight: 7,
                        borderRadius: BorderRadius.circular(10),
                        backgroundColor: AppColors.appGreyColor,
                        valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.colorEC6F25.withOpacity(0.7)),
                        // valueColor: const AlwaysStoppedAnimation<Color>(Color(0xffFF9D00)),
                      ),
                    ),
                    heightBox(height: 23),
                    if (isLoading)
                      const CircularProgressIndicator()
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (kSellController.vehicalLocation.text.isNotEmpty)
                            Text(
                              AppTexts.location,
                              style: black14w400(),
                            ),
                          if (kSellController.vehicalLocation.text.isNotEmpty)
                            const SizedBox(height: 10),
                          commonTextField(
                            prefixWidget: Image.asset(
                              Assets.iconsLocation,
                              scale: 4,
                              color: AppColors.color7B6F72,
                            ),
                            onChange: (value) {
                              setState(() {});
                            },
                            controller: kSellController.vehicalLocation,
                          ),
                        ],
                      ),
                    heightBox(height: 15),
                    if (kSellController.kmsDriven.text.isNotEmpty)
                      Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppTexts.kmsDriven,
                            style: black14w400(),
                          )),
                    if (kSellController.kmsDriven.text.isNotEmpty)
                      const SizedBox(
                        height: 10,
                      ),
                    commonTextField(
                      onChange: (value) {
                        setState(() {});
                      },
                      prefixWidget: Image.asset(
                        Assets.iconsKmsDriven,
                        scale: 30,
                        color: AppColors.color7B6F72,
                      ),
                      suffixIcon: Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        height: 10,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.colorEC6F25,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "Kms",
                          style: white12w500(),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      hint: AppTexts.kmsDriven,
                      controller: kSellController.kmsDriven,
                    ),
                    heightBox(height: 15),
                    if (kSellController.loadingCapacity.text.isNotEmpty)
                      Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppTexts.loadingCapacity,
                            style: black14w400(),
                          )),
                    if (kSellController.loadingCapacity.text.isNotEmpty)
                      const SizedBox(
                        height: 10,
                      ),
                    commonTextField(
                      onChange: (value) {
                        setState(() {});
                      },
                      prefixWidget: Image.asset(
                        Assets.iconsLoadingCapacity,
                        scale: 25,
                        color: AppColors.color7B6F72,
                      ),
                      keyboardType: TextInputType.number,
                      hint: AppTexts.loadingCapacity,
                      controller: kSellController.loadingCapacity,
                      suffixIcon: Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        height: 10,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.colorEC6F25,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "Kg",
                          style: white12w500(),
                        ),
                      ),
                    ),
                    heightBox(height: 15),
                    if (kSellController.seatingCapacity.text.isNotEmpty)
                      Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppTexts.seatingCapacity,
                            style: black14w400(),
                          )),
                    if (kSellController.seatingCapacity.text.isNotEmpty)
                      const SizedBox(
                        height: 10,
                      ),
                    commonTextField(
                      onChange: (value) {
                        setState(() {});
                      },
                      prefixWidget: Image.asset(
                        Assets.iconsSeat,
                        scale: 25,
                        color: AppColors.color7B6F72,
                      ),
                      keyboardType: TextInputType.number,
                      hint: AppTexts.seatingCapacity,
                      controller: kSellController.seatingCapacity,
                    ),
                    heightBox(height: 15),
                    if (kSellController.mileage.text.isNotEmpty)
                      Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppTexts.mileage,
                            style: black14w400(),
                          )),
                    if (kSellController.mileage.text.isNotEmpty)
                      const SizedBox(
                        height: 10,
                      ),
                    commonTextField(
                      onChange: (value) {
                        setState(() {});
                      },
                      prefixWidget: Image.asset(
                        Assets.iconsSpeedometer,
                        scale: 25,
                        color: AppColors.color7B6F72,
                      ),
                      hint: AppTexts.mileage,
                      suffixIcon: Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        height: 10,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.colorEC6F25,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "kmph",
                          style: white12w500(),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      controller: kSellController.mileage,
                    ),
                    heightBox(height: 15),
                    if (kSellController.description.text.isNotEmpty)
                      Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppTexts.description,
                            style: black14w400(),
                          )),
                    if (kSellController.description.text.isNotEmpty)
                      const SizedBox(
                        height: 10,
                      ),
                    commonTextField(
                      onChange: (value) {
                        setState(() {});
                      },
                      implementValidation: false,
                      maxLine: 5,
                      hint: AppTexts.anyExtraInfo,
                      controller: kSellController.description,
                    ),
                    heightBox(height: 50),
                    nextButton(
                      onTap: () {
                        if (formKey.currentState?.validate() ?? false) {
                          Get.to(() => const PickVehicleImageScreen());
                        }
                      },
                      title: AppTexts.next,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
