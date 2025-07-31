import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/features/settings/controller/settings_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class SettingsScreen extends GetView<SettingsController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        vBodyPadding: 20,
        bgColor: MusiumColor.background1,
        appBarTitle: 'Settings',
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const GradientBorderContainer(
                  content: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 40,
                    child: Icon(
                      Icons.account_circle_outlined,
                      size: 80,
                    ),
                  ),
                  borderGradient: LinearGradient(
                      colors: [Color(0xff158085), Color(0xff00dbfc)]),
                  radius: 50,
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
                      'View Profile',
                      style: MusiumStyle.bodyBold.textPrimary,
                    ))
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_rounded),
                  color: MusiumColor.white,
                  onPressed: controller.goToProfile,
                ),
              ],
            ),
            const SizedBox(
              height: 32,
            ),
            CustomGestureDetector(
              onTap: controller.goToChangePassword,
              child: Text(
                'Change Password',
                style: MusiumStyle.bodyBold.white,
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              'Language',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Text(
                  'Dark Mode',
                  style: MusiumStyle.bodyBold.white,
                ),
                const Spacer(),
                FlutterSwitch(
                  value: true,
                  activeColor: Colors.transparent,
                  inactiveColor: Colors.transparent,
                  onToggle: (bool value) {},
                  width: 27,
                  height: 18,
                  toggleSize: 6,
                  switchBorder: Border.all(color: Colors.white, width: 2),
                  toggleBorder: Border.all(color: Colors.white, width: 2),
                  toggleColor: Colors.transparent,
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Text(
                  'Notification',
                  style: MusiumStyle.bodyBold.white,
                ),
                const Spacer(),
                FlutterSwitch(
                  value: true,
                  activeColor: Colors.transparent,
                  inactiveColor: Colors.transparent,
                  onToggle: (bool value) {},
                  width: 27,
                  height: 18,
                  toggleSize: 6,
                  switchBorder: Border.all(color: Colors.white, width: 2),
                  toggleBorder: Border.all(color: Colors.white, width: 2),
                  toggleColor: Colors.transparent,
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              'Website',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              'Help',
              style: MusiumStyle.bodyBold.white,
            ),
            const SizedBox(height: 32),
            Center(
              child: PrimaryButton(
                label: 'Log out',
                onPressed: () {},
                width: Get.width / 3,
                bgColor: Colors.white,
                textColor: Colors.black,
              ),
            )
          ],
        ));
  }
}

class GradientBorderContainer extends StatelessWidget {
  final Widget content; // The widget inside the container
  final double radius; // Radius of the border's corners
  final double borderWidth; // Width of the border
  final Gradient borderGradient; // The gradient applied to the border
  final EdgeInsetsGeometry? margin; // Margin around the container
  final EdgeInsetsGeometry? contentPadding; // Padding inside the content
  const GradientBorderContainer({
    required this.content,
    required this.borderGradient,
    super.key,
    this.radius = 0.0,
    this.borderWidth = 1.0,
    this.margin,
    this.contentPadding,
  });

  @override
  Widget build(final BuildContext context) {
    return Container(
      margin: margin, // Apply margin if provided
      padding: const EdgeInsets.all(2.5), // Add padding for the border to show
      decoration: BoxDecoration(
        gradient: borderGradient, // Apply gradient to the border
        borderRadius: _getBorderRadius(), // Round the corners based on radius
      ),
      child: Container(
        padding: contentPadding, // Padding for the content inside the container
        decoration: BoxDecoration(
          color: Colors.white, // Background color for the content area
          borderRadius: _getBorderRadius(), // Round corners for content as well
        ),
        child: content, // The content widget (could be anything)
      ),
    );
  }

  // Helper function to return border radius based on the 'radius' property
  BorderRadius _getBorderRadius() {
    return BorderRadius.only(
      topLeft: Radius.circular(radius),
      topRight: Radius.circular(radius),
      bottomRight: Radius.circular(radius),
      bottomLeft: Radius.circular(radius),
    );
  }
}
