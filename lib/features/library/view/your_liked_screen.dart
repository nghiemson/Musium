import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/features/library/controller/library_controller.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class YourLikedScreen extends GetView<LibraryController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        bgColor: MusiumColor.background1,
        vBodyPadding: 24,
        appBarTitle: 'Liked Playlists',
        body: Column(children: [
          Row(
            children: [
              Text(
                'Sort By',
                style: MusiumStyle.bodyBold.white,
              ),
              Spacer(),
              Row(
                children: [
                  Text('Recently played', style: MusiumStyle.bodyBold.primary1),
                  const SizedBox(width: 4),
                  SvgPicture.asset(Assets.iconsSort.path),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemBuilder: (_, __) {
                return MusiumItem(
                  title: 'Wiped Out!',
                  subtitle: 'The Neighborhood',
                  onTap: controller.goToPlayList,
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemCount: 6,
              shrinkWrap: true,
            ),
          ),
        ]));
  }
}
