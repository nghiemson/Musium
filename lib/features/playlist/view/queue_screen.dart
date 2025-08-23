import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/features/playlist/entity/playlist_model.dart';
import 'package:musium/features/playlist/entity/tracks_response.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class QueueScreen extends GetView<PlaylistController> {
  QueueScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: MusiumColor.background1,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PLAYING FROM PLAYLIST:',
                      style: MusiumStyle.xSmallRegular.white.copyWith(fontSize: 9),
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
                    const SizedBox(height: 20),
                    Text('now playing: ', style: MusiumStyle.bodyBold.white),
                    const SizedBox(height: 10),
                    MusiumItem(
                      title: 'grainy days',
                      subtitle: 'moody',
                      onTap: controller.goToSong,
                      height: 52,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Text('next in queue: ', style: MusiumStyle.bodyBold.white),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(color: MusiumColor.primary1)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            child: Text(
                              'CLEAR QUEUE',
                              style: MusiumStyle.xSmallRegular.primary1,
                            ),
                          ),
                        )
                      ],
                    ),
                    Obx(() => ReorderableQueueItem(
                        items: controller.dataQueueToShow.toList(), onTap: controller.selectInQueue),),
                    const SizedBox(height: 16),
                    Text("next in 'Lofi Loft': ", style: MusiumStyle.bodyBold.white),
                    Obx(() => ReorderablePlaylistItem(
                        items: controller.dataPlayListToShow.toList(), onTap: controller.selectInPlaylist),),
                  ],
                ),
              ),
            ),
            Obx(() => controller.dataQueueToShow.any((element) => element.isSelected) || controller.dataPlayListToShow.any((element) => element.isSelected) ? Row(
                children: [
                  Text('REMOVE', style: MusiumStyle.smallRegular.primary1,),
                  const Spacer(),
                  Text('ADD TO QUEUE', style: MusiumStyle.smallRegular.primary1,)
                ]
            ) : const SizedBox.shrink()),
          ],
        ),
      ),
    ));
  }
}

class ReorderableQueueItem extends StatefulWidget {
  const ReorderableQueueItem({
    super.key,
    required List<Track> items,
    required this.onTap,
  }) : _items = items;

  final List<Track> _items;
  final CallbackInt   onTap;

  @override
  State<ReorderableQueueItem> createState() => _ReorderableQueueItemState();
}

class _ReorderableQueueItemState extends State<ReorderableQueueItem> {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        canvasColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      child: ReorderableListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => ListTile(
          key: Key('$index'),
          title: Text(
            widget._items[index].name ?? '',
            style: MusiumStyle.bodyBold.white,
          ),
          subtitle: Text('Niki', style: MusiumStyle.smallBold.textPrimary),
          trailing: const Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.menu, color: Colors.white),
          ),
          contentPadding: EdgeInsets.zero,
          leading: CustomGestureDetector(
            onTap: () => widget.onTap(index),
            child: Container(
              width: 24,
              height: 24,
              child: Center(
                child:
                  widget._items[index].isSelected
                      ? const Icon(Icons.circle, color: MusiumColor.primary1,size: 12,)
                      : const Icon(Icons.circle_outlined),

              ),
            ),
          ),
        ),
        onReorder: (int oldIndex, int newIndex) {
          setState(() {
            if (oldIndex < newIndex) {
              newIndex -= 1;
            }
            final  item = widget._items.removeAt(oldIndex);
            widget._items.insert(newIndex, item);
          });
        },
        itemCount: widget._items.length,
      ),
    );
  }
}

class ReorderablePlaylistItem extends StatefulWidget {
  const ReorderablePlaylistItem({
    super.key,
    required List<PlaylistModel> items,
    required this.onTap,
  }) : _items = items;

  final List<PlaylistModel> _items;
  final CallbackInt   onTap;

  @override
  State<ReorderablePlaylistItem> createState() => _ReorderablePlaylistItem();
}

class _ReorderablePlaylistItem extends State<ReorderablePlaylistItem> {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        canvasColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      child: ReorderableListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => ListTile(
          key: Key('$index'),
          title: Text(
            widget._items[index].name ?? '',
            style: MusiumStyle.bodyBold.white,
          ),
          subtitle: Text('Niki', style: MusiumStyle.smallBold.textPrimary),
          trailing: const Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.menu, color: Colors.white),
          ),
          contentPadding: EdgeInsets.zero,
          leading: CustomGestureDetector(
            onTap: () => widget.onTap(index),
            child: Container(
              width: 24,
              height: 24,
              child: Center(
                child:
                  widget._items[index].isSelected
                      ? const Icon(Icons.circle, color: MusiumColor.primary1,size: 12,)
                      : const Icon(Icons.circle_outlined),

              ),
            ),
          ),
        ),
        onReorder: (int oldIndex, int newIndex) {
          setState(() {
            if (oldIndex < newIndex) {
              newIndex -= 1;
            }
            final  item = widget._items.removeAt(oldIndex);
            widget._items.insert(newIndex, item);
          });
        },
        itemCount: widget._items.length,
      ),
    );
  }
}
