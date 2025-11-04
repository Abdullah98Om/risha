import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/app_image_url.dart';
import 'package:risha/core/utility/app_string.dart';
import 'package:risha/core/utility/media_query.dart';
import 'package:risha/core/utility/storage/storage_key.dart';

import '../../../core/di/dependancy_injection.dart';
import '../../../core/utility/storage/storage_services.dart';
import '../../../model/local/on_boarding_model.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/routers/routers_name.dart';
import 'widgets/dots.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  late PageController controller;
  int currentPage = 0;

  @override
  void initState() {
    controller = PageController();
    super.initState();
  }

  List<OnBoardingModel> contents = [
    OnBoardingModel(
      title: "خلّيك المبدع!",
      image: AppImageUrl.boarding1,
      description:
          "صمّم تيشيرتك، كفر جوالك، أو أي منتج بأسلوبك الخاص، وخلّي لمستك تظهر بكل قطعة.",
    ),
    OnBoardingModel(
      title: "اختر، عدّل، واطبع",
      image: AppImageUrl.boarding2,
      description:
          "اختر التصميم اللي يعجبك، أضف لمستك، وخلي الطباعة تبدأ! سهلناها عليك بخطوات بسيطة وسريعة.",
    ),
    OnBoardingModel(
      title: "مو بس تيشيرتات!",
      image: AppImageUrl.boarding3,
      description:
          "كفرات موبايل، أكواب، هدايا والمزيد... كل اللي تحتاجه نطبعه لك.",
    ),
    OnBoardingModel(
      title: "جاهز تبدأ؟",
      image: AppImageUrl.boarding4,
      description:
          "ابدأ رحلتك في التصميم والطباعة الآن. تطبيقنا بيدك، وإبداعك جاهز يطلع للنور!",
    ),
  ];

  skipping() {
    getIt<StorageServices>().setValue(AppStorageKey.isSkippedOnBoarding, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: PageView.builder(
                physics: const BouncingScrollPhysics(),
                controller: controller,
                onPageChanged: (value) => setState(() => currentPage = value),
                itemCount: contents.length,
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      children: [
                        const Spacer(),
                        Image.asset(
                          contents[i].image,
                          height: appHeight(context) / 3,
                        ),
                        const SizedBox(
                          height: 60,
                        ),
                        Text(
                          contents[i].title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColor.secondryColor,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          contents[i].description,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
            Expanded(
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      contents.length,
                      (int index) => BulidDots(
                        index: index,
                        currentPage: currentPage,
                      ),
                    ),
                  ),
                  currentPage + 1 == contents.length
                      ? Padding(
                          padding: const EdgeInsets.all(30),
                          child: ElevatedButton(
                            onPressed: () {
                              skipping();
                              Navigator.pushReplacementNamed(
                                  context, RoutesName.splash);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                              padding: (appWidth(context) <= 550)
                                  ? const EdgeInsets.symmetric(
                                      horizontal: 100, vertical: 20)
                                  : EdgeInsets.symmetric(
                                      horizontal: appWidth(context) * 0.2,
                                      vertical: 25),
                              textStyle: Theme.of(context).textTheme.bodyLarge,
                            ),
                            child: Text(
                              "ابدأ الآن",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp),
                            ),
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(30),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  skipping();
                                  Navigator.pushReplacementNamed(
                                      context, RoutesName.splash);
                                },
                                style: TextButton.styleFrom(
                                  elevation: 0,
                                  textStyle: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize:
                                        (appWidth(context) <= 550) ? 13 : 17,
                                  ),
                                ),
                                child: Text(
                                  AppString.skip,
                                  style: TextStyle(
                                      color: AppColor.primaryColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16.sp),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  controller.nextPage(
                                    duration: const Duration(milliseconds: 200),
                                    curve: Curves.easeIn,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  elevation: 0,
                                  padding: (appWidth(context) <= 550)
                                      ? const EdgeInsets.symmetric(
                                          horizontal: 30, vertical: 20)
                                      : const EdgeInsets.symmetric(
                                          horizontal: 30, vertical: 25),
                                  textStyle: TextStyle(
                                      fontSize:
                                          (appWidth(context) <= 550) ? 13 : 17),
                                ),
                                child: Text(
                                  AppString.next,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
