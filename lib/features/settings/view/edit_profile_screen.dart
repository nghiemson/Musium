import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/horizontal_divider.dart';
import 'package:musium/core/components/text_field_common.dart';
import 'package:musium/features/settings/controller/settings_controller.dart';
import 'package:musium/features/settings/view/settings_screen.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class EditProfileScreen extends GetView<SettingsController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        vBodyPadding: 20,
        appBarTitle: 'Edit Profile',
        bgColor: MusiumColor.background1,
        body: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  const GradientBorderContainer(
                    content: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 90,
                      backgroundImage: NetworkImage(
                          'https://i.pinimg.com/474x/0c/eb/c3/0cebc3e2a01fe5abcff9f68e9d2a06e4.jpg'),
                    ),
                    borderGradient: LinearGradient(
                        colors: [Color(0xff158085), Color(0xff00dbfc)]),
                    radius: 90,
                  ),
                  Positioned(
                    right: 34,
                    bottom: 4,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Icon(
                        Icons.mode_edit_outline_outlined,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Stack(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Name', style: MusiumStyle.bodyBold.white),
                ),
                Align(
                  child: Text('chandrama', style: MusiumStyle.bodyBold.white),
                ),
              ],
            ),
            const SizedBox(height: 30),
          const HorizontalDivider(color: Colors.white),
          ],
        ));
  }
}
