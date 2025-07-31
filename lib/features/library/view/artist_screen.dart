import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/features/library/controller/library_controller.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class ArtistScreen extends GetView<LibraryController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        hBodyPadding: 0,
        bgColor: MusiumColor.background1,
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Stack(
            children: [
              Image.asset(
                Assets.imagesLauncherIcon.path,
                height: Get.height / 3,
                width: Get.width,
                fit: BoxFit.fitWidth,
              ),
              Positioned(child: Text('Chase Atlantic', style: MusiumStyle.titleBold.white,), left: 20, bottom: 20,),
            ],
          ),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(
                  '783,3k monthly listeners',
                  style: MusiumStyle.bodyRegular.textPrimary,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  child: Row(children: [
                    Obx(() => PrimaryButton(
                      label: controller.isFollowed.value ? 'Followed' : 'Follow',
                      onPressed: controller.onFollowed,
                      bgColor: Colors.transparent,
                      textColor: Colors.white,
                      width: Get.width / 4,
                      hasBorder: true,
                      height: 32,
                    ),),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(Icons.shuffle_rounded, color: Colors.white),
                        const SizedBox(width: 30),
                        Container(
                            decoration: const BoxDecoration(
                              color: MusiumColor.primary3,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                    Icons.play_arrow_outlined,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                            )),
                      ],
                    )
                  ]),
                ),
                Text(
                    'Popular', style: MusiumStyle.titleBold.white
                ),
              ])),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              itemBuilder: (_, __) {
                return MusiumItem(
                  title: 'grainy days',
                  subtitle: 'moody.',
                  onTap: () {},
                  height: 52,
                  hasMenu: true,
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemCount: 5,
              shrinkWrap: true,
            ),
          ),
        ]));
  }
}
