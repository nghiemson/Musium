import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/features/playlist/controller/playlist_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class SleepTimerScreen extends GetView<PlaylistController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MusiumColor.background1,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(Assets.imagesLauncherIcon.path),
            const SizedBox(height: 20),
            Center(
                child: Text(
              'Stop audio in',
              style: MusiumStyle.titleBold.white,
            )),
            const SizedBox(height: 30),
            Text(
              'End of Track',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(height: 15),
            Text(
              '60 seconds',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(height: 15),
            Text(
              '5 minutes',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(height: 15),
            Text(
              '10 minutes',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(height: 15),
            Text(
              '15 minutes',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(height: 15),
            Text(
              '30 minutes',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(height: 15),
            Text(
              '1 hour',
              style: MusiumStyle.bodyBold.white,
            ),
          ],
        ),
      ),
    );
  }
}
