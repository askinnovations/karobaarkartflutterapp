import 'package:get/get.dart';
import 'package:karobarkart/generated/assets.dart';
import 'package:karobarkart/screens/auth_module/view/login.dart';
import '../../../utils/utils.dart';

class WalkThoughScreen extends StatefulWidget {
  const WalkThoughScreen({super.key});

  @override
  State<WalkThoughScreen> createState() => _WalkThoughScreenState();
}

class _WalkThoughScreenState extends State<WalkThoughScreen> {
  RxList<IntroModel> contentList = <IntroModel>[
    IntroModel(
      image: Assets.newimagesLogo,
      title: 'Buy Used Commercial Vehicles with Ease',
      desc:
          "Explore verified listings from trusted sellers across the country. Filter by type, budget, or location—right at your fingertips.",
    ),
    IntroModel(
      image: Assets.sec,
      title: "Sell Instantly, Reach Buyers Fast",
      desc:
          " List your commercial vehicle, get instant visibility, and connect with serious buyers quickly.",
    ),
    IntroModel(
      image: Assets.sec3,
      title: "Smart Bidding for the Best Deals",
      desc:
          "A bidding interface showing live bid amounts rising for a vehicle, with users placing bids from different locations.",
    ),
  ].obs;

  final controller = PageController(
    initialPage: 0,
  );
  RxInt pageIndex = 0.obs;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder<Object>(
            stream: contentList.stream,
            builder: (context, snapshot) {
              return StreamBuilder<Object>(
                  stream: pageIndex.stream,
                  builder: (context, snapshot) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: Get.height * 0.75,
                          child: PageView(
                            controller: controller,
                            onPageChanged: (index) {
                              pageIndex.value = index;
                            },
                            children: contentList
                                .map(
                                  (element) => introductionScreen(
                                    context,
                                    element.image,
                                    element.title,
                                    element.desc,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        SizedBox(
                          height: 12,
                          child: ListView.builder(
                            itemCount: 3,
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return Container(
                                height: 12,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                width: 12,
                                decoration: BoxDecoration(
                                  color: index == pageIndex.value
                                      ? AppColors.primaryColor
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                      color: index == pageIndex.value
                                          ? Colors.transparent
                                          : AppColors.primaryColor,
                                      width: 1),
                                  // borderRadius: BorderRadius.circular(100),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 35, right: 35, bottom: 60),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                pageIndex.value == 2
                                    ? const SizedBox()
                                    : InkWell(
                                        onTap: () {
                                          Get.offAll(() => const LoginScreen());
                                          setIsIntro(isIntro: true);
                                          setIsLanguage(isEnglish: true);
                                          showLog(
                                              "getIsIntro() ====> ${getIsIntro()}");
                                        },
                                        child: Text(
                                          AppTexts.skip,
                                          style: primary16w500(),
                                        ),
                                      ),
                                InkWell(
                                  onTap: () {
                                    controller.nextPage(
                                        duration:
                                            const Duration(milliseconds: 400),
                                        curve: Curves.linear);
                                    if (pageIndex.value == 2) {
                                      Get.offAll(() => const LoginScreen());
                                    }
                                    if (pageIndex.value == 2) {
                                      setIsIntro(isIntro: true);
                                    }
                                    if (pageIndex.value == 2) {
                                      setIsLanguage(isEnglish: true);
                                    }
                                    showLog(
                                        "getIsIntro() ====> ${getIsIntro()}");
                                  },
                                  child: Container(
                                    width: 90,
                                    height: 50,
                                    decoration: ShapeDecoration(
                                      gradient: const LinearGradient(
                                        begin: Alignment(-1.00, 0.08),
                                        end: Alignment(1, -0.08),
                                        colors: [
                                          Color(0xFFFFC09B),
                                          Color(0xFFEC6F25)
                                        ],
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(99),
                                      ),
                                    ),
                                    child: Align(
                                        alignment: Alignment.center,
                                        child: Text(
                                          "Next",
                                          style: white16w700(),
                                        )),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  });
            }),
      ),
    );
  }
}

Widget introductionScreen(
  BuildContext context,
  String circleImage,
  String title,
  String descriptionFirstLine,
) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset(
        circleImage,
        height: 250,
        width: double.infinity,
      ),
      heightBox(height: Get.height * 0.05),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: RichText(
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          // textDirection: TextDirection.rtl,
          softWrap: true,
          text: TextSpan(
            text: title,
            style: black20w600(),
          ),
          textScaler: const TextScaler.linear(1),
        ),
      ),
      heightBox(height: 20),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: RichText(
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          // textDirection: TextDirection.rtl,
          softWrap: true,
          text: TextSpan(
            text: descriptionFirstLine,
            style: black16w400().copyWith(fontWeight: FontWeight.w400),
          ),
          textScaler: const TextScaler.linear(1),
        ),
      ),
    ],
  );
}

class IntroModel {
  String image;
  String title;
  String desc;

  IntroModel({
    required this.image,
    required this.title,
    required this.desc,
  });
}
