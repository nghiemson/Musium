import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class CreateNewPlaylistScreen extends GetView<PlaylistController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(padding: EdgeInsets.symmetric(horizontal: Get.width / 5),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black87, MusiumColor.black,],
          )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text('New Playlist', style: MusiumStyle.titleBold.white)),
            TextField(decoration: const InputDecoration(hintText: 'Give yout playlist a title'), style: MusiumStyle.smallRegular.textPrimary,),
            const SizedBox(height: 20,),
            Text('Privacy', style: MusiumStyle.titleBold.white),
            const SizedBox(height: 10,),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                border: Border.all(color: MusiumColor.primary1),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.public, color: Colors.white,),
                  const SizedBox(width: 10,),
                  Text('Public', style: MusiumStyle.xSmallRegular.primary1,),
                  Transform.rotate(
                      angle: math.pi / 2,
                      child: const Icon(
                        Icons.play_arrow_outlined,
                        color: MusiumColor.primary1,
                        size: 16,
                      ))
                ],
              ),
            ),
            const SizedBox(height: 20,),
            Row(
              children: [
                PrimaryButton(label: 'Cancel', onPressed: (){}, bgColor: Colors.grey.shade800, width: 100,),
                const Spacer(),
                PrimaryButton(label: 'Create', onPressed: (){}, bgColor: MusiumColor.primary1, width: 100,)

              ],
            ),
          ],
        ),),
      ),
    );
  }
  
}