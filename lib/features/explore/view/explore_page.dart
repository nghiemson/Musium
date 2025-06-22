import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/text_field_common.dart';
import 'package:musium/features/explore/controller/explore_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class ExplorePage extends GetView<ExploreController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    Assets.imagesLauncherIcon.path,
                    width: 63,
                  ),
                  Text(
                    'Search',
                    style: MusiumStyle.titleBold.primary3,
                  )
                ],
              ),
              TextFieldCommon(
                borderRadius: 18,
                height: 45,
                isCollapsed: true,
                clearTextColor: Colors.white,
                onSubmitted: (_) {},
                labelText: 'Songs, Artists, Podcasts & More',
                floatingLabelBehavior: FloatingLabelBehavior.never,
                controller: controller.searchController,
                hintStyle: MusiumStyle.bodyRegular.textPrimary,
                style: MusiumStyle.bodyRegular.textPrimary,
                contentPadding: const EdgeInsets.symmetric(vertical: 4),
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: SvgPicture.asset(Assets.iconsSearch2.path),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your Top Genres',
                        style: MusiumStyle.bodyBold.white),
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 12,
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(top: 16),
                      childAspectRatio: 1.7,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Kpop', style: MusiumStyle.bodyBold.white,)
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Indie', style: MusiumStyle.bodyBold.white,)
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('R&B', style: MusiumStyle.bodyBold.white,)
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Pop', style: MusiumStyle.bodyBold.white,)
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Browse All',
                        style: MusiumStyle.bodyBold.white),
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 12,
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(top: 16),
                      childAspectRatio: 1.7,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Made for you', style: MusiumStyle.bodyBold.white,)
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Releases', style: MusiumStyle.bodyBold.white,)
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Music Charts', style: MusiumStyle.bodyBold.white,)
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Podcasts', style: MusiumStyle.bodyBold.white,)
                        ),Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Bollywood', style: MusiumStyle.bodyBold.white,)
                        ),Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: MusiumColor.background2,
                          ),
                            child: Text('Pop Fusion', style: MusiumStyle.bodyBold.white,)
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
