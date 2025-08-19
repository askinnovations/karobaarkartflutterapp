import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:karobarkart/screens/sell_module/views/review_screen.dart';
import '../../../utils/utils.dart';

class PickVehicleImageScreen extends StatefulWidget {
  const PickVehicleImageScreen({super.key});

  @override
  State<PickVehicleImageScreen> createState() => _PickVehicleImageScreenState();
}

class _PickVehicleImageScreenState extends State<PickVehicleImageScreen> {
  RxBool isFromGallery = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(
          AppTexts.addVehicleImages,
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
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamBuilder(
                stream: isFromGallery.stream,
                builder: (context, snapshot) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            pickImages(ImageSource.gallery);
                            isFromGallery.value = true;
                          },
                          child: Container(
                            padding: const EdgeInsets.only(top: 19, bottom: 19, left: 23, right: 13),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: isFromGallery.value == true ? AppColors.colorEC6F25.withOpacity(0.3) : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.colorEC6F25,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppTexts.addPhotos,
                                  style: black14w400(),
                                ),
                                Icon(
                                  Icons.add,
                                  color: isFromGallery.value == true ? AppColors.colorEC6F25 : AppColors.black,
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        InkWell(
                          onTap: () {
                            pickImages(ImageSource.camera);
                            isFromGallery.value = false;
                          },
                          child: Container(
                            padding: const EdgeInsets.only(top: 19, bottom: 19, left: 23, right: 13),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: isFromGallery.value == false ? AppColors.colorEC6F25.withOpacity(0.3) : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.colorEC6F25,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppTexts.takePhoto,
                                  style: black14w400(),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Icon(
                                  Icons.add,
                                  color: isFromGallery.value == false ? AppColors.colorEC6F25 : AppColors.black,
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
            heightBox(height: 20),
            StreamBuilder(
                stream: kHomeController.imageList.stream,
                builder: (context, snapshot) {
                  return coverPhoto();
                }),
            heightBox(height: 16),
            StreamBuilder(
                stream: kHomeController.imageList.stream,
                builder: (context, snapshot) {
                  return gridView();
                }),
          ],
        ),
      ),
      bottomNavigationBar: nextButton(
        // onTap: () {
        //   Get.to(() => const ReviewScreen());
        // },
        onTap: () async {
          RxList dummyList = [].obs;
          List<dio.MultipartFile> data = [];
          dummyList = kHomeController.imageList;
          //dummyList.removeAt(0);
          if (dummyList.isNotEmpty) {
            dummyList.forEach((element) async {
              data.add(await dio.MultipartFile.fromFile(element.path, filename: 'vehical cover image ${element.path}'));
            });
          }
          print(data.length);
          var formData = dio.FormData.fromMap(dummyList.isEmpty
              ? {
                  'modelCoverImage': [await dio.MultipartFile.fromFile(kHomeController.imageList[0].path, filename: 'vehical cover image ${kHomeController.imageList[0].path}')],
                  'modelName': kSellController.modelName.value,
                  'brandId': kSellController.selectedBrandId.value,
                  'modelYear': kSellController.manufacturingYear.value,
                  'seatingCapacity': int.parse(kSellController.seatingCapacity.text ?? '0'),
                  'fuelType': kSellController.fuelType.value,
                  'loadingCapacity': kSellController.loadingCapacity.text,
                  'insurance': kSellController.insurance.value,
                  'kmsDriven': kSellController.kmsDriven.text,
                  'category': 'used',
                  'bodyType': kSellController.bodyType.value,
                  'fitness': kSellController.fitness.value,
                  'tyreCondition': kSellController.tyreHealth.value,
                  'description': (kSellController.description.text.isEmpty) ? "No Description" : kSellController.mileage.text,
                  'mileage': kSellController.mileage.text,
                  'contact number': kAuthController.userData.value.phoneNumber ?? '',
                  "modelLocation": kSellController.vehicalLocation.text,
                }
              : {
                  'modelCoverImage': [await dio.MultipartFile.fromFile(kHomeController.imageList[0].path, filename: 'vehical cover image ${kHomeController.imageList[0].path}')],
                  "modelMultiImages": data,
                  'modelName': kSellController.modelName.value,
                  'brandId': kSellController.selectedBrandId.value,
                  'modelYear': kSellController.manufacturingYear.value,
                  'seatingCapacity': int.parse(kSellController.seatingCapacity.text ?? '0'),
                  'fuelType': kSellController.fuelType.value,
                  'loadingCapacity': kSellController.loadingCapacity.text,
                  'insurance': kSellController.insurance.value,
                  'kmsDriven': kSellController.kmsDriven.text,
                  'category': 'used',
                  'bodyType': kSellController.bodyType.value,
                  'fitness': kSellController.fitness.value,
                  'tyreCondition': kSellController.tyreHealth.value,
                  'description': (kSellController.description.text.isEmpty) ? "No Description" : kSellController.mileage.text,
                  'mileage': kSellController.mileage.text,
                  'contact number': kAuthController.userData.value.phoneNumber ?? '',
                  "modelLocation": kSellController.vehicalLocation.text,
                });
          showLog("prams ====> ${formData.fields}");
          kSellController.addAndSellVehicleApiCall(formData, callBack: () {
            Get.to(() => const ReviewScreen());
          });
        },
        bottomMargin: 15,
        title: AppTexts.next,
      ),
    );
  }

  Future<void> pickImages(ImageSource imageSource) async {
    if (imageSource == ImageSource.camera) {
      var file = await ImagePicker().pickImage(source: imageSource);
      if (file != null) {
        kHomeController.imageList.add(file);
      }
    } else {
      var fileList = await ImagePicker().pickMultiImage();
      if (fileList.isNotEmpty) {
        for (var element in fileList) {
          kHomeController.imageList.add(element);
        }
      }
    }
    setState(() {});
  }

  void swapItem(int index) {
    kHomeController.imageList.swap(0, index);
    kHomeController.imageList.refresh();
  }

  void swapImageUrl(int index) {
    kHomeController.listOfImages.swap(0, index);
    kHomeController.listOfImages.refresh();
  }

  Widget gridView() {
    return StreamBuilder(
        stream: kHomeController.imageList.stream,
        builder: (context, snapshot) {
          return kHomeController.imageList.length > 1
              ? GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.0,
                    childAspectRatio: 1 / 0.8,
                    crossAxisSpacing: 16.0,
                  ),
                  padding: const EdgeInsets.only(bottom: 10),
                  shrinkWrap: true,
                  primary: false,
                  itemCount: /*imageList.length == 1 ? imageList.length :*/ kHomeController.imageList.length - 1,
                  itemBuilder: (context, index) {
                    XFile images = /*imageList.length == 1 ? imageList[index] :*/ kHomeController.imageList[index + 1];

                    return InkWell(
                      onTap: () {
                        swapItem(index + 1);
                      },
                      child: Container(
                        height: double.infinity,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              height: double.infinity,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.aapBlueColor,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              // child:
                              // getNetworkImage(url: images, height: 198, width: double.infinity, fit: BoxFit.cover,borderRadius: 10),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.file(
                                  File(images.path),
                                  height: 198,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10, right: 10),
                                child: Text(
                                  "Set As Cover",
                                  style: black12w400(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.0,
                    childAspectRatio: 1 / 0.8,
                    crossAxisSpacing: 16.0,
                  ),
                  padding: const EdgeInsets.only(bottom: 10),
                  shrinkWrap: true,
                  primary: false,
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return DottedBorder(
                      borderType: BorderType.RRect,
                      radius: const Radius.circular(8),
                      color: const Color(0xff999898),
                      child: Container(
                        height: double.infinity,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    );
                  },
                );
        });
  }

  Widget coverPhoto() {
    if (kHomeController.imageList.isNotEmpty) {
      return Container(
        height: 198,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.primaryBlue,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            if (kHomeController.imageList.isEmpty)
              const Text('No image selected.')
            else
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(
                  File(kHomeController.imageList[0].path),
                  height: 198,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

            // getNetworkImage(url: image, height: 198, width: double.infinity, fit: BoxFit.cover,borderRadius: 10),
            Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 11.0, right: 11),
                  child: Text(
                    'COVER PHOTO',
                    style: black12w400(),
                  ),
                )),
          ],
        ),
      );
    } else {
      return DottedBorder(
        borderType: BorderType.RRect,
        radius: const Radius.circular(8),
        color: const Color(0xff999898),
        child: Container(
          height: 198,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 11.0, right: 11),
                child: Text(
                  'COVER PHOTO',
                  style: black12w400(),
                ),
              )),
        ),
      );
    }
  }
}

extension Swappable on List {
  void swap(int a, int b) {
    var tmp = this[a];
    this[a] = this[b];
    this[b] = tmp;
  }
}
