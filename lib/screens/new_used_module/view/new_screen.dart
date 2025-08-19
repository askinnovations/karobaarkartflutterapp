// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:karobarkart/screens/new_used_module/view/newdetailsscreen.dart';
// import '../../../generated/assets.dart';
// import '../../../utils/utils.dart';
// import 'used_vehicle_detail.dart';

// class NewVehicleScreen extends StatefulWidget {
//   const NewVehicleScreen({super.key});

//   @override
//   State<NewVehicleScreen> createState() => _NewVehicleScreenState();
// }

// class _NewVehicleScreenState extends State<NewVehicleScreen> {
//   RxBool idFilterApply = false.obs;
//   RxBool selectedBudget = true.obs;
//   RxString selectedValue = "Below ₹2,00,000".obs;
//   RxString loadingCapacity = "1000".obs;
//   RxString seatingCapacity = "2".obs;
//   RxString loadingCapacityTitle = "Below 1000".obs;
//   RxString brandID = "".obs;
//   RxString brandPrice = "".obs;
//   int selectedIndex3 = 0;
//   final List<String> filterList = [
//     'Pricing',
//     AppTexts.fuelType,
//     AppTexts.loadingCapacity,
//     AppTexts.seatingCapacity,
//   ];

//   RxList<CheckBoxListTileModel> allFilterList = <CheckBoxListTileModel>[].obs;
//   RxList<String> filterOne = <String>["High To Low", "Low To High"].obs;
//   RxList<CheckBoxListTileModel> selectedFilterList =
//       <CheckBoxListTileModel>[].obs;

//   RxBool isPetrol = false.obs;
//   RxBool cleanShower = false.obs;
//   RxBool cleanDishes = false.obs;
//   RxBool wipeDownCounter = false.obs;
//   RxBool sweepFloor = false.obs;
//   RxBool takeOutTrash = false.obs;

//   ScrollController scrollController = ScrollController();

//   pagination() {
//     if (scrollController.position.pixels >=
//         scrollController.position.maxScrollExtent - 1000) {
//       if (kHomeController.getAllNewVehicalCallNextPageApi.value &&
//           !kHomeController.getAllNewVehicalLoading.value) {
//         kHomeController.getAllNewVehicalCurrentPage.value++;
//         kHomeController.getScrappingCall();
//       }
//     }
//   }

//   @override
//   void initState() {
//     kHomeController.getScrappingCall();
//     allFilterList.addAll([
//       CheckBoxListTileModel(title: "Make bed", isCheck: cleanShower.value),
//       CheckBoxListTileModel(title: "Vacuum floor", isCheck: cleanDishes.value),
//       CheckBoxListTileModel(
//           title: "Dust furniture", isCheck: wipeDownCounter.value),
//       CheckBoxListTileModel(title: "Empty trash", isCheck: sweepFloor.value),
//       CheckBoxListTileModel(
//           title: "Turn off lights", isCheck: takeOutTrash.value),
//     ]);
//     scrollController.addListener(pagination);
//     super.initState();
//   }

//   @override
//   void dispose() {
//     scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       stream: kHomeController.isEnglish.stream,
//       builder: (context, snapshot) {
//         return Scaffold(
//           backgroundColor: Colors.white,
//           appBar: AppBar(
//             backgroundColor: Colors.white,
//             title: Text(
//               AppTexts.searchNewVehicle,
//               style: primary14w600(),
//             ),
//             leading: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: InkWell(
//                 onTap: () {
//                   Get.back();
//                 },
//                 child: const Icon(
//                   Icons.arrow_back_ios,
//                   size: 18,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//             elevation: 0,
//             titleSpacing: 0,
//             automaticallyImplyLeading: false,
//             actions: [
//               Padding(
//                 padding: const EdgeInsets.only(right: 18.0),
//                 child: InkWell(
//                   onTap: () {
//                     openBottomSheet1();
//                   },
//                   child: const Icon(
//                     Icons.filter_list_outlined,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           body: StreamBuilder(
//             stream: kHomeController.allNewVehicleList.stream,
//             builder: (context, snapshot) {
//               return StreamBuilder(
//                 stream: idFilterApply.stream,
//                 builder: (context, snapshot) {
//                   return StreamBuilder(
//                     stream: kHomeController.allPriceRangeNewVehicleList.stream,
//                     builder: (context, snapshot) {
//                       return SingleChildScrollView(
//                         controller: scrollController,
//                         child: Column(
//                           children: [
//                             Container(
//                               margin:
//                                   const EdgeInsets.only(left: 30, right: 30),
//                               height: Get.height * 0.32,
//                               width: Get.width,
//                               color: AppColors.white,
//                               padding: const EdgeInsets.only(
//                                 top: 20,
//                                 left: 10,
//                                 right: 10,
//                               ),
//                               child: Column(
//                                 children: [
//                                   Text(
//                                     AppTexts.findYourRightCar,
//                                     style: black14w600(),
//                                   ),
//                                   StreamBuilder(
//                                     stream: selectedBudget.stream,
//                                     builder: (context, snapshot) {
//                                       return Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.center,
//                                         children: [
//                                           IconButton(
//                                             onPressed: () {
//                                               selectedValue.value =
//                                                   "Below ₹2,00,000";
//                                               brandPrice.value = "0 - 2,00,000";
//                                               selectedBudget.value = true;
//                                               kHomeController
//                                                   .allPriceRangeNewVehicleList
//                                                   .clear();
//                                             },
//                                             icon: Icon(
//                                               selectedBudget.value
//                                                   ? Icons
//                                                       .radio_button_checked_sharp
//                                                   : Icons.radio_button_off,
//                                               color: selectedBudget.value
//                                                   ? const Color(0xFFEC6F25)
//                                                   : AppColors.black,
//                                             ),
//                                           ),
//                                           Text(
//                                             AppTexts.buyBudget,
//                                             style: black12w400(),
//                                           ),
//                                           widthBox(width: 5),
//                                           IconButton(
//                                             padding: const EdgeInsets.symmetric(
//                                                 horizontal: 5, vertical: 2),
//                                             onPressed: () {
//                                               selectedBudget.value = false;
//                                               for (var element
//                                                   in kSellController
//                                                       .allVehicleBrandList) {
//                                                 if (element.brandName ==
//                                                     kSellController
//                                                         .allVehicleBrandNameForFilterList
//                                                         .first) {
//                                                   selectedValue.value =
//                                                       element.brandName ?? '';
//                                                   brandID.value =
//                                                       element.Id ?? '';
//                                                 }
//                                               }
//                                               kHomeController
//                                                   .allPriceRangeNewVehicleList
//                                                   .clear();
//                                             },
//                                             icon: Icon(
//                                               selectedBudget.value
//                                                   ? Icons.radio_button_off
//                                                   : Icons
//                                                       .radio_button_checked_sharp,
//                                               color: selectedBudget.value
//                                                   ? AppColors.black
//                                                   : const Color(0xFFEC6F25),
//                                             ),
//                                           ),
//                                           Text(
//                                             AppTexts.buyBrand,
//                                             style: black12w400(),
//                                           ),
//                                           widthBox(),
//                                         ],
//                                       );
//                                     },
//                                   ),
//                                   heightBox(height: 5),
//                                   StreamBuilder(
//                                     stream: selectedBudget.stream,
//                                     builder: (context, snapshot) {
//                                       return selectedBudget.value
//                                           ? Container(
//                                               height: 50,
//                                               width: double.infinity,
//                                               decoration: BoxDecoration(
//                                                 borderRadius:
//                                                     BorderRadius.circular(15),
//                                                 border: Border.all(
//                                                     color:
//                                                         AppColors.colorC4C4C4,
//                                                     width: 1),
//                                               ),
//                                               child: getDropDownField(
//                                                 selectionData: [
//                                                   "Below ₹2,00,000",
//                                                   "₹2,00,000 - ₹5,00,000",
//                                                   "₹5,00,000 - ₹10,00,000",
//                                                   "Up-to ₹10,00,000",
//                                                 ],
//                                                 selectedValue:
//                                                     selectedValue.value,
//                                                 textStyle: black14w400(),
//                                                 callback: (value) {
//                                                   selectedValue.value = value;
//                                                   if (value ==
//                                                       "Below ₹2,00,000") {
//                                                     brandPrice.value =
//                                                         "0 - 2,00,000";
//                                                   }
//                                                   if (value ==
//                                                       "₹2,00,000 - ₹5,00,000") {
//                                                     brandPrice.value =
//                                                         "2,00,000 - 5,00,000";
//                                                   }
//                                                   if (value ==
//                                                       "₹5,00,000 - ₹10,00,000") {
//                                                     brandPrice.value =
//                                                         "5,00,000 - 10,00,000";
//                                                   }
//                                                   if (value ==
//                                                       "Up-to ₹10,00,000") {
//                                                     brandPrice.value =
//                                                         "10,00,000 - 1,00,00,000";
//                                                   }
//                                                 },
//                                                 filledColor:
//                                                     AppColors.primaryColor,
//                                                 hint: AppTexts.filter,
//                                                 contentPadding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 10),
//                                                 hintStyle: black14w400()
//                                                     .copyWith(
//                                                         color: AppColors
//                                                             .colorC4C4C4),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: const BorderSide(
//                                                       color: Colors.transparent,
//                                                       width: 0.5),
//                                                   borderRadius:
//                                                       BorderRadius.circular(
//                                                           10.0),
//                                                 ),
//                                               ),
//                                             )
//                                           : Container(
//                                               height: 50,
//                                               width: double.infinity,
//                                               decoration: BoxDecoration(
//                                                 borderRadius:
//                                                     BorderRadius.circular(15),
//                                                 border: Border.all(
//                                                     color:
//                                                         AppColors.colorC4C4C4,
//                                                     width: 1),
//                                               ),
//                                               child: getDropDownField(
//                                                 textStyle: black14w400(),
//                                                 selectionData: kSellController
//                                                     .allVehicleBrandNameForFilterList,
//                                                 callback: (value) {
//                                                   setState(() {
//                                                     for (var element
//                                                         in kSellController
//                                                             .allVehicleBrandList) {
//                                                       if (element.brandName ==
//                                                           value) {
//                                                         selectedValue.value =
//                                                             element.brandName ??
//                                                                 '';
//                                                         brandID.value =
//                                                             element.Id ?? '';
//                                                       }
//                                                     }
//                                                   });
//                                                 },
//                                                 selectedValue:
//                                                     selectedValue.value,
//                                                 filledColor:
//                                                     AppColors.primaryColor,
//                                                 hint: AppTexts.filter,
//                                                 contentPadding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 10),
//                                                 hintStyle: black14w400()
//                                                     .copyWith(
//                                                         color: AppColors
//                                                             .colorC4C4C4),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: const BorderSide(
//                                                       color: Colors.transparent,
//                                                       width: 0.5),
//                                                   borderRadius:
//                                                       BorderRadius.circular(
//                                                           10.0),
//                                                 ),
//                                               ),
//                                             );
//                                     },
//                                   ),
//                                   heightBox(height: 12),
//                                   InkWell(
//                                     onTap: () {
//                                       idFilterApply.value = true;
//                                       if (selectedBudget.value) {
//                                         List<String> values = brandPrice.value
//                                             .replaceAll(",", "")
//                                             .split(" - ");
//                                         kHomeController
//                                             .getAllPriceRangeVehicalApiCall(
//                                           minPrice: values[0],
//                                           maxPrice: values[1],
//                                           callBack: () {
//                                             idFilterApply.value = true;
//                                           },
//                                         );
//                                       } else {
//                                         kHomeController
//                                             .getAllFilterBrandVehicalApiCall(
//                                           brandName: brandID.value,
//                                           callBack: () {
//                                             idFilterApply.value = true;
//                                           },
//                                         );
//                                       }
//                                     },
//                                     child: gradientRoundedContainer(
//                                       title: AppTexts.search,
//                                       padding: const EdgeInsets.symmetric(
//                                           vertical: 10),
//                                       rounded: 15,
//                                       style: white16w500(),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             idFilterApply.value
//                                 ? kHomeController
//                                         .allPriceRangeNewVehicleList.isEmpty
//                                     ? SizedBox(
//                                         height: Get.height * 0.5,
//                                         width: double.infinity,
//                                         child: Center(
//                                           child: Text(AppTexts.noDataFound),
//                                         ),
//                                       )
//                                     : ListView.builder(
//                                         itemCount: kHomeController
//                                             .allPriceRangeNewVehicleList.length,
//                                         padding: const EdgeInsets.all(8.0)
//                                             .copyWith(
//                                                 bottom: 25,
//                                                 left: 20,
//                                                 right: 20,
//                                                 top: 0),
//                                         shrinkWrap: true,
//                                         physics: const BouncingScrollPhysics(),
//                                         itemBuilder: (context, index) {
//                                           RxList<String> images =
//                                               <String>[].obs;
//                                           final coverImage = kHomeController
//                                                   .allPriceRangeNewVehicleList[
//                                                       index]
//                                                   .modelCoverImage ??
//                                               '';
//                                           print(
//                                               "Model Cover Image: $coverImage");
//                                           if (coverImage.isNotEmpty &&
//                                               coverImage != "N/A" &&
//                                               Uri.tryParse(coverImage)
//                                                       ?.hasAuthority ==
//                                                   true) {
//                                             images.add(coverImage);
//                                           }
//                                           if (kHomeController
//                                                   .allPriceRangeNewVehicleList[
//                                                       index]
//                                                   .modelMultiImages
//                                                   ?.isNotEmpty ??
//                                               false) {
//                                             kHomeController
//                                                 .allPriceRangeNewVehicleList[
//                                                     index]
//                                                 .modelMultiImages
//                                                 ?.forEach((element) {
//                                               final img = element.img ?? '';
//                                               print("Multi Image: $img");
//                                               if (img.isNotEmpty &&
//                                                   img != "N/A" &&
//                                                   Uri.tryParse(img)
//                                                           ?.hasAuthority ==
//                                                       true) {
//                                                 images.add(img);
//                                               }
//                                             });
//                                           }
//                                           final element = kHomeController
//                                                   .allPriceRangeNewVehicleList[
//                                               index];
//                                           return Padding(
//                                             padding: const EdgeInsets.only(
//                                                 bottom: 10),
//                                             child: InkWell(
//                                               onTap: () {
//                                                 // Get.to(() => UsedVehicleScreen( //ye old screen thi jo comman use hui thi all screens ke liye
//                                                 Get.to(
//                                                     () => NewUsedVehicleScreen(
//                                                           isFromWishlist: false,
//                                                           viewAllData: element,
//                                                         ));
//                                               },
//                                               child: Container(
//                                                 decoration: BoxDecoration(
//                                                   color: AppColors.colorF5F5F5,
//                                                   borderRadius:
//                                                       BorderRadius.circular(15),
//                                                 ),
//                                                 child: Column(
//                                                   children: [
//                                                     Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               top: 12.0,
//                                                               left: 12,
//                                                               right: 12),
//                                                       child: Row(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Column(
//                                                             crossAxisAlignment:
//                                                                 CrossAxisAlignment
//                                                                     .start,
//                                                             children: [
//                                                               Text(
//                                                                 element.modelName
//                                                                         ?.modelName ??
//                                                                     '',
//                                                                 style:
//                                                                     primary16w600(),
//                                                               ),
//                                                               Text(
//                                                                 element.brandId
//                                                                         ?.brandName ??
//                                                                     element
//                                                                         .Id ??
//                                                                     'Unknown Brand',
//                                                                 style: black14w400()
//                                                                     .copyWith(
//                                                                         color: AppColors
//                                                                             .colorC4C4C4),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     heightBox(height: 10),
//                                                     Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               left: 12.0),
//                                                       child: Row(
//                                                         children: [
//                                                           Expanded(
//                                                             child: SizedBox(
//                                                               height: 120,
//                                                               child: images
//                                                                       .isNotEmpty
//                                                                   ? ListView
//                                                                       .builder(
//                                                                       itemCount:
//                                                                           images
//                                                                               .length,
//                                                                       shrinkWrap:
//                                                                           true,
//                                                                       primary:
//                                                                           false,
//                                                                       scrollDirection:
//                                                                           Axis.horizontal,
//                                                                       itemBuilder:
//                                                                           (context,
//                                                                               index) {
//                                                                         final imageUrl =
//                                                                             images[index];
//                                                                         return Container(
//                                                                           height:
//                                                                               120,
//                                                                           width:
//                                                                               160,
//                                                                           margin: const EdgeInsets
//                                                                               .only(
//                                                                               right: 15),
//                                                                           decoration:
//                                                                               BoxDecoration(
//                                                                             color:
//                                                                                 AppColors.white,
//                                                                             borderRadius:
//                                                                                 BorderRadius.circular(15),
//                                                                           ),
//                                                                           child:
//                                                                               getNetworkImage(
//                                                                             url:
//                                                                                 imageUrl,
//                                                                             height:
//                                                                                 120,
//                                                                             width:
//                                                                                 160,
//                                                                             fit:
//                                                                                 BoxFit.fill,
//                                                                             errorFit:
//                                                                                 BoxFit.fill,
//                                                                             borderRadius:
//                                                                                 15,
//                                                                             showCircularProgressIndicator:
//                                                                                 true,
//                                                                           ),
//                                                                         );
//                                                                       },
//                                                                     )
//                                                                   : Center(
//                                                                       child:
//                                                                           Text(
//                                                                         AppTexts
//                                                                             .noImageSelected,
//                                                                         style:
//                                                                             black14w400(),
//                                                                       ),
//                                                                     ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     heightBox(height: 12),
//                                                     Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               bottom: 12.0,
//                                                               left: 12,
//                                                               right: 12),
//                                                       child: Row(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         children: [
//                                                           Row(
//                                                             children: [
//                                                               Text(
//                                                                 "${AppTexts.price} : ",
//                                                                 style: black12w400()
//                                                                     .copyWith(
//                                                                         color: AppColors
//                                                                             .color7B6F72),
//                                                               ),
//                                                               Image.asset(
//                                                                 Assets
//                                                                     .iconsRupee,
//                                                                 scale: 4,
//                                                               ),
//                                                               Text(
//                                                                 " ${element.sellingPrice?.toString() ?? 'N/A'}",
//                                                                 style: black14w500()
//                                                                     .copyWith(
//                                                                         color: AppColors
//                                                                             .colorEC6F25),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                           Row(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .end,
//                                                             children: [
//                                                               Text(
//                                                                 "${AppTexts.fuelType} : ",
//                                                                 style: black12w400()
//                                                                     .copyWith(
//                                                                         color: AppColors
//                                                                             .color7B6F72),
//                                                               ),
//                                                               Text(
//                                                                 element.fuelType ??
//                                                                     'N/A',
//                                                                 style: black14w500()
//                                                                     .copyWith(
//                                                                         color: AppColors
//                                                                             .colorEC6F25),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       )
//                                 : kHomeController.allNewVehicleList.isEmpty
//                                     ? SizedBox(
//                                         height: Get.height * 0.5,
//                                         width: double.infinity,
//                                         child: Center(
//                                           child: Text(AppTexts.noDataFound),
//                                         ),
//                                       )
//                                     : GridView.builder(
//                                         itemCount: kHomeController
//                                             .allNewVehicleList.length,
//                                         padding: const EdgeInsets.all(12),
//                                         shrinkWrap: true,
//                                         physics: const BouncingScrollPhysics(),
//                                         gridDelegate:
//                                             const SliverGridDelegateWithFixedCrossAxisCount(
//                                           crossAxisCount: 2, // प्रति row 2 item
//                                           crossAxisSpacing: 12,
//                                           mainAxisSpacing: 12,
//                                           childAspectRatio:
//                                               0.75, // card का ratio set
//                                         ),
//                                         itemBuilder: (context, index) {
//                                           RxList<String> images =
//                                               <String>[].obs;
//                                           final element = kHomeController
//                                               .allNewVehicleList[index];
//                                           final coverImage =
//                                               element.modelCoverImage ?? '';

//                                           if (coverImage.isNotEmpty &&
//                                               coverImage != "N/A" &&
//                                               Uri.tryParse(coverImage)
//                                                       ?.hasAuthority ==
//                                                   true) {
//                                             images.add(coverImage);
//                                           }
//                                           if (element.modelMultiImages
//                                                   ?.isNotEmpty ??
//                                               false) {
//                                             element.modelMultiImages
//                                                 ?.forEach((e) {
//                                               final img = e.img ?? '';
//                                               if (img.isNotEmpty &&
//                                                   img != "N/A" &&
//                                                   Uri.tryParse(img)
//                                                           ?.hasAuthority ==
//                                                       true) {
//                                                 images.add(img);
//                                               }
//                                             });
//                                           }

//                                           return InkWell(
//                                             onTap: () {
//                                               Get.to(() => NewUsedVehicleScreen(
//                                                     isFromWishlist: false,
//                                                     viewAllData: element,
//                                                   ));
//                                             },
//                                             child: Container(
//                                               decoration: BoxDecoration(
//                                                 color: AppColors.colorF5F5F5,
//                                                 borderRadius:
//                                                     BorderRadius.circular(15),
//                                               ),
//                                               child: Column(
//                                                 children: [
//                                                   Expanded(
//                                                     child: ClipRRect(
//                                                       borderRadius:
//                                                           const BorderRadius
//                                                               .vertical(
//                                                         top:
//                                                             Radius.circular(15),
//                                                       ),
//                                                       child: images.isNotEmpty
//                                                           ? AspectRatio(
//                                                               aspectRatio: 16 /
//                                                                   9, // ya 4/3 jo bhi ratio chahiye
//                                                               child: ClipRRect(
//                                                                 borderRadius:
//                                                                     BorderRadius
//                                                                         .circular(
//                                                                             12),
//                                                                 child: images
//                                                                             .isNotEmpty &&
//                                                                         images
//                                                                             .first
//                                                                             .isNotEmpty
//                                                                     ? getNetworkImage(
//                                                                         url: images
//                                                                             .first,
//                                                                         fit: BoxFit
//                                                                             .cover, // contain / cover / fill check karke use karo
//                                                                         showCircularProgressIndicator:
//                                                                             true,
//                                                                       )
//                                                                     : Image
//                                                                         .asset(
//                                                                         "assets/images/placeholder.png",
//                                                                         fit: BoxFit
//                                                                             .cover,
//                                                                       ),
//                                                               ),
//                                                             )
//                                                           : Container(
//                                                               color: Colors.grey
//                                                                   .shade300,
//                                                               child:
//                                                                   const Center(
//                                                                 child: Icon(
//                                                                     Icons
//                                                                         .image_not_supported,
//                                                                     size: 50,
//                                                                     color: Colors
//                                                                         .grey),
//                                                               ),
//                                                             ),
//                                                     ),
//                                                   ),

//                                                   // 🔹 Info Section
//                                                   Padding(
//                                                     padding:
//                                                         const EdgeInsets.all(
//                                                             8.0),
//                                                     child: Column(
//                                                       crossAxisAlignment:
//                                                           CrossAxisAlignment
//                                                               .center,
//                                                       children: [
//                                                         Text(
//                                                           element.brand ?? "",
//                                                           style:
//                                                               primary16w600(),
//                                                           textAlign:
//                                                               TextAlign.center,
//                                                           maxLines: 1,
//                                                           overflow: TextOverflow
//                                                               .ellipsis,
//                                                         ),
//                                                         Text(
//                                                           element.sellStatus ??
//                                                               element
//                                                                   .location ??
//                                                               'Unknown Brand',
//                                                           style: black14w400()
//                                                               .copyWith(
//                                                                   color: AppColors
//                                                                       .colorC4C4C4),
//                                                           textAlign:
//                                                               TextAlign.center,
//                                                           maxLines: 1,
//                                                           overflow: TextOverflow
//                                                               .ellipsis,
//                                                         ),
//                                                         const SizedBox(
//                                                             height: 6),
//                                                         Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .spaceBetween,
//                                                           children: [
//                                                             Row(
//                                                               children: [
//                                                                 Image.asset(
//                                                                     Assets
//                                                                         .iconsRupee,
//                                                                     scale: 4),
//                                                                 Text(
//                                                                   " ${element.sellingPrice?.toString() ?? 'N/A'}",
//                                                                   style: black14w500()
//                                                                       .copyWith(
//                                                                           color:
//                                                                               AppColors.colorEC6F25),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                             Text(
//                                                               element.fuelType ??
//                                                                   'N/A',
//                                                               style: black14w500()
//                                                                   .copyWith(
//                                                                       color: AppColors
//                                                                           .colorEC6F25),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       ),

//                             //  ListView.builder(
//                             //     itemCount: kHomeController
//                             //         .allNewVehicleList.length,
//                             //     padding: const EdgeInsets.all(8.0)
//                             //         .copyWith(
//                             //             bottom: 25,
//                             //             left: 20,
//                             //             right: 20,
//                             //             top: 0),
//                             //     shrinkWrap: true,
//                             //     physics: const BouncingScrollPhysics(),
//                             //     itemBuilder: (context, index) {
//                             //       RxList<String> images =
//                             //           <String>[].obs;
//                             //       final coverImage = kHomeController
//                             //               .allNewVehicleList[index]
//                             //               .modelCoverImage ??
//                             //           '';
//                             //       print(
//                             //           "Model Cover Image: $coverImage");
//                             //       if (coverImage.isNotEmpty &&
//                             //           coverImage != "N/A" &&
//                             //           Uri.tryParse(coverImage)
//                             //                   ?.hasAuthority ==
//                             //               true) {
//                             //         images.add(coverImage);
//                             //       }
//                             //       if (kHomeController
//                             //               .allNewVehicleList[index]
//                             //               .modelMultiImages
//                             //               ?.isNotEmpty ??
//                             //           false) {
//                             //         kHomeController
//                             //             .allNewVehicleList[index]
//                             //             .modelMultiImages
//                             //             ?.forEach((element) {
//                             //           final img = element.img ?? '';
//                             //           print("Multi Image: $img");
//                             //           if (img.isNotEmpty &&
//                             //               img != "N/A" &&
//                             //               Uri.tryParse(img)
//                             //                       ?.hasAuthority ==
//                             //                   true) {
//                             //             images.add(img);
//                             //           }
//                             //         });
//                             //       }
//                             //       final element = kHomeController
//                             //           .allNewVehicleList[index];
//                             //       return Padding(
//                             //         padding: const EdgeInsets.only(
//                             //             bottom: 10),
//                             //         child: InkWell(
//                             //           onTap: () {
//                             //             Get.to(
//                             //                 () => NewUsedVehicleScreen(
//                             //                       isFromWishlist: false,
//                             //                       viewAllData: element,
//                             //                     ));
//                             //           },
//                             //           child: Container(
//                             //             decoration: BoxDecoration(
//                             //               color: AppColors.colorF5F5F5,
//                             //               borderRadius:
//                             //                   BorderRadius.circular(15),
//                             //             ),
//                             //             child: Column(
//                             //               children: [
//                             //                 Padding(
//                             //                   padding:
//                             //                       const EdgeInsets.only(
//                             //                           top: 12.0,
//                             //                           left: 12,
//                             //                           right: 12),
//                             //                   child: Row(
//                             //                     mainAxisAlignment:
//                             //                         MainAxisAlignment
//                             //                             .spaceBetween,
//                             //                     crossAxisAlignment:
//                             //                         CrossAxisAlignment
//                             //                             .start,
//                             //                     children: [
//                             //                       Column(
//                             //                         crossAxisAlignment:
//                             //                             CrossAxisAlignment
//                             //                                 .start,
//                             //                         children: [
//                             //                           Text(
//                             //                             element.brand
//                             //                                     .toString() ??
//                             //                                 "",
//                             //                             style:
//                             //                                 primary16w600(),
//                             //                           ),
//                             //                           Text(
//                             //                             element.sellStatus ??
//                             //                                 element
//                             //                                     .Id ??
//                             //                                 'Unknown Brand',
//                             //                             style: black14w400()
//                             //                                 .copyWith(
//                             //                                     color: AppColors
//                             //                                         .colorC4C4C4),
//                             //                           ),
//                             //                         ],
//                             //                       ),
//                             //                     ],
//                             //                   ),
//                             //                 ),
//                             //                 heightBox(height: 10),
//                             //                 Padding(
//                             //                   padding:
//                             //                       const EdgeInsets.only(
//                             //                           left: 12.0),
//                             //                   child: Row(

//                             //                     children: [
//                             //                       Expanded(
//                             //                         child: SizedBox(
//                             //                           height: 120,
//                             //                           child: images
//                             //                                   .isNotEmpty
//                             //                               ? ListView
//                             //                                   .builder(
//                             //                                   itemCount:
//                             //                                       images
//                             //                                           .length,
//                             //                                   shrinkWrap:
//                             //                                       true,
//                             //                                   primary:
//                             //                                       false,
//                             //                                   scrollDirection:
//                             //                                       Axis.horizontal,
//                             //                                   itemBuilder:
//                             //                                       (context,
//                             //                                           index) {
//                             //                                     final imageUrl =
//                             //                                         images[index];
//                             //                                     return Center(
//                             //                                       child: Container(
//                             //                                         height:
//                             //                                             120,
//                             //                                         width:
//                             //                                             260,
//                             //                                         margin: const EdgeInsets
//                             //                                             .only(
//                             //                                             right: 15),
//                             //                                         decoration:
//                             //                                             BoxDecoration(
//                             //                                           color:
//                             //                                               AppColors.white,
//                             //                                           borderRadius:
//                             //                                               BorderRadius.circular(15),
//                             //                                         ),
//                             //                                         child:
//                             //                                             getNetworkImage(
//                             //                                           url:
//                             //                                               imageUrl,
//                             //                                           height:
//                             //                                               120,
//                             //                                           width:
//                             //                                               160,
//                             //                                           fit:
//                             //                                               BoxFit.fill,
//                             //                                           errorFit:
//                             //                                               BoxFit.fill,
//                             //                                           borderRadius:
//                             //                                               15,
//                             //                                           showCircularProgressIndicator:
//                             //                                               true,
//                             //                                         ),
//                             //                                       ),
//                             //                                     );
//                             //                                   },
//                             //                                 )
//                             //                               : const Center(
//                             //                                   child: Icon(
//                             //                                       Icons
//                             //                                           .image_not_supported),
//                             //                                 ),
//                             //                         ),
//                             //                       ),
//                             //                     ],
//                             //                   ),
//                             //                 ),
//                             //                 heightBox(height: 12),
//                             //                 Padding(
//                             //                   padding:
//                             //                       const EdgeInsets.only(
//                             //                           bottom: 12.0,
//                             //                           left: 12,
//                             //                           right: 12),
//                             //                   child: Row(
//                             //                     mainAxisAlignment:
//                             //                         MainAxisAlignment
//                             //                             .spaceBetween,
//                             //                     children: [
//                             //                       Row(
//                             //                         children: [
//                             //                           Text(
//                             //                             "${AppTexts.price} : ",
//                             //                             style: black12w400()
//                             //                                 .copyWith(
//                             //                                     color: AppColors
//                             //                                         .color7B6F72),
//                             //                           ),
//                             //                           Image.asset(
//                             //                             Assets
//                             //                                 .iconsRupee,
//                             //                             scale: 4,
//                             //                           ),
//                             //                           Text(
//                             //                             " ${element.sellingPrice?.toString() ?? 'N/A'}",
//                             //                             style: black14w500()
//                             //                                 .copyWith(
//                             //                                     color: AppColors
//                             //                                         .colorEC6F25),
//                             //                           ),
//                             //                         ],
//                             //                       ),
//                             //                       Row(
//                             //                         mainAxisAlignment:
//                             //                             MainAxisAlignment
//                             //                                 .end,
//                             //                         children: [
//                             //                           Text(
//                             //                             "${AppTexts.fuelType} : ",
//                             //                             style: black12w400()
//                             //                                 .copyWith(
//                             //                                     color: AppColors
//                             //                                         .color7B6F72),
//                             //                           ),
//                             //                           Text(
//                             //                             element.fuelType ?? 'N/A',
//                             //                             style: black14w500()
//                             //                                 .copyWith(
//                             //                                     color: AppColors
//                             //                                         .colorEC6F25),
//                             //                           ),
//                             //                         ],
//                             //                       ),
//                             //                     ],
//                             //                   ),
//                             //                 ),
//                             //               ],
//                             //             ),
//                             //           ),
//                             //         ),
//                             //       );
//                             //     },
//                             //   ),
//                           ],
//                         ),
//                       );
//                     },
//                   );
//                 },
//               );
//             },
//           ),
//         );
//       },
//     );
//   }

//   openBottomSheet1() {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: AppColors.transparentColor,
//       clipBehavior: Clip.antiAliasWithSaveLayer,
//       isScrollControlled: true,
//       builder: (BuildContext context) {
//         return StatefulBuilder(builder: (context, sets) {
//           return Container(
//             padding: const EdgeInsets.symmetric(horizontal: 13),
//             decoration: const BoxDecoration(
//               color: AppColors.white,
//               borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(16), topRight: Radius.circular(16)),
//             ),
//             height: MediaQuery.of(context).size.height * 0.5,
//             width: double.infinity,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 heightBox(),
//                 Container(
//                   height: 4,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     color: AppColors.colorC4C4C4,
//                     borderRadius: BorderRadius.circular(100),
//                   ),
//                 ),
//                 heightBox(height: 15),
//                 SizedBox(
//                   height: 35,
//                   child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: filterList.length,
//                     padding: const EdgeInsets.only(left: 10),
//                     itemBuilder: (BuildContext context, int index) {
//                       return GestureDetector(
//                         onTap: () {
//                           sets(() {
//                             selectedIndex3 = index;
//                           });
//                         },
//                         child: gradientContainer(
//                           condition: selectedIndex3 == index,
//                           child: Center(
//                             child: Text(
//                               filterList[index],
//                               style: black12w500().copyWith(
//                                 color: selectedIndex3 == index
//                                     ? Colors.white
//                                     : AppColors.black,
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 heightBox(),
//                 selectedIndex3 == 0
//                     ? SizedBox(
//                         height: Get.height * 0.2,
//                         child: ListView.builder(
//                           itemCount: filterOne.length,
//                           primary: false,
//                           shrinkWrap: true,
//                           padding: const EdgeInsets.symmetric(horizontal: 12),
//                           itemBuilder: (context, index) {
//                             final element = filterOne[index];
//                             return Padding(
//                               padding:
//                                   EdgeInsets.only(top: index == 0 ? 8.0 : 0),
//                               child: InkWell(
//                                 onTap: () {
//                                   if (index == 0) {
//                                     kHomeController.getPriceRangeVehicalApiCall(
//                                       category: "new",
//                                       sort: "high",
//                                       callBack: () {
//                                         Get.back();
//                                         idFilterApply.value = true;
//                                       },
//                                     );
//                                   } else {
//                                     kHomeController.getPriceRangeVehicalApiCall(
//                                       category: "new",
//                                       sort: "low",
//                                       callBack: () {
//                                         Get.back();
//                                         idFilterApply.value = true;
//                                       },
//                                     );
//                                   }
//                                 },
//                                 child: Padding(
//                                   padding:
//                                       const EdgeInsets.symmetric(vertical: 4.0),
//                                   child: ListTile(
//                                     title: Text(
//                                       element,
//                                       style: black16w400(),
//                                     ),
//                                     trailing: Icon(index == 1
//                                         ? CupertinoIcons.sort_up
//                                         : CupertinoIcons.sort_down),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       )
//                     : selectedIndex3 == 1
//                         ? Column(
//                             children: [
//                               InkWell(
//                                 onTap: () {
//                                   sets(() {
//                                     isPetrol.value = true;
//                                   });
//                                 },
//                                 child: Row(
//                                   children: [
//                                     Icon(
//                                       isPetrol.value
//                                           ? Icons.check_box
//                                           : Icons.check_box_outline_blank,
//                                       color: isPetrol.value
//                                           ? const Color(0xffEC6F25)
//                                           : AppColors.black,
//                                     ),
//                                     Text(
//                                       "  Petrol",
//                                       style: black16w400(),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               heightBox(),
//                               InkWell(
//                                 onTap: () {
//                                   sets(() {
//                                     isPetrol.value = false;
//                                   });
//                                 },
//                                 child: Row(
//                                   children: [
//                                     Icon(
//                                       !isPetrol.value
//                                           ? Icons.check_box
//                                           : Icons.check_box_outline_blank,
//                                       color: !isPetrol.value
//                                           ? const Color(0xffEC6F25)
//                                           : AppColors.black,
//                                     ),
//                                     Text(
//                                       "  Diesel",
//                                       style: black16w400(),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           )
//                         : selectedIndex3 == 2
//                             ? Column(
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         loadingCapacity.value = "1000";
//                                         loadingCapacityTitle.value =
//                                             "Below 1000";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition:
//                                           loadingCapacity.value == "1000",
//                                       title: "Below 1000",
//                                     ),
//                                   ),
//                                   heightBox(),
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         loadingCapacity.value = "2000";
//                                         loadingCapacityTitle.value =
//                                             "Below 2000";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition:
//                                           loadingCapacity.value == "2000",
//                                       title: "Below 2000",
//                                     ),
//                                   ),
//                                   heightBox(),
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         loadingCapacity.value = "5000";
//                                         loadingCapacityTitle.value =
//                                             "Below 5000";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition:
//                                           loadingCapacity.value == "5000",
//                                       title: "Below 5000",
//                                     ),
//                                   ),
//                                   heightBox(),
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         loadingCapacity.value = "7000";
//                                         loadingCapacityTitle.value =
//                                             "Below 7000";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition:
//                                           loadingCapacity.value == "7000",
//                                       title: "Below 7000",
//                                     ),
//                                   ),
//                                 ],
//                               )
//                             : Column(
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         seatingCapacity.value = "2";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition: seatingCapacity.value == "2",
//                                       title: "2",
//                                     ),
//                                   ),
//                                   heightBox(),
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         seatingCapacity.value = "4";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition: seatingCapacity.value == "4",
//                                       title: "4",
//                                     ),
//                                   ),
//                                   heightBox(),
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         seatingCapacity.value = "5";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition: seatingCapacity.value == "5",
//                                       title: "5",
//                                     ),
//                                   ),
//                                   heightBox(),
//                                   InkWell(
//                                     onTap: () {
//                                       sets(() {
//                                         seatingCapacity.value = "7";
//                                       });
//                                     },
//                                     child: commonRow(
//                                       condition: seatingCapacity.value == "7",
//                                       title: "7",
//                                     ),
//                                   ),
//                                   heightBox(),
//                                 ],
//                               ),
//                 const Spacer(),
//                 InkWell(
//                   onTap: () {
//                     kHomeController.dependentFilterApiCall(
//                       fuelType: isPetrol.value ? "petrol" : "diesel",
//                       loadingCapacity: loadingCapacity.value,
//                       seatingCapacity: seatingCapacity.value,
//                       category: 'new',
//                       callBack: () {
//                         Get.back();
//                         idFilterApply.value = true;
//                       },
//                     );
//                   },
//                   child: Padding(
//                     padding: const EdgeInsets.only(bottom: 8.0),
//                     child: gradientRoundedContainer(
//                       title: AppTexts.apply,
//                       width: double.infinity,
//                       style: white16w500(),
//                       rounded: 15,
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                     ),
//                   ),
//                 ),
//                 InkWell(
//                   onTap: () {
//                     idFilterApply.value = false;
//                     Get.back();
//                   },
//                   child: Padding(
//                     padding: const EdgeInsets.only(bottom: 8.0),
//                     child: gradientRoundedContainer(
//                       title: AppTexts.clear,
//                       width: double.infinity,
//                       style: white16w500(),
//                       rounded: 15,
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         });
//       },
//     );
//   }

//   Widget commonRow({required bool condition, required String title}) {
//     return Row(
//       children: [
//         Icon(
//           condition ? Icons.check_box : Icons.check_box_outline_blank,
//           color: condition ? const Color(0xffEC6F25) : AppColors.black,
//         ),
//         Text(
//           "  $title",
//           style: black16w400(),
//         ),
//       ],
//     );
//   }
// }

// class CheckBoxListTileModel {
//   String? title;
//   bool isCheck;

//   CheckBoxListTileModel({required this.title, required this.isCheck});
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:karobarkart/screens/new_used_module/view/newdetailsscreen.dart';
import '../../../generated/assets.dart';
import '../../../utils/utils.dart';
import 'used_vehicle_detail.dart';

class NewVehicleScreen extends StatefulWidget {
  const NewVehicleScreen({super.key});

  @override
  State<NewVehicleScreen> createState() => _NewVehicleScreenState();
}

class _NewVehicleScreenState extends State<NewVehicleScreen> {
  RxBool idFilterApply = false.obs;
  RxBool selectedBudget = true.obs;
  RxString selectedValue = "Below ₹2,00,000".obs;
  RxString loadingCapacity = "1000".obs;
  RxString seatingCapacity = "2".obs;
  RxString loadingCapacityTitle = "Below 1000".obs;
  RxString brandID = "".obs;
  RxString brandPrice = "".obs;
  RxString fuelType = "".obs;
  int selectedIndex3 = 0;
  final List<String> filterList = [
    'Pricing',
    AppTexts.fuelType,
    AppTexts.loadingCapacity,
    AppTexts.seatingCapacity,
  ];

  RxList<CheckBoxListTileModel> allFilterList = <CheckBoxListTileModel>[].obs;
  RxList<String> filterOne = <String>["High To Low", "Low To High"].obs;
  RxList<CheckBoxListTileModel> selectedFilterList =
      <CheckBoxListTileModel>[].obs;

  ScrollController scrollController = ScrollController();

  pagination() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 1000) {
      if (kHomeController.getAllNewVehicalCallNextPageApi.value &&
          !kHomeController.getAllNewVehicalLoading.value) {
        kHomeController.getAllNewVehicalCurrentPage.value++;
        kHomeController.getScrappingCall();
      }
    }
  }

  @override
  void initState() {
    super.initState();
    kHomeController.getScrappingCall();
    allFilterList.addAll([
      CheckBoxListTileModel(title: "Make bed", isCheck: false),
      CheckBoxListTileModel(title: "Vacuum floor", isCheck: false),
      CheckBoxListTileModel(title: "Dust furniture", isCheck: false),
      CheckBoxListTileModel(title: "Empty trash", isCheck: false),
      CheckBoxListTileModel(title: "Turn off lights", isCheck: false),
    ]);
    scrollController.addListener(pagination);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void applyFilters() {
    kHomeController.getAllPriceRangeVehicalApiCall(
      minPrice: brandPrice.value.split(" - ")[0].replaceAll(",", ""),
      maxPrice: brandPrice.value.split(" - ")[1].replaceAll(",", ""),
      callBack: () {
        idFilterApply.value = true;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: kHomeController.isEnglish.stream,
      builder: (context, snapshot) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Text(
              AppTexts.searchNewVehicle,
              style: primary14w600(),
            ),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () => Get.back(),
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
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 18.0),
                child: InkWell(
                  onTap: openBottomSheet1,
                  child: const Icon(
                    Icons.filter_list_outlined,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          body: StreamBuilder(
            stream: kHomeController.allNewVehicleList.stream,
            builder: (context, snapshot) {
              return StreamBuilder(
                stream: idFilterApply.stream,
                builder: (context, snapshot) {
                  return StreamBuilder(
                    stream: kHomeController.allPriceRangeNewVehicleList.stream,
                    builder: (context, snapshot) {
                      return SingleChildScrollView(
                        controller: scrollController,
                        child: Column(
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(left: 30, right: 30),
                              height: Get.height * 0.32,
                              width: Get.width,
                              color: AppColors.white,
                              padding: const EdgeInsets.only(
                                top: 20,
                                left: 10,
                                right: 10,
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    AppTexts.findYourRightCar,
                                    style: black14w600(),
                                  ),
                                  StreamBuilder(
                                    stream: selectedBudget.stream,
                                    builder: (context, snapshot) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          IconButton(
                                            onPressed: () {
                                              selectedValue.value =
                                                  "Below ₹2,00,000";
                                              brandPrice.value = "0 - 2,00,000";
                                              brandID.value = "";
                                              selectedBudget.value = true;
                                              kHomeController
                                                  .allPriceRangeNewVehicleList
                                                  .clear();
                                              applyFilters();
                                            },
                                            icon: Icon(
                                              selectedBudget.value
                                                  ? Icons
                                                      .radio_button_checked_sharp
                                                  : Icons.radio_button_off,
                                              color: selectedBudget.value
                                                  ? const Color(0xFFEC6F25)
                                                  : AppColors.black,
                                            ),
                                          ),
                                          Text(
                                            AppTexts.buyBudget,
                                            style: black12w400(),
                                          ),
                                          widthBox(width: 5),
                                          IconButton(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5, vertical: 2),
                                            onPressed: () {
                                              selectedBudget.value = false;
                                              brandPrice.value = "";
                                              for (var element
                                                  in kSellController
                                                      .allVehicleBrandList) {
                                                if (element.brandName ==
                                                    kSellController
                                                        .allVehicleBrandNameForFilterList
                                                        .first) {
                                                  selectedValue.value =
                                                      element.brandName ?? '';
                                                  brandID.value =
                                                      element.Id ?? '';
                                                }
                                              }
                                              kHomeController
                                                  .allPriceRangeNewVehicleList
                                                  .clear();
                                              applyFilters();
                                            },
                                            icon: Icon(
                                              selectedBudget.value
                                                  ? Icons.radio_button_off
                                                  : Icons
                                                      .radio_button_checked_sharp,
                                              color: selectedBudget.value
                                                  ? AppColors.black
                                                  : const Color(0xFFEC6F25),
                                            ),
                                          ),
                                          Text(
                                            AppTexts.buyBrand,
                                            style: black12w400(),
                                          ),
                                          widthBox(),
                                        ],
                                      );
                                    },
                                  ),
                                  heightBox(height: 5),
                                  StreamBuilder(
                                    stream: selectedBudget.stream,
                                    builder: (context, snapshot) {
                                      return selectedBudget.value
                                          ? Container(
                                              height: 50,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                    color:
                                                        AppColors.colorC4C4C4,
                                                    width: 1),
                                              ),
                                              child: getDropDownField(
                                                selectionData: [
                                                  "Below ₹2,00,000",
                                                  "₹2,00,000 - ₹5,00,000",
                                                  "₹5,00,000 - ₹10,00,000",
                                                  "Up-to ₹10,00,000",
                                                ],
                                                selectedValue:
                                                    selectedValue.value,
                                                textStyle: black14w400(),
                                                callback: (value) {
                                                  selectedValue.value = value;
                                                  if (value ==
                                                      "Below ₹2,00,000") {
                                                    brandPrice.value =
                                                        "0 - 2,00,000";
                                                  } else if (value ==
                                                      "₹2,00,000 - ₹5,00,000") {
                                                    brandPrice.value =
                                                        "2,00,000 - 5,00,000";
                                                  } else if (value ==
                                                      "₹5,00,000 - ₹10,00,000") {
                                                    brandPrice.value =
                                                        "5,00,000 - 10,00,000";
                                                  } else {
                                                    brandPrice.value =
                                                        "10,00,000 - 1,00,00,000";
                                                  }
                                                  applyFilters();
                                                },
                                                filledColor:
                                                    AppColors.primaryColor,
                                                hint: AppTexts.filter,
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10),
                                                hintStyle: black14w400()
                                                    .copyWith(
                                                        color: AppColors
                                                            .colorC4C4C4),
                                                border: OutlineInputBorder(
                                                  borderSide: const BorderSide(
                                                      color: Colors.transparent,
                                                      width: 0.5),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.0),
                                                ),
                                              ),
                                            )
                                          : Container(
                                              height: 50,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                    color:
                                                        AppColors.colorC4C4C4,
                                                    width: 1),
                                              ),
                                              child: getDropDownField(
                                                textStyle: black14w400(),
                                                selectionData: kSellController
                                                    .allVehicleBrandNameForFilterList,
                                                callback: (value) {
                                                  for (var element
                                                      in kSellController
                                                          .allVehicleBrandList) {
                                                    if (element.brandName ==
                                                        value) {
                                                      selectedValue.value =
                                                          element.brandName ??
                                                              '';
                                                      brandID.value =
                                                          element.Id ?? '';
                                                    }
                                                  }
                                                  applyFilters();
                                                },
                                                selectedValue:
                                                    selectedValue.value,
                                                filledColor:
                                                    AppColors.primaryColor,
                                                hint: AppTexts.filter,
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10),
                                                hintStyle: black14w400()
                                                    .copyWith(
                                                        color: AppColors
                                                            .colorC4C4C4),
                                                border: OutlineInputBorder(
                                                  borderSide: const BorderSide(
                                                      color: Colors.transparent,
                                                      width: 0.5),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.0),
                                                ),
                                              ),
                                            );
                                    },
                                  ),
                                  heightBox(height: 12),
                                  InkWell(
                                    onTap: applyFilters,
                                    child: gradientRoundedContainer(
                                      title: AppTexts.search,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      rounded: 15,
                                      style: white16w500(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            idFilterApply.value
                                ? kHomeController
                                        .allPriceRangeNewVehicleList.isEmpty
                                    ? SizedBox(
                                        height: Get.height * 0.5,
                                        width: double.infinity,
                                        child: Center(
                                          child: Text(AppTexts.noDataFound),
                                        ),
                                      )
                                    : GridView.builder(
                                        itemCount: kHomeController
                                            .allPriceRangeNewVehicleList.length,
                                        padding: const EdgeInsets.all(12),
                                        shrinkWrap: true,
                                        physics: const BouncingScrollPhysics(),
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          crossAxisSpacing: 12,
                                          mainAxisSpacing: 12,
                                          childAspectRatio: 0.75,
                                        ),
                                        itemBuilder: (context, index) {
                                          RxList<String> images =
                                              <String>[].obs;
                                          final element = kHomeController
                                                  .allPriceRangeNewVehicleList[
                                              index];
                                          final coverImage =
                                              element.modelCoverImage ?? '';

                                          if (coverImage.isNotEmpty &&
                                              coverImage != "N/A" &&
                                              Uri.tryParse(coverImage)
                                                      ?.hasAuthority ==
                                                  true) {
                                            images.add(coverImage);
                                          }
                                          if (element.modelMultiImages
                                                  ?.isNotEmpty ??
                                              false) {
                                            element.modelMultiImages
                                                ?.forEach((e) {
                                              final img = e.img ?? '';
                                              if (img.isNotEmpty &&
                                                  img != "N/A" &&
                                                  Uri.tryParse(img)
                                                          ?.hasAuthority ==
                                                      true) {
                                                images.add(img);
                                              }
                                            });
                                          }

                                          return InkWell(
                                            onTap: () {
                                              Get.to(() => NewUsedVehicleScreen(
                                                    isFromWishlist: false,
                                                    viewAllData: element,
                                                  ));
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.colorF5F5F5,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Column(
                                                children: [
                                                  Expanded(
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          const BorderRadius
                                                              .vertical(
                                                        top:
                                                            Radius.circular(15),
                                                      ),
                                                      child: images.isNotEmpty
                                                          ? AspectRatio(
                                                              aspectRatio:
                                                                  16 / 9,
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                                child:
                                                                    getNetworkImage(
                                                                  url: images
                                                                      .first,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                  showCircularProgressIndicator:
                                                                      true,
                                                                ),
                                                              ),
                                                            )
                                                          : Container(
                                                              color: Colors.grey
                                                                  .shade300,
                                                              child:
                                                                  const Center(
                                                                child: Icon(
                                                                    Icons
                                                                        .image_not_supported,
                                                                    size: 50,
                                                                    color: Colors
                                                                        .grey),
                                                              ),
                                                            ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          element.modelName
                                                                  ?.modelName ??
                                                              '',
                                                          style:
                                                              primary16w600(),
                                                          textAlign:
                                                              TextAlign.center,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        Text(
                                                          element.brandId
                                                                  ?.brandName ??
                                                              'Unknown Brand',
                                                          style: black14w400()
                                                              .copyWith(
                                                                  color: AppColors
                                                                      .colorC4C4C4),
                                                          textAlign:
                                                              TextAlign.center,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        const SizedBox(
                                                            height: 6),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Image.asset(
                                                                    Assets
                                                                        .iconsRupee,
                                                                    scale: 4),
                                                                Text(
                                                                  " ${element.sellingPrice?.toString() ?? 'N/A'}",
                                                                  style: black14w500()
                                                                      .copyWith(
                                                                          color:
                                                                              AppColors.colorEC6F25),
                                                                ),
                                                              ],
                                                            ),
                                                            Text(
                                                              element.fuelType ??
                                                                  'N/A',
                                                              style: black14w500()
                                                                  .copyWith(
                                                                      color: AppColors
                                                                          .colorEC6F25),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      )
                                : kHomeController.allNewVehicleList.isEmpty
                                    ? SizedBox(
                                        height: Get.height * 0.5,
                                        width: double.infinity,
                                        child: Center(
                                          child: Text(AppTexts.noDataFound),
                                        ),
                                      )
                                    : GridView.builder(
                                        itemCount: kHomeController
                                            .allNewVehicleList.length,
                                        padding: const EdgeInsets.all(12),
                                        shrinkWrap: true,
                                        physics: const BouncingScrollPhysics(),
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          crossAxisSpacing: 12,
                                          mainAxisSpacing: 12,
                                          childAspectRatio: 0.75,
                                        ),
                                        itemBuilder: (context, index) {
                                          RxList<String> images =
                                              <String>[].obs;
                                          final element = kHomeController
                                              .allNewVehicleList[index];
                                          final coverImage =
                                              element.modelCoverImage ?? '';

                                          if (coverImage.isNotEmpty &&
                                              coverImage != "N/A" &&
                                              Uri.tryParse(coverImage)
                                                      ?.hasAuthority ==
                                                  true) {
                                            images.add(coverImage);
                                          }
                                          if (element.modelMultiImages
                                                  ?.isNotEmpty ??
                                              false) {
                                            element.modelMultiImages
                                                ?.forEach((e) {
                                              final img = e.img ?? '';
                                              if (img.isNotEmpty &&
                                                  img != "N/A" &&
                                                  Uri.tryParse(img)
                                                          ?.hasAuthority ==
                                                      true) {
                                                images.add(img);
                                              }
                                            });
                                          }

                                          return InkWell(
                                            onTap: () {
                                              Get.to(() => NewUsedVehicleScreen(
                                                    isFromWishlist: false,
                                                    viewAllData: element,
                                                  ));
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.colorF5F5F5,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Column(
                                                children: [
                                                  Expanded(
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          const BorderRadius
                                                              .vertical(
                                                        top:
                                                            Radius.circular(15),
                                                      ),
                                                      child: images.isNotEmpty
                                                          ? AspectRatio(
                                                              aspectRatio:
                                                                  16 / 9,
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                                child:
                                                                    getNetworkImage(
                                                                  url: images
                                                                      .first,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                  showCircularProgressIndicator:
                                                                      true,
                                                                ),
                                                              ),
                                                            )
                                                          : Container(
                                                              color: Colors.grey
                                                                  .shade300,
                                                              child:
                                                                  const Center(
                                                                child: Icon(
                                                                    Icons
                                                                        .image_not_supported,
                                                                    size: 50,
                                                                    color: Colors
                                                                        .grey),
                                                              ),
                                                            ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          element.modelName
                                                                  ?.modelName ??
                                                              '',
                                                          style:
                                                              primary16w600(),
                                                          textAlign:
                                                              TextAlign.center,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        Text(
                                                          element.brandId
                                                                  ?.brandName ??
                                                              'Unknown Brand',
                                                          style: black14w400()
                                                              .copyWith(
                                                                  color: AppColors
                                                                      .colorC4C4C4),
                                                          textAlign:
                                                              TextAlign.center,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        const SizedBox(
                                                            height: 6),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Image.asset(
                                                                    Assets
                                                                        .iconsRupee,
                                                                    scale: 4),
                                                                Text(
                                                                  " ${element.sellingPrice?.toString() ?? 'N/A'}",
                                                                  style: black14w500()
                                                                      .copyWith(
                                                                          color:
                                                                              AppColors.colorEC6F25),
                                                                ),
                                                              ],
                                                            ),
                                                            Text(
                                                              element.fuelType ??
                                                                  'N/A',
                                                              style: black14w500()
                                                                  .copyWith(
                                                                      color: AppColors
                                                                          .colorEC6F25),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  void openBottomSheet1() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparentColor,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, sets) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            ),
            height: MediaQuery.of(context).size.height * 0.5,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                heightBox(),
                Container(
                  height: 4,
                  width: 100,
                  decoration: BoxDecoration(
                    color: AppColors.colorC4C4C4,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                heightBox(height: 15),
                SizedBox(
                  height: 35,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: filterList.length,
                    padding: const EdgeInsets.only(left: 10),
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: () {
                          sets(() {
                            selectedIndex3 = index;
                          });
                        },
                        child: gradientContainer(
                          condition: selectedIndex3 == index,
                          child: Center(
                            child: Text(
                              filterList[index],
                              style: black12w500().copyWith(
                                color: selectedIndex3 == index
                                    ? Colors.white
                                    : AppColors.black,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                heightBox(),
                selectedIndex3 == 0
                    ? SizedBox(
                        height: Get.height * 0.2,
                        child: ListView.builder(
                          itemCount: filterOne.length,
                          primary: false,
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          itemBuilder: (context, index) {
                            final element = filterOne[index];
                            return Padding(
                              padding:
                                  EdgeInsets.only(top: index == 0 ? 8.0 : 0),
                              child: InkWell(
                                onTap: () {
                                  kHomeController.getPriceRangeVehicalApiCall(
                                    category: "new",
                                    sort: index == 0 ? "high" : "low",
                                    callBack: () {
                                      Get.back();
                                      idFilterApply.value = true;
                                    },
                                  );
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4.0),
                                  child: ListTile(
                                    title: Text(
                                      element,
                                      style: black16w400(),
                                    ),
                                    trailing: Icon(index == 1
                                        ? CupertinoIcons.sort_up
                                        : CupertinoIcons.sort_down),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    : selectedIndex3 == 1
                        ? Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  sets(() {
                                    fuelType.value = "petrol";
                                  });
                                },
                                child: commonRow(
                                  condition: fuelType.value == "petrol",
                                  title: "Petrol",
                                ),
                              ),
                              heightBox(),
                              InkWell(
                                onTap: () {
                                  sets(() {
                                    fuelType.value = "diesel";
                                  });
                                },
                                child: commonRow(
                                  condition: fuelType.value == "diesel",
                                  title: "Diesel",
                                ),
                              ),
                            ],
                          )
                        : selectedIndex3 == 2
                            ? Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "1000";
                                        loadingCapacityTitle.value =
                                            "Below 1000";
                                      });
                                    },
                                    child: commonRow(
                                      condition:
                                          loadingCapacity.value == "1000",
                                      title: "Below 1000",
                                    ),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "2000";
                                        loadingCapacityTitle.value =
                                            "Below 2000";
                                      });
                                    },
                                    child: commonRow(
                                      condition:
                                          loadingCapacity.value == "2000",
                                      title: "Below 2000",
                                    ),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "5000";
                                        loadingCapacityTitle.value =
                                            "Below 5000";
                                      });
                                    },
                                    child: commonRow(
                                      condition:
                                          loadingCapacity.value == "5000",
                                      title: "Below 5000",
                                    ),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        loadingCapacity.value = "7000";
                                        loadingCapacityTitle.value =
                                            "Below 7000";
                                      });
                                    },
                                    child: commonRow(
                                      condition:
                                          loadingCapacity.value == "7000",
                                      title: "Below 7000",
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "2";
                                      });
                                    },
                                    child: commonRow(
                                      condition: seatingCapacity.value == "2",
                                      title: "2",
                                    ),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "4";
                                      });
                                    },
                                    child: commonRow(
                                      condition: seatingCapacity.value == "4",
                                      title: "4",
                                    ),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "5";
                                      });
                                    },
                                    child: commonRow(
                                      condition: seatingCapacity.value == "5",
                                      title: "5",
                                    ),
                                  ),
                                  heightBox(),
                                  InkWell(
                                    onTap: () {
                                      sets(() {
                                        seatingCapacity.value = "7";
                                      });
                                    },
                                    child: commonRow(
                                      condition: seatingCapacity.value == "7",
                                      title: "7",
                                    ),
                                  ),
                                  heightBox(),
                                ],
                              ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    applyFilters();
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: gradientRoundedContainer(
                      title: AppTexts.apply,
                      width: double.infinity,
                      style: white16w500(),
                      rounded: 15,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    idFilterApply.value = false;
                    selectedValue.value = "Below ₹2,00,000";
                    brandPrice.value = "0 - 2,00,000";
                    brandID.value = "";
                    fuelType.value = "";
                    loadingCapacity.value = "1000";
                    seatingCapacity.value = "2";
                    kHomeController.allPriceRangeNewVehicleList.clear();
                    kHomeController.getScrappingCall();
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: gradientRoundedContainer(
                      title: AppTexts.clear,
                      width: double.infinity,
                      style: white16w500(),
                      rounded: 15,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  Widget commonRow({required bool condition, required String title}) {
    return Row(
      children: [
        Icon(
          condition ? Icons.check_box : Icons.check_box_outline_blank,
          color: condition ? const Color(0xffEC6F25) : AppColors.black,
        ),
        Text(
          "  $title",
          style: black16w400(),
        ),
      ],
    );
  }
}

class CheckBoxListTileModel {
  String? title;
  bool isCheck;

  CheckBoxListTileModel({required this.title, required this.isCheck});
}
