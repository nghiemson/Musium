import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:musium/features/home/controller/home_controller.dart';
import 'package:musium/features/home/view/widget/basic_info_widget.dart';
import 'package:musium/features/home/view/widget/continue_listening_item.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: controller.scrollController,
      children: [
        Container(
          padding: const EdgeInsets.only(left: 24),
          height: kToolbarHeight * 2,
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                Color(0xFF102B2D),
                MusiumColor.background1,
              ])),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() => BasicInfoWidget(name: controller.userName.value)),
              Row(
                children: [
                  GestureDetector(
                    onTap: controller.goToStatsScreen,
                    child: SvgPicture.asset(Assets.iconsStats.path),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {},
                    child: Badge(
                      backgroundColor: MusiumColor.primary3,
                      alignment: Alignment.topLeft,
                      child: SvgPicture.asset(Assets.iconsBell.path),
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: controller.goToSettingsScreen,
                    child: SvgPicture.asset(Assets.iconsSettings.path),
                  ),
                  const SizedBox(width: 24)
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Continue Listening', style: MusiumStyle.bodyBold.white),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 8,
                shrinkWrap: true,
                padding: const EdgeInsets.only(top: 16),
                childAspectRatio: 3.3,
                children: [
                  ContinueListeningItem(title: 'Coffee & Jazz'),
                  ContinueListeningItem(title: 'Released'.toUpperCase()),
                  ContinueListeningItem(title: 'Anything goes'),
                  ContinueListeningItem(title: 'Anime OSTs'),
                  ContinueListeningItem(title: 'Harry\'s House'),
                  ContinueListeningItem(title: 'Lo-Fi Beats'),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Your Top Mixes', style: MusiumStyle.bodyBold.white),
              const SizedBox(height: 16),
              SizedBox(
                height: 150,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Image.asset(
                    Assets.imagesLauncherIcon.path,
                  ),
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemCount: 4,
                ),
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Based on your recent listening', style: MusiumStyle.bodyBold.white),
              const SizedBox(height: 16),
              SizedBox(
                height: 180,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.asset(
                      Assets.imagesLauncherIcon.path,
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemCount: 4,
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
