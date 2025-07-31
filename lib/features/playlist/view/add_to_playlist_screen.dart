import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/core/components/text_field_common.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class AddToPlaylistScreen extends GetView<PlaylistController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        bgColor: MusiumColor.background1,
        vBodyPadding: 24,
        appBarTitle: 'Add To Playlist',
        body: Column(children: [
          PrimaryButton(label: 'New Playlist', onPressed: controller.goToCreateNewPlayList, width: Get.width / 2,),
          const SizedBox(height: 24),
          TextFieldCommon(
            borderRadius: 18,
            height: 45,
            isCollapsed: true,
            clearTextColor: Colors.white,
            onSubmitted: (_) {},
            labelText: 'Find Playlist',
            floatingLabelBehavior: FloatingLabelBehavior.never,
            controller: controller.searchController,
            hintStyle: MusiumStyle.smallRegular.textPrimary,
            style: MusiumStyle.bodyRegular.textPrimary,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: SvgPicture.asset(Assets.iconsSearch2.path),
            ),
          ),
          const SizedBox(height: 24),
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
