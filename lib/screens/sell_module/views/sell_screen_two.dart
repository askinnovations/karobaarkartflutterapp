import 'dart:ffi';

import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/sell_module/views/sell_screen_three.dart';
import '../../../utils/utils.dart';

class SellScreenTwo extends StatefulWidget {
  const SellScreenTwo({super.key});

  @override
  State<SellScreenTwo> createState() => _SellScreenTwoState();
}

class _SellScreenTwoState extends State<SellScreenTwo> {
  RxBool isFitnessSelect = false.obs;
  RxBool isInsuranceSelect = false.obs;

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
              child: Column(
                children: [
                  heightBox(),
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    child: LinearProgressIndicator(
                      value: 0.66,
                      minHeight: 7,
                      borderRadius: BorderRadius.circular(10),
                      backgroundColor: AppColors.appGreyColor,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.colorEC6F25.withOpacity(0.7)),
                      // valueColor: const AlwaysStoppedAnimation<Color>(Color(0xffFF9D00)),
                    ),
                  ),
                  heightBox(height: 50),
                  if (kSellController.manufacturingYear.isNotEmpty)
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppTexts.yearOfManufacturing,
                          style: black14w400(),
                        )),
                  if (kSellController.manufacturingYear.isNotEmpty) heightBox(height: 7),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.colorF7F8F8,
                    ),
                    child: getDropDownField(
                      selectionData: [
                        "2024",
                        "2023",
                        "2022",
                        "2021",
                        "2020",
                        "2019",
                        "2018",
                        "2017",
                        "2016",
                        "2015",
                        "2014",
                        "2013",
                        "2012",
                        "2011",
                        "2010",
                      ],
                      callback: (value) {
                        setState(() {
                          kSellController.manufacturingYear.value = value;
                        });
                      },
                      filledColor: AppColors.primaryColor,
                      hint: AppTexts.selectYearOfManufacturing,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 10.0, right: 10),
                        child: Image.asset(
                          Assets.iconsUpcoming,
                          scale: 4,
                          color: AppColors.color7B6F72,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  heightBox(),
                  if (kSellController.modelName.isNotEmpty)
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppTexts.modelName,
                          style: black14w400(),
                        )),
                  if (kSellController.modelName.isNotEmpty) heightBox(height: 7),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.colorF7F8F8,
                    ),
                    child: getDropDownField(
                      selectionData: kSellController.allVehicleNameByBrandList,
                      callback: (value) {
                        setState(() {
                          // kSellController.allVehicleNameByBrandList.map((e) {
                          //   return e.modelName == value ? kSellController.modelName.value = e.Id ?? '' : null ;
                          // });
                          for (var element in kSellController.allVehicleByBrandList) {
                            if (element.modelName == value) {
                              kSellController.modelName.value = element.Id ?? '';
                            }
                          }
                          kSellController.modelId.value = value;
                          showLog(" kSellController.modelName.value ====> ${kSellController.modelName.value}");
                        });
                      },
                      filledColor: AppColors.primaryColor,
                      hint: AppTexts.selectYourModel,
                      prefixIcon: Image.asset(
                        Assets.iconsHeavyTruck,
                        scale: 4,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  heightBox(),
                  if (isInsuranceSelect.value)
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppTexts.insurance,
                          style: black14w400(),
                        )),
                  if (isInsuranceSelect.value) heightBox(height: 7),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.colorF7F8F8,
                    ),
                    child: getDropDownField(
                      // selectionData: ['Valid', 'false'],
                      selectionData: ['Valid', 'Not Valid'],
                      callback: (value) {
                        setState(() {
                          isInsuranceSelect.value = true;
                          if (value == "Valid") {
                            kSellController.insurance.value = "valid";
                          } else {
                            kSellController.insurance.value = "notvalid";
                          }
                        });
                      },
                      filledColor: AppColors.primaryColor,
                      hint: AppTexts.insurance,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8),
                        child: Image.asset(
                          Assets.iconsInsurence,
                          scale: 25,
                          color: const Color(0xff7B6F72),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  heightBox(),
                  if (kSellController.fuelType.isNotEmpty)
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppTexts.fuelType,
                          style: black14w400(),
                        )),
                  if (kSellController.fuelType.isNotEmpty) heightBox(height: 7),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.colorF7F8F8,
                    ),
                    child: getDropDownField(
                      selectionData: ['Petrol', 'Diesel'],
                      callback: (value) {
                        setState(() {
                          if (value == 'Petrol') {
                            kSellController.fuelType.value = "petrol";
                          } else {
                            kSellController.fuelType.value = "diesel";
                          }
                        });
                      },
                      filledColor: AppColors.primaryColor,
                      hint: AppTexts.selectFuelType,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8),
                        child: Image.asset(
                          Assets.iconsFuel,
                          scale: 25,
                          color: const Color(0xff7B6F72),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  heightBox(),
                  if (kSellController.tyreHealth.isNotEmpty)
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppTexts.tyreHealth,
                          style: black14w400(),
                        )),
                  if (kSellController.tyreHealth.isNotEmpty) heightBox(height: 7),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.colorF7F8F8,
                    ),
                    child: getDropDownField(
                      selectionData: [
                        "100%",
                        "75%",
                        "50%",
                        "25%",
                      ],
                      callback: (value) {
                        setState(() {
                          kSellController.tyreHealth.value = value;
                        });
                      },
                      filledColor: AppColors.primaryColor,
                      hint: AppTexts.selectTyreHealth,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8),
                        child: Image.asset(
                          Assets.iconsTire,
                          scale: 25,
                          color: const Color(0xff7B6F72),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  heightBox(),
                  if (kSellController.bodyType.isNotEmpty)
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppTexts.bodyType,
                          style: black14w400(),
                        )),
                  if (kSellController.bodyType.isNotEmpty) heightBox(height: 7),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.colorF7F8F8,
                    ),
                    child: getDropDownField(
                      selectionData: ['Chassis', 'Half Body', 'Full Body', 'High Build', 'Container'],
                      // selectionData: ['chassis', 'halfbody', 'fullbody', 'highbuild', 'container'],
                      callback: (value) {
                        setState(() {
                          if (value == "Chassis") {
                            kSellController.bodyType.value = "chassis";
                          } else if (value == "Half Body") {
                            kSellController.bodyType.value = "halfbody";
                          } else if (value == "Full Body") {
                            kSellController.bodyType.value = "fullbody";
                          } else if (value == "High Build") {
                            kSellController.bodyType.value = "highbuild";
                          } else {
                            kSellController.bodyType.value = "container";
                          }
                        });
                      },
                      filledColor: AppColors.primaryColor,
                      hint: AppTexts.selectBodyType,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8),
                        child: Image.asset(
                          Assets.iconsVehicleType,
                          scale: 25,
                          color: const Color(0xff7B6F72),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  heightBox(),
                  if (isFitnessSelect.value)
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppTexts.fitness,
                          style: black14w400(),
                        )),
                  if (isFitnessSelect.value) heightBox(height: 7),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.colorF7F8F8,
                    ),
                    child: getDropDownField(
                      // selectionData: ['true', 'false'],
                      selectionData: ['Valid', 'Not Valid'],
                      callback: (value) {
                        setState(() {
                          isFitnessSelect.value = true;
                          if (value == "Valid") {
                            kSellController.fitness.value = "valid";
                          } else {
                            kSellController.fitness.value = "notvalid";
                          }
                        });
                      },
                      filledColor: AppColors.primaryColor,
                      hint: AppTexts.selectFitness,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8),
                        child: Image.asset(
                          Assets.iconsVihicaleFitness,
                          scale: 25,
                          color: const Color(0xff7B6F72),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintStyle: black14w400().copyWith(color: const Color(0xffADA4A5)),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent, width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  heightBox(height: 25),
                  nextButton(
                    onTap: () {
                      if (kSellController.manufacturingYear.value.isNotEmpty &&
                          kSellController.modelName.value.isNotEmpty &&
                          isFitnessSelect.value &&
                          kSellController.fuelType.value.isNotEmpty &&
                          kSellController.tyreHealth.value.isNotEmpty &&
                          kSellController.bodyType.value.isNotEmpty &&
                          isInsuranceSelect.value) {
                        Get.to(() => const SellScreenThree());
                      } else {
                        showSnackBar(title: "Failed", message: "Please Select Value First");
                      }
                    },
                    title: AppTexts.next,
                  ),
                ],
              ),
            ),
          );
        });
  }
}
