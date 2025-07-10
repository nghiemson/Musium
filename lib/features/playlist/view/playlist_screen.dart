import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class PlaylistScreen extends GetView<PlaylistController> {
  const PlaylistScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      bgColor: MusiumColor.background1,
      appBarTitle: 'FROM "PLAYLIST"',
      action: CustomGestureDetector(
          onTap: () {},
          child: const Icon(
            Icons.more_vert,
            color: Colors.white,
            size: 30,
          )),
      body: Column(
        children: [
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: Get.width / 5, vertical: 16),
            child: Image.asset(
              Assets.imagesLauncherIcon.path,
            ),
          ),
          Text(
            'Lofi Loft',
            style: MusiumStyle.headerBold.white,
          ),
          Text(
            'soft, chill, dreamy, lo-fi beats',
            style: MusiumStyle.smallBold.white,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              itemBuilder: (_, __) {
                return MusiumItem(
                  title: 'grainy days',
                  subtitle: 'moody',
                  onTap: controller.goToSong,
                  hasMenu: true,
                  height: 52,
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemCount: 6,
              shrinkWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
