import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class SongScreen extends GetView<PlaylistController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MusiumColor.background1,
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PLAYING FROM PLAYLIST:',
                      style:
                          MusiumStyle.xSmallRegular.white.copyWith(fontSize: 9),
                    ),
                    Row(
                      children: [
                        Text(
                          'Lofi Loft',
                          style: MusiumStyle.xSmallBold.primary1,
                        ),
                        const SizedBox(width: 4),
                        Transform.rotate(
                            angle: math.pi / 2,
                            child: const Icon(
                              Icons.play_arrow_outlined,
                              color: Colors.white,
                              size: 16,
                            ))
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                CustomGestureDetector(
                    onTap: controller.goToMenu,
                    child: const Icon(
                      Icons.more_vert,
                      color: Colors.white,
                      size: 30,
                    ))
              ]),
              const SizedBox(height: 20),
              Center(
                child: Image.asset(
                  Assets.imagesLauncherIcon.path,
                  width: Get.width / 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'grainy days',
                style: MusiumStyle.titleBold.white,
              ),
              Row(
                children: [
                  Text(
                    'moody.',
                    style: MusiumStyle.bodyBold.textPrimary,
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.share_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.favorite_border,
                    color: MusiumColor.primary1,
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SliderTheme(
                data: SliderThemeData(
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 5),
                    overlayShape: SliderComponentShape.noOverlay),
                child: Slider(
                  value: 1,
                  onChanged: (double value) {},
                  activeColor: MusiumColor.primary1,
                  inactiveColor: MusiumColor.textPrimary,
                ),
              ),
              Row(
                children: [
                  Text(
                    '0:00',
                    style: MusiumStyle.xSmallBold.textPrimary,
                  ),
                  const Spacer(),
                  Text(
                    '3:00',
                    style: MusiumStyle.xSmallBold.textPrimary,
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomGestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.repeat,
                        color: Colors.white,
                      )),
                  CustomGestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.shuffle,
                        color: Colors.white,
                      )),
                  CustomGestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.skip_previous,
                        color: Colors.white,
                        size: 30,
                      )),
                  Container(
                      decoration: const BoxDecoration(
                        color: MusiumColor.primary3,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: CustomGestureDetector(
                            onTap: () {},
                            child: const Icon(
                              Icons.play_arrow_outlined,
                              color: Colors.white,
                              size: 30,
                            )),
                      )),
                  CustomGestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.skip_next,
                        color: Colors.white,
                        size: 30,
                      )),
                  CustomGestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.file_download_outlined,
                        color: Colors.white,
                      )),
                  CustomGestureDetector(
                      onTap: controller.goToAddToPlayList,
                      child: const Icon(
                        Icons.add_sharp,
                        color: Colors.white,
                      )),
                ],
              ),
              const SizedBox(height: 12),
              Text('LYRICS', style: MusiumStyle.smallBold.textPrimary),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: MusiumColor.primary1,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  "You never look at the sky\nCause you think it's too high\n"
                  "You never look at the stars\nCause you think they're too far\n"
                  "But they're showing the lights to the way back home\n"
                  "When you don't know where to go",
                  style: MusiumStyle.bodyBold.white,
                ),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
