import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/core/components/text_field_common.dart';
import 'package:musium/features/settings/controller/settings_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class ChangePasswordScreen extends GetView<SettingsController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        vBodyPadding: 30,
        bgColor: MusiumColor.background1,
        appBarTitle: 'Change Password',
        body: Column(
          children: [
            Obx(
              () => TextFieldCommon(
                controller: controller.oldPasswordController,
                label: 'Enter old password',
                labelStyle: MusiumStyle.bodyRegular.white,
                fillColor: MusiumColor.background2,
                style: MusiumStyle.bodyRegular.white,
                borderColor: Colors.white,
                suffixIcon: CustomGestureDetector(
                  onTap: controller.changeOldPwObscureText,
                  child: SvgPicture.asset(
                    controller.oldPwObscureText.value
                        ? Assets.iconsShow.path
                        : Assets.iconsHide.path,
                  ),
                ),
                obscureText: controller.oldPwObscureText.value,
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => TextFieldCommon(
                controller: controller.newPasswordController,
                label: 'Enter new password',
                labelStyle: MusiumStyle.bodyRegular.white,
                fillColor: MusiumColor.background2,
                style: MusiumStyle.bodyRegular.white,
                borderColor: Colors.white,
                suffixIcon: CustomGestureDetector(
                  onTap: controller.changeNewPwObscureText,
                  child: SvgPicture.asset(
                    controller.newPwObscureText.value
                        ? Assets.iconsShow.path
                        : Assets.iconsHide.path,
                  ),
                ),
                obscureText: controller.newPwObscureText.value,
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => TextFieldCommon(
                controller: controller.confirmPasswordController,
                label: 'Confirm Password',
                labelStyle: MusiumStyle.bodyRegular.white,
                fillColor: MusiumColor.background2,
                style: MusiumStyle.bodyRegular.white,
                borderColor: Colors.white,
                suffixIcon: CustomGestureDetector(
                  onTap: controller.changeConfirmObscureText,
                  child: SvgPicture.asset(
                    controller.confirmObscureText.value
                        ? Assets.iconsShow.path
                        : Assets.iconsHide.path,
                  ),
                ),
                obscureText: controller.confirmObscureText.value,
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(height: 30),
            PrimaryButton(
              label: 'Save',
              onPressed: () {},
              width: Get.width / 3,
              bgColor: Colors.white,
              textColor: Colors.black,
            )
          ],
        ));
  }
}
