import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/custom_tab_bar_components.dart';
import 'package:musium/features/home/controller/home_controller.dart';
import 'package:musium/features/home/view/widget/tabbar_item.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class StatsScreen extends GetView<HomeController> {
  const StatsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        hBodyPadding: 24,
        bgColor: MusiumColor.background1,
        appBarTitle: 'Top',
        subAppBarTitle: 'Past 30 days',
        action: ListView(scrollDirection: Axis.horizontal, children: const [
          Icon(Icons.grid_view, color: Colors.white),
          SizedBox(width: 8),
          Icon(Icons.add, color: Colors.white),
        ]),
        body: Column(
          children: [
            Obx(
              () => CustomTabBar(
                onTap: controller.onPrimaryTabClick,
                tabController: controller.primaryTabController,
                index: controller.primaryIndex,
                tabs: [
                  TabBarItem(
                      title: 'Tracks',
                      isSelect: 0 == controller.primaryIndex),
                  TabBarItem(
                      title: 'Artists',
                      isSelect: 1 == controller.primaryIndex),
                  TabBarItem(
                      title: 'Albums',
                      isSelect: 2 == controller.primaryIndex),
                ],
              ),
            ),
            Expanded(
                child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: TabBarView(
                controller: controller.primaryTabController,
                children: [
                  NestedTabBar(),
                  NestedTabBar(),
                  NestedTabBar(),
                ],
              ),
            )),
          ],
        ));
  }
}

class NestedTabBar extends StatelessWidget {
   NestedTabBar({
    super.key,
  });
  final controller = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: TabBarView(
              controller: controller.secondaryTabController,
                children: const [
          BodyTabBar(),
          BodyTabBar(),
          BodyTabBar(),
          BodyTabBar(),
        ])),
        TabBar.secondary(
            controller: controller.secondaryTabController,
            labelPadding: const EdgeInsets.all(4),
            indicatorColor: Colors.transparent,
            labelColor: MusiumColor.primary1,
            unselectedLabelColor: Colors.white,
            dividerColor: Colors.transparent,
            labelStyle: MusiumStyle.xSmallBold,
            tabs: [
          TabBarItem(title: '30 days', isSelect: 0 == controller.secondaryIndex),
          TabBarItem(title: '6 Months', isSelect: 1 == controller.secondaryIndex),
          TabBarItem(title: '1 Year', isSelect: 2 == controller.secondaryIndex),
          TabBarItem(title: 'Lifetime', isSelect: 3 == controller.secondaryIndex),
        ])
      ],
    );
  }
}

class BodyTabBar extends StatelessWidget {
  const BodyTabBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(() {
      if (controller.isLoading.value &&
          controller.tracks.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }
      return RefreshIndicator(
        onRefresh: controller.getTracksFirstPage,
        child: ListView.separated(
          controller: controller.topTracksScrollController,
          itemBuilder: (_, index) {
            if (index == controller.tracks.length) {
              // footer loading
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final track = controller.tracks[index];
            return MusiumItem(
              title: track.track.name,
              subtitle: track.track.artists.first?.name,
              onTap: () => controller.goToSong(track: track.track),
              image: track.track.album?.images.first.url ?? '',
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemCount: controller.tracks.length + (controller.hasNext.value ? 1 : 0),),
      );
    });
  }
}
