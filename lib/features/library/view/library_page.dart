import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:musium/features/library/controller/library_controller.dart';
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
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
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
                  onPressed: () {},
                  icon: SvgPicture.asset(Assets.iconsSearch.path))
            ],
          ),
          Flexible(
            child: Obx(
              () => ListView(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                children: [
                  chipItem(label: 'Folder', index: 0),
                  chipItem(label: 'Playlists', index: 1),
                  chipItem(label: 'Artists', index: 2),
                  chipItem(label: 'Albums', index: 3),
                  chipItem(label: 'Podcasts & Shows', index: 4),
                ],
              ),
            ),
          ),
          Row(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: MusiumColor.primary3,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 30,color: Colors.black,),
                )
              ),
              const SizedBox(width: 24),
              Text('Add New Playlist', style: MusiumStyle.bodyBold.white,),
            ],
          ),
          const SizedBox(height: 24,),
          Row(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: MusiumColor.primary3,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border, size: 30,color: Colors.black),
                )
              ),
              const SizedBox(width: 24),
              Text('Your Liked Songs', style: MusiumStyle.bodyBold.white,),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              SvgPicture.asset(Assets.iconsSort.path),
              const SizedBox(width: 5),
              Text('Recently played', style: MusiumStyle.smallBold.primary3,),
            ],
          ),
          ...List.generate(5, (index) => const LibraryItem()),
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

class LibraryItem extends StatelessWidget {
  const LibraryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          Assets.imagesLauncherIcon.path,
          width: 63,
        ),
        const SizedBox(width: 16),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Song name',
    ),])]);
  }
}

