import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/features/library/controller/library_controller.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class SearchScreen extends GetView<LibraryController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      bgColor: MusiumColor.background1,
      vBodyPadding: 16,
      body: Column(
        children: [
          SearchBar(
            backgroundColor: WidgetStateProperty.all(Colors.transparent),
            hintText: 'Browse library',
            trailing: const [Icon(Icons.search, color: Colors.white)],
            side:
                WidgetStateProperty.all(const BorderSide(color: Colors.white)),
            hintStyle:
                WidgetStateProperty.all(MusiumStyle.smallRegular.textPrimary),
            padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(horizontal: 12)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SvgPicture.asset(Assets.iconsSort.path),
              const SizedBox(width: 4),
              Text('Recently played', style: MusiumStyle.bodyBold.primary1)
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
              itemCount: 15,
              shrinkWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
