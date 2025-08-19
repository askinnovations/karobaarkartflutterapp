import 'package:get/get.dart';
import '../../../utils/utils.dart';
import '../../main_screen/views/main_screen.dart';

class ChangeLanguageScreen extends StatefulWidget {
  const ChangeLanguageScreen({super.key});

  @override
  State<ChangeLanguageScreen> createState() => _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState extends State<ChangeLanguageScreen> {
  RxInt selectedOption = 1.obs;

  @override
  void initState() {
    selectedOption.value = kHomeController.isEnglish.value == true ? 1 : 2;
    super.initState();
  }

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
                  AppTexts.selectLanguage,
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
              body: StreamBuilder(
                  stream: selectedOption.stream,
                  builder: (context, snapshot) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: ListTile(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              title: Text(
                                AppTexts.english,
                                style: black16w600(),
                              ),
                              tileColor: AppColors.colorF5F5F5,
                              contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                              trailing: Radio<int>(
                                value: 1,
                                groupValue: selectedOption.value,
                                onChanged: (value) {
                                  selectedOption.value = value ?? 0;
                                  kHomeController.isEnglish.value = true;
                                  setIsLanguage(isEnglish: true);

                                  showLog("kHomeController.isEnglish ===> ${kHomeController.isEnglish.value}");
                                },
                                activeColor: AppColors.colorEC6F25,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: ListTile(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              title: Text(
                                AppTexts.hindi,
                                style: black16w600(),
                              ),
                              tileColor: AppColors.colorF5F5F5,
                              contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                              trailing: Radio<int>(
                                value: 2,
                                activeColor: AppColors.colorEC6F25,
                                groupValue: selectedOption.value,
                                onChanged: (value) {
                                  selectedOption.value = value ?? 0;
                                  kHomeController.isEnglish.value = false;
                                  setIsLanguage(isEnglish: false);
                                  showLog("kHomeController.isEnglish ===> ${kHomeController.isEnglish.value}");
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
            ),
          );
        });
  }
}
