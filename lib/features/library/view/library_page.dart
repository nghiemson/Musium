import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/features/library/controller/library_controller.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class LibraryPage extends GetView<LibraryController> {
  const LibraryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Column(mainAxisSize: MainAxisSize.min, children: [
            Row(
              children: [
                Image.asset(
                  Assets.imagesLauncherIcon.path,
                  width: 63,
                ),
                Text(
                  'Your Library',
                  style: MusiumStyle.titleBold.primary3,
                ),
                const Spacer(),
                IconButton(
                    onPressed: controller.goToSearch,
                    icon: SvgPicture.asset(Assets.iconsSearch.path))
              ],
            ),
            Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    chipItem(label: 'Playlists', index: 0),
                    chipItem(label: 'Artists', index: 1),
                    chipItem(label: 'Albums', index: 2),
                  ],
                )),
            const SizedBox(height: 16),
            Obx(
              () => controller.currentIndex.value == 0 ||
                      controller.currentIndex.value == 2
                  ? Column(
                      children: [
                        Row(
                          children: [
                            Container(
                                decoration: const BoxDecoration(
                                  color: MusiumColor.primary3,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.add,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                )),
                            const SizedBox(width: 24),
                            Text(
                              'Add New Playlist',
                              style: MusiumStyle.bodyBold.white,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        CustomGestureDetector(
                          onTap: controller.goToPYourLiked,
                          child: Row(
                            children: [
                              Container(
                                  decoration: const BoxDecoration(
                                    color: MusiumColor.primary3,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.favorite_border,
                                        size: 30, color: Colors.black),
                                  )),
                              const SizedBox(width: 24),
                              Text(
                                'Your Liked Playlists',
                                style: MusiumStyle.bodyBold.white,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                        Row(
                          children: [
                            SvgPicture.asset(Assets.iconsSort.path),
                            const SizedBox(width: 5),
                            Text(
                              'Recently played',
                              style: MusiumStyle.smallBold.primary3,
                            ),
                          ],
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        CustomGestureDetector(
                          onTap: controller.goToPYourLiked,
                          child: Row(
                            children: [
                              Container(
                                  decoration: const BoxDecoration(
                                    color: MusiumColor.primary3,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.favorite_border,
                                        size: 30, color: Colors.black),
                                  )),
                              const SizedBox(width: 24),
                              Text(
                                'Your Liked Artists',
                                style: MusiumStyle.bodyBold.white,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                        Row(
                          children: [
                            SvgPicture.asset(Assets.iconsSort.path),
                            const SizedBox(width: 5),
                            Text(
                              'Recently played',
                              style: MusiumStyle.smallBold.primary3,
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
          ]),
          const SizedBox(height: 16),
          Obx(
            () => controller.currentIndex.value == 0 ||
                    controller.currentIndex.value == 2
                ? Expanded(
                    child: Obx(() {
                      if (controller.isLoading.value &&
                          controller.playlists.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return RefreshIndicator(
                        onRefresh: controller.refreshAll,
                        child: ListView.separated(
                          controller: controller.scrollController,
                            itemBuilder: (_, index) {
                              if (index == controller.playlists.length) {
                                // footer loading
                                return const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  child: Center(child: CircularProgressIndicator()),
                                );
                              }
                              final p = controller.playlists[index];
                              return MusiumItem(
                                      title: p.name ?? '',
                                      subtitle: p.description ?? '',
                                      onTap: () => controller.goToPlayList(playlist: p),
                                      image: p.images?.first.url ?? '',
                                    );
                            },
                            separatorBuilder: (_, __) => const SizedBox(height: 16),
                            itemCount: controller.playlists.length + (controller.hasNext.value ? 1 : 0),),
                      );
                    }),
                  )
                : Expanded(
                    child: ListView.separated(
                      itemBuilder: (_, __) {
                        return MusiumItem(
                          title: 'Conan Gray',
                          onTap: controller.goToArtist,
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemCount: 5,
                      shrinkWrap: true,
                    ),
                  ),
          )
        ],
      ),
    );
  }

  Widget chipItem({required String label, required int index}) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(label, style: MusiumStyle.xSmallRegular.white),
        selected: controller.currentIndex.value == index,
        selectedColor: MusiumColor.primary3,
        backgroundColor: Colors.black,
        onSelected: (bool selected) {
          controller.currentIndex.value =
              selected ? index : controller.currentIndex.value;
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(23),
        ),
        showCheckmark: false,
      ),
    );
  }
}
