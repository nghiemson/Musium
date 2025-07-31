import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/features/library/view/musium_item.dart';
import 'package:musium/features/settings/controller/settings_controller.dart';
import 'package:musium/features/settings/view/settings_screen.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class ProfileScreen extends GetView<SettingsController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      vBodyPadding: 20,
      bgColor: MusiumColor.background1,
        appBarTitle: 'Profile',
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const GradientBorderContainer(
                  content: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 60,
                    child: Icon(
                      Icons.account_circle,
                      size: 120,
                    ),
                  ),
                  borderGradient: LinearGradient(
                      colors: [Color(0xff158085), Color(0xff00dbfc)]),
                  radius: 60,
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'chandrama',
                      style: MusiumStyle.titleBold.white,
                    ),
                    GestureDetector(
                        child: Text(
                          '0 followers followed 29',
                          style: MusiumStyle.bodyBold.textPrimary,
                        ))
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            PrimaryButton(label: 'Edit', onPressed: controller.goToEditProfile, bgColor: Colors.transparent, hasBorder: true, width: 120,),
            const SizedBox(
              height: 40,
            ),
            Text('Playlists', style: MusiumStyle.titleBold.white,),
            const SizedBox(
              height: 16,
            ),
            Expanded(
              child: ListView.separated(
                itemBuilder: (_, __) {
                  return MusiumItem(
                    title: 'Wiped Out!',
                    subtitle: 'The Neighborhood',
                    onTap: (){},
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemCount: 15,
                shrinkWrap: true,
              ),
            ),
          ],
        ));
  }
}
