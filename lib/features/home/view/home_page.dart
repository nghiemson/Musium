import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/features/home/controller/home_controller.dart';
import 'package:musium/features/home/view/widget/custom_btm_nav_bar.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MusiumColor.background1,
        body: Obx(
          () => IndexedStack(
            index: controller.currentPrimaryIndex,
            children: controller.page,
          ),
        ),
        bottomNavigationBar: Obx(() => NavigationBarTheme(data: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
                (Set<WidgetState> states) => states.contains(WidgetState.selected)
                ? MusiumStyle.xSmallSemiBold.primary3
                : MusiumStyle.xSmallSemiBold.white,
          ),
        ),
        child: CustomBtmNavBar(currentIndex: controller.currentPrimaryIndex, onTap: controller.onPageChanged))),
      ),
    );
  }
}
