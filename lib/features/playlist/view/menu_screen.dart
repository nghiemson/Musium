import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class MenuScreen extends GetView<PlaylistController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: MusiumColor.background1,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.favorite_border,
                    color: MusiumColor.primary1,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: controller.goToAddToPlayList,
                  icon: const Icon(
                    Icons.add,
                    color: MusiumColor.white,
                    size: 30,
                  ),
                )
              ]),
              Image.asset(
                Assets.imagesLauncherIcon.path,
                width: Get.width / 2,
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                'grainy days',
                style: MusiumStyle.titleBold.white,
              ),
              Text(
                'mooody.',
                style: MusiumStyle.bodyBold.textPrimary,
              ),
              const SizedBox(height: 24),
              buildMenuItem(iconName: Assets.iconsPlaylist.path, onTap: controller.goToAddToPlayList),
              buildMenuItem(
                  iconName: Assets.iconsQueue.path, label: 'Add to queue', onTap: controller.goToQueue),
              buildMenuItem(
                  icon: Icons.remove_circle_outline,
                  label: 'Remove from playlist'),
              buildMenuItem(
                  iconName: Assets.iconsArtist.path, label: 'View Artist'),
              buildMenuItem(
                  iconName: Assets.iconsAlbum.path, label: 'View Album'),
              buildMenuItem(
                  icon: Icons.file_download_outlined, label: 'Download'),
              buildMenuItem(
                  iconName: Assets.iconsSleep.path, label: 'Sleep timer', onTap: controller.goToSleepTimer),
            ],
          ),
        ),
      ),
    ));
  }

  CustomGestureDetector buildMenuItem({
    String? iconName,
    IconData? icon,
    String? label,
    Callback? onTap,
  }) {
    return CustomGestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            if (iconName != null)
              SvgPicture.asset(iconName)
            else
              Icon(icon, color: Colors.white),
            const SizedBox(width: 10),
            Text(
              label ?? 'Add to playlist',
              style: MusiumStyle.bodyBold.white,
            )
          ],
        ),
      ),
    );
  }
}
