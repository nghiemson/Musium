import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/onboarding/controller/onboarding_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              Image.asset(
                Assets.imagesOnboardingBackground.path,
                fit: BoxFit.fill,
              ),
              Image.asset(
                Assets.imagesOnboardingBackground.path,
                fit: BoxFit.fill,
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              width: Get.width,
              height: Get.height / 2.3,
              decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(54),
                    topRight: Radius.circular(54),
                  )),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                        text:
                            'From the',
                        style: MusiumStyle.h2.white,
                        children: [
                          TextSpan(
                            text: ' latest',
                            style: MusiumStyle.h2.primary3,
                          ),
                          TextSpan(
                            text: ' to the',
                            style: MusiumStyle.h2.white,
                          ),
                          TextSpan(
                            text: ' greatest',
                            style: MusiumStyle.h2.primary3,
                          ),
                          TextSpan(
                            text: ' hits, play your favorite tracks on',
                            style: MusiumStyle.h2.white,
                          ),
                          TextSpan(
                            text: ' musium',
                            style: MusiumStyle.h2.primary3,
                          ),
                          TextSpan(
                            text: ' now!',
                            style: MusiumStyle.h2.white,
                          ),
                        ]),
                    textAlign: TextAlign.center,
                  ),
                  SmoothPageIndicator(
                    controller: controller.pageController,
                    count: 2,
                    effect: const ExpandingDotsEffect(
                      expansionFactor: 1.1,
                      dotWidth: 52,
                      dotHeight: 10,
                      dotColor: MusiumColor.primary3,
                      activeDotColor: Colors.white,
                      spacing: 0,
                    ),
                  ),
                  PrimaryButton(
                    label: 'Get Started',
                    onPressed:() => Get.offNamed<dynamic>(AppRoutes.login_sns_screen),
                    bgColor: MusiumColor.primary3,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
