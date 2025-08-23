import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/theme/app_text_style.dart';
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
            child: CachedNetworkImage(
              imageUrl: controller.playlistData?.images?.first.url ?? '',
            ),
          ),
          Text(
            controller.playlistData?.name ?? '',
            style: MusiumStyle.headerBold.white,
          ),
          Text(
            controller.playlistData?.description ?? '',
            style: MusiumStyle.smallBold.white,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value &&
                  controller.tracks.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return RefreshIndicator(
                onRefresh: controller.refreshAll,
                child: ListView.separated(
                  controller: controller.scrollController,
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
            }),
          ),
        ],
      ),
    );
  }
}
